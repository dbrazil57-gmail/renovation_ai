import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:renovision_ai/app_access.dart';
import 'package:renovision_ai/app_access_widgets.dart';
import 'package:renovision_ai/ai_service.dart';
import 'package:renovision_ai/store.dart';
import 'package:renovision_ai/room_delete_widgets.dart';
import 'package:renovision_ai/room_photos.dart';
import 'package:renovision_ai/screens.dart';

import 'support/access_fixture.dart';
import 'support/memory_box.dart';

void main() {
  final photo = img.encodePng(img.Image(width: 40, height: 30));
  RenovisionStore tierStore() {
    final access = AppAccess()..setTestTier(AppTier.free);
    return RenovisionStore(
      records: MemoryBox(),
      photos: MemoryBox(),
      access: access,
    );
  }

  void phone(WidgetTester tester) {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);
  }

  testWidgets(
    'Free creation buttons explain limits before naming or capture and react to Standard',
    (tester) async {
      phone(tester);
      final store = tierStore();
      addTearDown(store.dispose);
      final project = await store.createProject('Free home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: photo,
      );
      final retained = store.backupFor(project.id).contentSignature;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: ProjectsTab(store: store)),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Take photo'),
            )
            .onPressed,
        isNull,
      );
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Choose photos'),
            )
            .onPressed,
        isNull,
      );
      expect(
        find.textContaining('Free is limited to 1 active room'),
        findsOneWidget,
      );
      final create = find.widgetWithText(FilledButton, 'Create project');
      await tester.scrollUntilVisible(
        create,
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(create).onPressed, isNull);
      await tester.tap(create);
      await tester.pumpAndSettle();
      expect(find.text('New project'), findsNothing);
      expect(
        find.textContaining('Free is limited to 1 active project'),
        findsWidgets,
      );

      store.access.setTestTier(AppTier.standard);
      await tester.pumpAndSettle();
      expect(tester.widget<FilledButton>(create).onPressed, isNotNull);
      tester
          .state<ScrollableState>(find.byType(Scrollable).first)
          .position
          .jumpTo(0);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Take photo'),
            )
            .onPressed,
        isNotNull,
      );
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Choose photos'),
            )
            .onPressed,
        isNotNull,
      );
      store.access.setTestTier(AppTier.free);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Take photo'),
            )
            .onPressed,
        isNull,
      );
      expect(store.backupFor(project.id).contentSignature, retained);
      expect(store.roomById(room.id), isNotNull);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Free project capture and Live design are disabled while its saved room stays accessible',
    (tester) async {
      phone(tester);
      final store = tierStore();
      addTearDown(store.dispose);
      final project = await store.createProject('Free home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: photo,
      );
      await tester.pumpWidget(
        MaterialApp(
          home: ProjectScreen(store: store, project: project),
        ),
      );
      await tester.pumpAndSettle();
      for (final label in ['Live design', 'Take photo']) {
        expect(
          tester
              .widget<FilledButton>(find.widgetWithText(FilledButton, label))
              .onPressed,
          isNull,
        );
      }
      expect(
        tester
            .widget<OutlinedButton>(
              find.widgetWithText(OutlinedButton, 'Choose photos'),
            )
            .onPressed,
        isNull,
      );
      expect(
        find.textContaining('Free is limited to 1 active room'),
        findsOneWidget,
      );
      expect(find.text(room.displayName), findsOneWidget);
      store.access.setTestTier(AppTier.standard);
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Live design'),
            )
            .onPressed,
        isNotNull,
      );
      expect(
        tester
            .widget<OutlinedButton>(
              find.widgetWithText(OutlinedButton, 'Choose photos'),
            )
            .onPressed,
        isNotNull,
      );
      expect(store.roomsFor(project.id), hasLength(1));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Free photo allowance blocks native pickers up front and Standard enables them',
    (tester) async {
      phone(tester);
      final store = tierStore();
      addTearDown(store.dispose);
      final project = await store.createProject('Free home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: photo,
      );
      var picks = 0, captures = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: RoomPhotosCard(
                store: store,
                room: room,
                selectedPhotoId: room.originalId,
                onView: (_) {},
                includeContext: false,
                onContextChanged: null,
                pickPhotos: (_) async {
                  picks++;
                  return [photo];
                },
                takePhoto: (_) async {
                  captures++;
                  return [photo];
                },
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final choose = find.widgetWithText(OutlinedButton, 'Choose photos');
      final capture = find.widgetWithText(OutlinedButton, 'Take photo');
      expect(tester.widget<OutlinedButton>(choose).onPressed, isNull);
      expect(tester.widget<OutlinedButton>(capture).onPressed, isNull);
      expect(
        find.textContaining('Free includes 1 chosen original photo'),
        findsOneWidget,
      );
      expect([picks, captures], [0, 0]);
      store.access.setTestTier(AppTier.standard);
      await tester.pumpAndSettle();
      expect(tester.widget<OutlinedButton>(capture).onPressed, isNotNull);
      await tester.ensureVisible(choose);
      await tester.pumpAndSettle();
      await tester.tap(choose);
      await tester.pumpAndSettle();
      expect([picks, captures], [1, 0]);
      expect(store.roomById(room.id)!.photoIds, hasLength(2));
      expect(store.imageFor(room.originalId), orderedEquals(photo));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'a stale room-creation shortcut stops before project naming and photo dialogs',
    (tester) async {
      final store = tierStore();
      addTearDown(store.dispose);
      final project = await store.createProject('Already saved');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => startRoomWithPhotos(context, store),
                child: const Text('Start shortcut'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Start shortcut'));
      await tester.pumpAndSettle();
      expect(find.text('Name your project'), findsNothing);
      expect(
        find.textContaining('Free is limited to 1 active project'),
        findsOneWidget,
      );
      expect(store.projects.single.id, project.id);
      expect(store.roomsFor(project.id), isEmpty);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Free deletion warns that its photo allowance is not reset and offers backup',
    (tester) async {
      final store = RenovisionStore(
        records: MemoryBox(),
        photos: MemoryBox(),
        access: AppAccess(
          configuration: const AccessConfiguration(mode: 'licensed'),
        ),
      );
      final project = await store.createProject('Free home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: Uint8List.fromList([1]),
      );
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: DeleteRoomButton(store: store, room: room),
          ),
        ),
      );
      await tester.tap(find.byTooltip('Delete room'));
      await tester.pumpAndSettle();
      expect(
        find.textContaining('does not reset your chosen-photo'),
        findsOneWidget,
      );
      expect(find.text('Save a project copy first (optional)'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(store.roomsFor(project.id), hasLength(1));
      await tester.pumpWidget(const SizedBox());
      store.dispose();
    },
  );

  testWidgets(
    'a locked section opens plan information without a fake checkout',
    (tester) async {
      final access = AppAccess(
        configuration: const AccessConfiguration(mode: 'licensed'),
      );
      await access.load();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: AppFeatureGate(
              access: access,
              feature: AppFeature.referenceResearch,
              child: const Text('Research controls'),
            ),
          ),
        ),
      );
      expect(find.text('Research controls'), findsNothing);
      await tester.tap(find.text(AppFeature.referenceResearch.label));
      await tester.pumpAndSettle();
      expect(find.text('Plans & access'), findsOneWidget);
      expect(find.text('Buy Standard'), findsNothing);
      expect(find.text('Request trial'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      access.dispose();
    },
  );
  test('expired work over Free limits stays readable/exportable and blocks AI before provider calls', () async {
    final records = MemoryBox(), photos = MemoryBox();
    final original = RenovisionStore(records: records, photos: photos);
    final project = await original.createProject('Retained project');
    await original.createProject('Additional retained project');
    final room = await original.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      originalImage: Uint8List.fromList([1, 2, 3]),
    );
    original.dispose();
    final fixture = AccessFixture();
    await fixture.initialise();
    final access = fixture.create();
    await access.startTrial();
    fixture.now = fixture.now.add(const Duration(days: 31));
    int providerCalls = 0;
    final ai = AiService(
      clientFactory: () {
        providerCalls++;
        throw StateError('Must not contact provider');
      },
    );
    final store = RenovisionStore(
      records: records,
      photos: photos,
      access: access,
      ai: ai,
    );
    expect(store.roomById(room.id)!.name, 'Kitchen');
    expect(store.imageFor(room.originalId), [1, 2, 3]);
    final backup = utf8.decode(store.backupFor(project.id).encode());
    expect(backup, contains('Retained project'));
    expect(backup, isNot(contains('synthetic-licence')));
    expect(backup, isNot(contains(access.deviceId!)));
    expect(backup, isNot(contains('seed')));
    await expectLater(
      store.createProject('Denied'),
      throwsA(isA<AccessFailure>()),
    );
    await expectLater(
      store.createRoom(
        projectId: project.id,
        name: 'Denied',
        originalImage: Uint8List.fromList([4]),
      ),
      throwsA(isA<AccessFailure>()),
    );
    await expectLater(
      ai.edit(image: Uint8List.fromList([1]), prompt: 'New kitchen'),
      throwsA(isA<AiFailure>()),
    );
    await expectLater(
      ai.analyse(image: Uint8List.fromList([1]), context: 'Kitchen'),
      throwsA(isA<AiFailure>()),
    );
    await expectLater(
      ai.researchReferences('Kitchen'),
      throwsA(isA<AiFailure>()),
    );
    expect(providerCalls, 0);
    expect(ai.diagnostics.entries, isEmpty);
    expect(store.roomsFor(project.id), hasLength(1));
    store.dispose();
  });

  testWidgets(
    'private access stays compact and has no checkout/trial actions',
    (tester) async {
      final access = AppAccess();
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: AppAccessSettingsCard(access: access)),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Private test build'), findsOneWidget);
      await tester.tap(find.text('App access'));
      await tester.pumpAndSettle();
      expect(find.text('Request trial'), findsNothing);
      expect(find.text('Restore Samsung purchase'), findsNothing);
      await tester.pumpWidget(const SizedBox());
      access.dispose();
    },
  );
  testWidgets('unconfigured store build cannot request a trial or buy', (
    tester,
  ) async {
    final access = AppAccess(
      configuration: const AccessConfiguration(mode: 'licensed'),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: AppAccessSettingsCard(access: access),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('App access'));
    await tester.pumpAndSettle();
    expect(find.text('Request trial'), findsNothing);
    expect(
      tester
          .widget<OutlinedButton>(
            find.widgetWithText(OutlinedButton, 'Restore Samsung purchase'),
          )
          .onPressed,
      isNull,
    );
    expect(find.textContaining('Checkout is unavailable'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
    access.dispose();
  });
}
