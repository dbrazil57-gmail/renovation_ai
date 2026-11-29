import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:renovision_ai/ai_service.dart';
import 'package:renovision_ai/app_access.dart';
import 'package:renovision_ai/free_photo_allowance.dart';
import 'package:renovision_ai/project_backup.dart';
import 'package:renovision_ai/store.dart';

import 'support/access_fixture.dart';
import 'support/memory_box.dart';

final firstPhoto = Uint8List.fromList([1, 2, 3]);
final otherPhoto = Uint8List.fromList([4, 5, 6]);
AppAccess freeAccess({FreeAccessPolicy policy = const FreeAccessPolicy()}) =>
    AppAccess(
      configuration: const AccessConfiguration(mode: 'licensed'),
      freePolicy: policy,
    );
RenovisionStore freeStore({
  MemoryBox? records,
  MemoryBox? photos,
  AppAccess? access,
}) => RenovisionStore(
  records: records ?? MemoryBox(),
  photos: photos ?? MemoryBox(),
  access: access ?? freeAccess(),
);

void main() {
  test('Free works without a licensing service; multiple ideas and models are included', () async {
    final access = freeAccess();
    final allowed = await access.requireFeatures({
      AppFeature.aiAnalysis,
      AppFeature.aiDesign,
      AppFeature.multipleIdeas,
    });
    expect(allowed.tier, AppTier.free);
    expect(allowed.projectLimit, 1);
    expect(allowed.roomLimit, 1);
    expect(allowed.originalPhotoLimit, 1);
    await expectLater(
      access.requireFeatures({AppFeature.referenceResearch}),
      throwsA(isA<AccessFailure>()),
    );
    final typo = AppAccess(
      configuration: const AccessConfiguration(mode: 'licenced'),
    );
    await expectLater(
      typo.requireFeatures({AppFeature.workspace}),
      throwsA(isA<AccessFailure>()),
    );
    await typo.requireFeatures({AppFeature.savedWork});
    access.dispose();
    typo.dispose();
  });

  test(
    'concurrent creation respects configurable project and room limits',
    () async {
      final store = freeStore();
      final first = store.createProject('First');
      final denied = expectLater(
        store.createProject('Second'),
        throwsA(isA<AccessFailure>()),
      );
      final project = await first;
      await denied;
      final room = store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: firstPhoto,
      );
      final second = expectLater(
        store.createRoom(
          projectId: project.id,
          name: 'Kitchen',
          originalImage: firstPhoto,
        ),
        throwsA(isA<AccessFailure>()),
      );
      await room;
      await second;
      expect(store.projects, hasLength(1));
      expect(store.activeRoomCount, 1);
      store.dispose();
    },
  );

  test(
    'renaming and deleting a room cannot reset its original photo allowance',
    () async {
      final store = freeStore();
      final project = await store.createProject('Home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: firstPhoto,
      );
      await store.renameRoom(room.id, 'Lounge');
      await store.updateRoom(
        store.roomById(room.id)!.copyWith(roomTypeId: 'living'),
      );
      await expectLater(
        store.addRoomPhotos(room.id, [otherPhoto]),
        throwsA(isA<AccessFailure>()),
      );
      await store.deleteRoom(room.id, confirmation: 'Lounge');
      await expectLater(
        store.createRoom(
          projectId: project.id,
          name: 'Kitchen',
          originalImage: otherPhoto,
        ),
        throwsA(isA<AccessFailure>()),
      );
      final same = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: Uint8List.fromList(firstPhoto),
      );
      expect(store.imageFor(same.originalId), firstPhoto);
      store.dispose();
    },
  );

  test(
    'permanent archive cleanup removes photos but keeps the allowance',
    () async {
      final store = freeStore();
      final project = await store.createProject('Home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: firstPhoto,
      );
      await store.archiveProject(project.id, confirmation: project.name);
      final plan = store.archiveRemovalPlan(project.id);
      await store.purgeArchivedProject(
        project.id,
        confirmation: project.name,
        revision: plan.revision,
      );
      expect(store.imageFor(room.originalId), isNull);
      final next = await store.createProject('Another');
      await expectLater(
        store.createRoom(
          projectId: next.id,
          name: 'Kitchen',
          originalImage: otherPhoto,
        ),
        throwsA(isA<AccessFailure>()),
      );
      store.dispose();
    },
  );

  test(
    'derived designs remain eligible for repeated AI requests and local edits',
    () async {
      final store = freeStore();
      final project = await store.createProject('Home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: firstPhoto,
      );
      final design = await store.createDesign(
        roomId: room.id,
        image: otherPhoto,
        title: 'AI concept',
        prompt: 'Update',
        sourceImageId: room.originalId,
        aiProvider: 'openai',
      );
      for (final feature in [
        AppFeature.aiAnalysis,
        AppFeature.aiDesign,
        AppFeature.aiDesign,
      ]) {
        await store.ai.featureGuard!(feature, [
          store.imageFor(design.imageId)!,
        ]);
      }
      await store.requireImageFeature(AppFeature.localTools, otherPhoto);
      final backupText = utf8.decode(store.backupFor(project.id).encode());
      expect(backupText, contains('freeInstallationCode'));
      expect(backupText, isNot(contains('free_photo_allowance')));
      expect(backupText, isNot(contains('derivatives')));
      store.dispose();
    },
  );

  test('same installation reopens Free files; a fresh installation can only view/export them', () async {
    final records = MemoryBox(), photos = MemoryBox();
    var store = freeStore(records: records, photos: photos);
    final project = await store.createProject('Home');
    final room = await store.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      originalImage: firstPhoto,
    );
    final file = store.backupFor(project.id).encode();
    store.dispose();
    store = freeStore(records: records, photos: photos);
    await store.openBackup(ProjectBackup.decode(file));
    expect(store.freeProjectNeedsStandard(project.id), isFalse);
    await store.ai.featureGuard!(AppFeature.aiDesign, [firstPhoto]);
    store.dispose();
    final fresh = freeStore();
    await fresh.openBackup(ProjectBackup.decode(file));
    expect(fresh.freeProjectNeedsStandard(project.id), isTrue);
    expect(() => fresh.checkAiRoom(room.id), throwsA(isA<AiFailure>()));
    expect(fresh.imageFor(room.originalId), firstPhoto);
    expect(fresh.backupFor(project.id).encode(), isNotEmpty);
    await expectLater(
      fresh.ai.edit(image: firstPhoto, prompt: 'Update'),
      throwsA(
        isA<AiFailure>().having(
          (error) => error.message,
          'reason',
          contains('another installation'),
        ),
      ),
    );
    await expectLater(
      fresh.requireImageFeature(AppFeature.localTools, firstPhoto),
      throwsA(isA<AccessFailure>()),
    );
    await expectLater(
      fresh.createDesign(
        roomId: room.id,
        image: otherPhoto,
        sourceImageId: room.originalId,
        title: 'Denied',
        prompt: '',
      ),
      throwsA(isA<AccessFailure>()),
    );
    expect(fresh.designsFor(room.id), isEmpty);
    final copied = await fresh.restoreBackup(ProjectBackup.decode(file));
    expect(fresh.freeProjectNeedsStandard(copied.id), isTrue);
    fresh.dispose();
  });

  test(
    'increased Free limits are owner configuration, not editable project data',
    () async {
      final store = freeStore(
        access: freeAccess(
          policy: const FreeAccessPolicy(
            projects: 2,
            rooms: 2,
            originalPhotos: 2,
          ),
        ),
      );
      for (var i = 0; i < 2; i++) {
        final project = await store.createProject('Home $i');
        await store.createRoom(
          projectId: project.id,
          name: 'Kitchen',
          originalImage: i == 0 ? firstPhoto : otherPhoto,
        );
      }
      final retained = jsonEncode((store.records as MemoryBox).entries);
      expect(
        store.workspaceCreationRestriction(additionalProjects: 1),
        contains('2 active projects'),
      );
      expect(
        store.workspaceCreationRestriction(additionalRooms: 1),
        contains('2 active rooms'),
      );
      expect(
        store.newOriginalPhotoRestriction,
        contains('2 chosen original photos'),
      );
      expect(jsonEncode((store.records as MemoryBox).entries), retained);
      await expectLater(
        store.createProject('Third'),
        throwsA(isA<AccessFailure>()),
      );
      store.dispose();
    },
  );

  test('verified Standard opens additional sources; expiry still saves an in-flight AI result', () async {
    final fixture = AccessFixture();
    await fixture.initialise();
    final access = fixture.create();
    await access.refresh();
    final store = freeStore(access: access);
    final project = await store.createProject('Home');
    final room = await store.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      originalImage: firstPhoto,
      additionalImages: [otherPhoto],
    );
    await store.createProject('Extra');
    await access.requireFeatures({AppFeature.referenceResearch});
    fixture.now = fixture.now.add(const Duration(days: 31));
    expect(access.permissions.tier, AppTier.free);
    await expectLater(
      store.ai.analyse(image: firstPhoto, context: 'Room'),
      throwsA(isA<AiFailure>()),
    );
    final result = await store.createDesign(
      roomId: room.id,
      image: otherPhoto,
      title: 'Already paid for',
      prompt: 'Update',
      aiProvider: 'gemini',
    );
    expect(store.imageFor(result.imageId), otherPhoto);
    expect(store.backupFor(project.id).designs, hasLength(1));
    store.dispose();
  });

  test(
    'signed Free add-ons expire individually and can adjust quotas',
    () async {
      final fixture = AccessFixture();
      await fixture.initialise();
      fixture.grantOverrides = {
        'plan': 'free',
        'projectLimit': 3,
        'roomLimit': 4,
        'originalPhotoLimit': 2,
        'addOns': [
          {
            'id': 'research_pack',
            'features': ['reference_research'],
            'exp':
                fixture.now
                    .add(const Duration(hours: 1))
                    .millisecondsSinceEpoch ~/
                1000,
          },
        ],
      };
      final access = fixture.create();
      await access.refresh();
      final allowed = await access.requireFeatures({
        AppFeature.referenceResearch,
      });
      expect(allowed.tier, AppTier.free);
      expect(allowed.addOns, ['research_pack']);
      expect(allowed.projectLimit, 3);
      expect(allowed.originalPhotoLimit, 2);
      fixture.now = fixture.now.add(const Duration(hours: 2));
      await expectLater(
        access.requireFeatures({AppFeature.referenceResearch}),
        throwsA(isA<AccessFailure>()),
      );
      expect(access.permissions.allows(AppFeature.aiDesign), isTrue);
      access.dispose();
    },
  );

  test('offline paid verification falls back to Free policy, never cached paid quotas', () async {
    final fixture = AccessFixture();
    await fixture.initialise();
    final access = fixture.create();
    await access.refresh();
    fixture.failNetwork = true;
    final fallback = await access.requireFeatures({
      AppFeature.aiDesign,
    }, online: true);
    expect(fallback.tier, AppTier.free);
    expect(fallback.originalPhotoLimit, 1);
    await expectLater(
      access.requireFeatures({AppFeature.referenceResearch}, online: true),
      throwsA(isA<AccessFailure>()),
    );
    access.dispose();
  });

  test(
    'online verification renews an expired offline lease before Standard work',
    () async {
      final fixture = AccessFixture();
      await fixture.initialise();
      final access = fixture.create();
      await access.refresh();
      fixture.now = fixture.now.add(const Duration(hours: 25));
      expect(access.permissions.tier, AppTier.free);
      final renewed = await access.requireFeatures({
        AppFeature.referenceResearch,
      }, online: true);
      expect(renewed.tier, AppTier.standard);
      expect(fixture.calls, 2);
      access.dispose();
    },
  );

  test(
    'invalid signed claims and damaged local allowance do not grant access',
    () async {
      final fixture = AccessFixture();
      await fixture.initialise();
      for (final claims in [
        {
          'features': ['ai_design', 'ai_design'],
        },
        {'originalPhotoLimit': -1},
        {
          'addOns': [
            {
              'id': '../pack',
              'features': ['reference_research'],
              'exp': 1800000000,
            },
          ],
        },
      ]) {
        final token = await fixture.token('device', overrides: claims);
        await expectLater(
          verifyAccessGrant(
            token,
            configuration: fixture.configuration,
            device: 'device',
          ),
          throwsA(isA<AccessFailure>()),
        );
      }
      expect(
        () => FreePhotoAllowance.restore({'v': 1, 'originals': []}),
        throwsA(isA<AccessFailure>()),
      );
    },
  );
}
