import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:renovision_ai/app_access.dart';
import 'package:renovision_ai/app_access_widgets.dart';
import 'package:renovision_ai/ai_service.dart';
import 'package:renovision_ai/store.dart';
import 'package:renovision_ai/room_delete_widgets.dart';

import 'support/access_fixture.dart';
import 'support/memory_box.dart';

void main() {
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
