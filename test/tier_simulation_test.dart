import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive_ce.dart';
import 'package:material_ui/material_ui.dart';
import 'package:renovision_ai/app_access.dart';
import 'package:renovision_ai/ai_service.dart';
import 'package:renovision_ai/store.dart';
import 'package:renovision_ai/tier_test_workspace.dart';
import 'package:renovision_ai/secret_store.dart';

import 'support/memory_box.dart';

RenovisionStore memoryTestStore({AppAccess? access}) => RenovisionStore(
  records: MemoryBox(),
  photos: MemoryBox(),
  tierTestWorkspace: true,
  access: access,
);

void main() {
  test('Free recognises Standard-created designs as derivatives of the original photo', () async {
    final store = memoryTestStore();
    await store.setPrivateTestTier(AppTier.standard);
    final project = await store.createProject('Existing test');
    final original = Uint8List.fromList([1]);
    final room = await store.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      originalImage: original,
    );
    final design = await store.createDesign(
      roomId: room.id,
      image: Uint8List.fromList([2]),
      title: 'Existing AI',
      prompt: '',
      aiProvider: 'openai',
      sourceImageId: room.originalId,
    );
    await store.setPrivateTestTier(AppTier.free);
    // Reproduce a result selected before the original-aware guard was added.
    await store.requireImageFeature(
      AppFeature.localTools,
      Uint8List.fromList([2]),
    );
    await store.requireRoomImageFeature(
      AppFeature.localTools,
      room.id,
      design.imageId,
    );
    await store.requireRoomImageFeature(
      AppFeature.localTools,
      room.id,
      room.originalId,
    );
    await store.requireAiImageAccess(
      AppFeature.aiDesign,
      room.id,
      design.imageId,
    );
    await store.ai.featureGuard!(AppFeature.aiDesign, [
      Uint8List.fromList([2]),
    ]);
    await expectLater(
      store.addRoomPhotos(room.id, [
        Uint8List.fromList([3]),
      ]),
      throwsA(isA<AccessFailure>()),
    );
    expect(store.imageFor(room.originalId), original);
    store.dispose();
  });
  testWidgets(
    'Off leaves the nested test app and returns to untouched normal work',
    (tester) async {
      final owner = RenovisionStore(records: MemoryBox(), photos: MemoryBox());
      await owner.createProject('Normal project');
      RenovisionStore? sandbox;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => FilledButton(
                onPressed: () => Navigator.push<void>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TierTestWorkspacePage(
                      owner: owner,
                      initialTier: AppTier.free,
                      loadStore: (_, tier) async {
                        final store = memoryTestStore();
                        await store.setPrivateTestTier(tier);
                        sandbox = store;
                        return store;
                      },
                    ),
                  ),
                ),
                child: const Text('Owner workspace'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Owner workspace'));
      await tester.pumpAndSettle();
      expect(find.text('Private tier test · Free'), findsOneWidget);
      await tester.tap(find.byTooltip('Settings').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Standard'));
      await tester.pumpAndSettle();
      expect(sandbox!.access.testTier, AppTier.standard);
      expect(find.text('Private tier test · Standard'), findsOneWidget);
      await tester.tap(find.text('Off'));
      await tester.pumpAndSettle();
      expect(find.text('Owner workspace'), findsOneWidget);
      expect(find.textContaining('Private tier test ·'), findsNothing);
      expect(owner.projects.single.name, 'Normal project');
      expect(owner.access.testTier, isNull);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      owner.dispose();
    },
  );

  test('testing inherits a key in session memory and cannot remove the normal saved key', () async {
    final directory = await Directory.systemTemp.createTemp(
      'renovision-tier-key-test-',
    );
    Hive.init(directory.path);
    final keys = SessionSecretStore();
    await keys.write('synthetic-test-key');
    final ai = AiService(keyStore: keys, geminiKeyStore: SessionSecretStore());
    await ai.restoreConnection({
      'mode': 'direct',
      'provider': 'openai',
      'model': AiProvider.openai.imageModels.first,
    });
    final owner = RenovisionStore(
      records: MemoryBox(),
      photos: MemoryBox(),
      ai: ai,
    );
    final sandbox = await openTierTestStore(owner, AppTier.free);
    try {
      expect(sandbox.ai.connected, isTrue);
      expect(sandbox.ai.keyStore, isNot(same(keys)));
      await sandbox.ai.removeProviderKey(AiProvider.openai);
      expect(await keys.read(), 'synthetic-test-key');
      expect(owner.ai.connected, isTrue);
      expect(owner.ai.diagnostics.entries, isEmpty);
      expect(sandbox.ai.diagnostics.entries, isEmpty);
    } finally {
      sandbox.dispose();
      owner.dispose();
      await Hive.close();
      await directory.delete(recursive: true);
    }
  });
  test('private switch changes actual feature permissions without a licence or network', () async {
    final store = memoryTestStore();
    expect(store.access.unrestricted, isTrue);
    await store.setPrivateTestTier(AppTier.free);
    final free = await store.requireFeature(AppFeature.workspace);
    expect(free.tier, AppTier.free);
    expect(free.projectLimit, 1);
    expect(free.originalPhotoLimit, 1);
    expect(store.access.grant, isNull);
    await expectLater(
      store.requireFeature(AppFeature.referenceResearch),
      throwsA(isA<AccessFailure>()),
    );
    await store.setPrivateTestTier(AppTier.standard);
    final standard = await store.requireFeature(
      AppFeature.referenceResearch,
      online: true,
    );
    expect(standard.tier, AppTier.standard);
    expect(standard.projectLimit, isNull);
    expect(store.access.grant, isNull);
    expect(await store.access.vault.read(), isNull);
    expect(store.records.get('settings:private_test_tier'), 'standard');
    store.dispose();
  });

  test('switching does not reset Free allowance or overwrite projects and received images', () async {
    final store = memoryTestStore();
    await store.setPrivateTestTier(AppTier.free);
    final project = await store.createProject('Test home');
    final room = await store.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      originalImage: Uint8List.fromList([1]),
    );
    await expectLater(
      store.createProject('Over limit'),
      throwsA(isA<AccessFailure>()),
    );
    await store.setPrivateTestTier(AppTier.standard);
    await store.addRoomPhotos(room.id, [
      Uint8List.fromList([2]),
    ]);
    final design = await store.createDesign(
      roomId: room.id,
      image: Uint8List.fromList([3]),
      title: 'Saved result',
      prompt: 'update',
      sourceImageId: room.originalId,
      aiProvider: 'openai',
    );
    await store.setPrivateTestTier(AppTier.free);
    await store.ai.featureGuard!(AppFeature.aiDesign, [
      Uint8List.fromList([3]),
    ]);
    await expectLater(
      store.ai.edit(image: Uint8List.fromList([2]), prompt: 'update'),
      throwsA(isA<AiFailure>()),
    );
    expect(store.ai.diagnostics.entries, isEmpty);
    expect(store.imageFor(design.imageId), [3]);
    await store.deleteRoom(room.id, confirmation: 'Kitchen');
    await expectLater(
      store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: Uint8List.fromList([2]),
      ),
      throwsA(isA<AccessFailure>()),
    );
    expect(store.records.get('settings:free_photo_allowance_v1'), isNull);
    expect(
      store.records.get('settings:test_free_photo_allowance_v1'),
      isA<Map>(),
    );
    store.dispose();
  });

  test('licensed and unknown builds cannot enable simulation, including forged stored flags', () async {
    for (final mode in ['licensed', 'unknown']) {
      final records = MemoryBox();
      await records.put('settings:private_test_tier', 'standard');
      final access = AppAccess(configuration: AccessConfiguration(mode: mode));
      final store = RenovisionStore(
        records: records,
        photos: MemoryBox(),
        access: access,
        tierTestWorkspace: true,
      );
      expect(
        () => access.setTestTier(AppTier.standard),
        throwsA(isA<AccessFailure>()),
      );
      await expectLater(
        store.setPrivateTestTier(AppTier.standard),
        throwsA(isA<AccessFailure>()),
      );
      expect(access.testTier, isNull);
      expect(access.permissions.allows(AppFeature.referenceResearch), isFalse);
      store.dispose();
    }
  });

  test('a running AI operation blocks tier switching', () async {
    final store = memoryTestStore();
    await store.setPrivateTestTier(AppTier.free);
    store.ai.activity.begin(roomId: 'room', operation: 'Design');
    await expectLater(
      store.setPrivateTestTier(AppTier.standard),
      throwsA(isA<AccessFailure>()),
    );
    expect(store.access.testTier, AppTier.free);
    store.dispose();
  });

  testWidgets(
    'Free/Standard pill changes feature access and remains usable on a phone',
    (tester) async {
      tester.view.physicalSize = const Size(320, 700);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final store = memoryTestStore();
      await store.setPrivateTestTier(AppTier.free);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: TierTestControls(store: store)),
        ),
      );
      await tester.tap(find.text('Standard'));
      await tester.pumpAndSettle();
      expect(store.access.testTier, AppTier.standard);
      expect(
        store.access.permissions.allows(AppFeature.referenceResearch),
        isTrue,
      );
      await tester.tap(find.text('Free'));
      await tester.pumpAndSettle();
      expect(store.access.testTier, AppTier.free);
      expect(
        store.access.permissions.allows(AppFeature.referenceResearch),
        isFalse,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      store.dispose();
    },
  );

  testWidgets('store builds do not display the private testing controls', (
    tester,
  ) async {
    final store = memoryTestStore(
      access: AppAccess(
        configuration: const AccessConfiguration(mode: 'licensed'),
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: TierTestControls(store: store)),
      ),
    );
    expect(find.text('Tier testing · private build'), findsNothing);
    expect(find.byType(SegmentedButton<AppTier?>), findsNothing);
    await tester.pumpWidget(const SizedBox());
    store.dispose();
  });

  test('persistent test workspace reopens separately and never copies normal projects', () async {
    final directory = await Directory.systemTemp.createTemp(
      'renovision-tier-test-',
    );
    Hive.init(directory.path);
    final owner = RenovisionStore(records: MemoryBox(), photos: MemoryBox());
    var testStore = await openTierTestStore(owner, AppTier.free);
    try {
      final normal = await owner.createProject('Normal work stays separate');
      final testProject = await testStore.createProject('Tier test project');
      await testStore.createRoom(
        projectId: testProject.id,
        name: 'Kitchen',
        originalImage: Uint8List.fromList([1]),
      );
      expect(testStore.projectById(normal.id), isNull);
      expect(owner.projectById(testProject.id), isNull);
      testStore.dispose();
      await Hive.close();
      testStore = await openTierTestStore(owner, AppTier.standard);
      expect(testStore.projectById(testProject.id)!.name, 'Tier test project');
      expect(testStore.roomsFor(testProject.id), hasLength(1));
      await testStore.setPrivateTestTier(AppTier.free);
      await expectLater(
        testStore.createProject('Over limit'),
        throwsA(isA<AccessFailure>()),
      );
      expect(owner.projects.single.name, 'Normal work stays separate');
      expect(
        owner.records.get('settings:test_free_photo_allowance_v1'),
        isNull,
      );
    } finally {
      testStore.dispose();
      owner.dispose();
      await Hive.close();
      await directory.delete(recursive: true);
    }
  });
}
