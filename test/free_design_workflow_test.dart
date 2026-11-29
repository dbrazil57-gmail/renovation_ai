import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:renovision_ai/ai_service.dart';
import 'package:renovision_ai/app_access.dart';
import 'package:renovision_ai/design_palettes.dart';
import 'package:renovision_ai/design_styles.dart';
import 'package:renovision_ai/editors.dart';
import 'package:renovision_ai/file_transfer_types.dart';
import 'package:renovision_ai/local_paint.dart';
import 'package:renovision_ai/local_paint_screen.dart';
import 'package:renovision_ai/main.dart';
import 'package:renovision_ai/models.dart';
import 'package:renovision_ai/room_setup.dart';
import 'package:renovision_ai/screens.dart';
import 'package:renovision_ai/store.dart';
import 'package:renovision_ai/tier_test_workspace.dart';

import 'support/memory_box.dart';

Uint8List photo(int red) {
  final image = img.Image(width: 96, height: 64);
  for (var y = 0; y < image.height; y++) {
    for (var x = 0; x < image.width; x++) {
      image.setPixelRgba(x, y, red, 100, 120, 255);
    }
  }
  return img.encodePng(image);
}

class Fixture {
  late RenovisionStore store;
  late RenovationRoom room;
  int edits = 0;
  List<DesignVersion> get designs => store.designsFor(room.id);
  Future<void> create({bool savedDesigns = true}) async {
    final ai = AiService(
      clientFactory: () => MockClient((request) async {
        if (request.url.path == '/health') {
          return http.Response(
            jsonEncode({
              'provider': 'OpenAI',
              'model': 'synthetic-image',
              'quality': 'low',
              'maxInputImages': 7,
            }),
            200,
          );
        }
        edits++;
        return http.Response(
          jsonEncode({
            'provider': 'OpenAI',
            'model': 'synthetic-image',
            'image': base64Encode(photo(50 + edits * 30)),
          }),
          200,
        );
      }),
    );
    store = RenovisionStore(
      records: MemoryBox(),
      photos: MemoryBox(),
      ai: ai,
      tierTestWorkspace: true,
    );
    await store.setPrivateTestTier(AppTier.free);
    final project = await store.createProject('Free project');
    room = await store.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      roomTypeId: 'kitchen',
      originalImage: photo(30),
      guidedSetup: true,
      colourPaletteId: designPalettes.first.id,
      designStyleIds: [designStyles.keys.first],
    );
    await store.updateRoom(
      room.copyWith(
        setupStep: 3,
        instructions: 'Modernise the kitchen',
        conceptCount: 3,
      ),
    );
    room = store.roomById(room.id)!;
    if (savedDesigns) {
      for (var i = 0; i < 3; i++) {
        await store.createDesign(
          roomId: room.id,
          image: photo(70 + i * 30),
          title: 'Concept ${i + 1}',
          prompt: 'Modernise',
          aiProvider: 'openai',
          sourceImageId: room.originalId,
        );
      }
    }
  }
}

class FailedProjectFile implements ReusableSaveDestination {
  @override
  Future<FileSaveResult> write(Uint8List bytes) async =>
      throw StateError('Synthetic unavailable project file');
}

Future<void> reach(WidgetTester tester, Finder target) async {
  if (target.evaluate().isNotEmpty) {
    await tester.ensureVisible(target);
    await tester.pumpAndSettle();
    return;
  }
  await tester.scrollUntilVisible(
    target,
    220,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

Future<void> waitForTool(WidgetTester tester, Finder canvas) async {
  final progress = find.byWidgetPredicate(
    (widget) =>
        widget is CircularProgressIndicator ||
        widget is LinearProgressIndicator && widget.value == null,
  );
  for (var i = 0; i < 100; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    // Let delayed preview rendering start, then allow its worker isolate to
    // finish. pumpAndSettle alone cannot advance real worker-isolate work.
    if (i >= 10 &&
        canvas.evaluate().isNotEmpty &&
        progress.evaluate().isEmpty) {
      break;
    }
  }
  expect(canvas, findsOneWidget);
  expect(progress, findsNothing);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'Free generates three images, changes steps, then opens the result in the real workspace',
    (tester) async {
      final fixture = Fixture();
      await fixture.create(savedDesigns: false);
      addTearDown(fixture.store.dispose);
      await fixture.store.ai.connect(
        url: 'http://127.0.0.1:8787',
        pairingCode: 'synthetic',
      );
      await tester.pumpWidget(
        MaterialApp(
          theme: buildRenovisionTheme(),
          home: roomEntry(fixture.store, fixture.room),
        ),
      );
      await tester.pumpAndSettle();
      await reach(tester, find.text('Generate 3 redesign options'));
      await tester.tap(find.text('Generate 3 redesign options'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Send to OpenAI'));
      await tester.pumpAndSettle();
      expect(fixture.edits, 3);
      expect(fixture.designs, hasLength(3));
      for (var step = 2; step >= 0; step--) {
        await tester.tap(find.text('Back'));
        await tester.pumpAndSettle();
        expect(find.textContaining('Step ${step + 1} of 4'), findsOneWidget);
        expect(find.text('Saved designs (3)'), findsOneWidget);
        expect(fixture.designs, hasLength(3));
      }
      for (var step = 0; step < 3; step++) {
        await tester.tap(
          find.text(step == 2 ? 'Continue to generation' : 'Continue'),
        );
        await tester.pumpAndSettle();
        expect(find.text('Saved designs (3)'), findsOneWidget);
      }
      await tester.tap(find.byKey(const ValueKey('setup-open-workspace')));
      await tester.pumpAndSettle();
      expect(find.byType(RoomSetupScreen), findsNothing);
      expect(find.byType(WorkspaceScreen), findsOneWidget);
      expect(find.byTooltip('Colours & tiles without AI'), findsOneWidget);
      expect(find.byTooltip('Crop / focus'), findsOneWidget);
      expect(find.byTooltip('Sketch / markup'), findsOneWidget);
      expect(fixture.store.roomById(fixture.room.id)!.setupComplete, isTrue);
      expect(fixture.designs, hasLength(3));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'reopening a Free room with saved results bypasses unfinished step four',
    (tester) async {
      final fixture = Fixture();
      await fixture.create();
      addTearDown(fixture.store.dispose);
      await tester.pumpWidget(
        MaterialApp(
          theme: buildRenovisionTheme(),
          home: roomEntry(fixture.store, fixture.room),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(WorkspaceScreen), findsOneWidget);
      expect(find.byType(RoomSetupScreen), findsNothing);
      expect(fixture.store.imageFor(fixture.designs.first.imageId), isNotNull);
      // Review setup from an existing workspace, then choose another saved
      // design. This must pop back to the editor, not reopen the saved step.
      final chosen = fixture.designs.last;
      await tester.tap(find.byTooltip('Guided room setup'));
      await tester.pumpAndSettle();
      expect(find.byType(RoomSetupScreen), findsOneWidget);
      await tester.tap(find.byKey(ValueKey('setup-edit-design-${chosen.id}')));
      await tester.pumpAndSettle();
      expect(find.byType(RoomSetupScreen), findsNothing);
      await tester.tap(find.byTooltip('Crop / focus'));
      await tester.pump();
      await waitForTool(tester, find.byKey(const ValueKey('reference-canvas')));
      expect(find.byType(FocusEditScreen), findsOneWidget);
      final canvas = tester.getRect(
        find.byKey(const ValueKey('reference-canvas')),
      );
      await tester.dragFrom(
        canvas.topLeft + Offset(canvas.width * .2, canvas.height * .2),
        Offset(canvas.width * .45, canvas.height * .45),
      );
      await tester.pump();
      await tester.tap(find.byTooltip('Save as new version'));
      for (var i = 0; i < 80 && fixture.designs.length != 4; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 50));
      }
      expect(fixture.designs, hasLength(4));
      expect(fixture.designs.first.title, 'Focus crop');
      expect(fixture.designs.first.parentId, chosen.id);
      expect(find.byType(WorkspaceScreen), findsOneWidget);
      expect(fixture.edits, 0);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Free opens paint on a generated result and can save local versions without AI',
    (tester) async {
      final fixture = Fixture();
      await fixture.create();
      addTearDown(fixture.store.dispose);
      final design = fixture.designs.first;
      await tester.pumpWidget(
        MaterialApp(
          theme: buildRenovisionTheme(),
          home: WorkspaceScreen(
            store: fixture.store,
            roomId: fixture.room.id,
            initialDesignId: design.id,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Colours & tiles without AI'));
      await tester.pump();
      await waitForTool(tester, find.byKey(const ValueKey('paint-canvas')));
      expect(find.byType(LocalPaintScreen), findsOneWidget);
      final recipe = LocalPaintRecipe.empty(96, 64);
      final local = await fixture.store.createDesign(
        roomId: fixture.room.id,
        image: photo(220),
        title: 'Local paint',
        prompt: 'Local only',
        sourceImageId: design.imageId,
        parentId: design.id,
        paintRecipe: recipe,
      );
      await fixture.store.requireImageFeature(
        AppFeature.localTools,
        fixture.store.imageFor(local.imageId)!,
      );
      expect(fixture.edits, 0);
      expect(fixture.designs, hasLength(4));
      expect(tester.takeException(), isNull);
    },
  );

  for (final setup in [false, true]) {
    testWidgets(
      'Free Home leaves ${setup ? 'setup' : 'workspace'} even if a linked project file is unavailable',
      (tester) async {
        final fixture = Fixture();
        await fixture.create(savedDesigns: !setup);
        final owner = RenovisionStore(
          records: MemoryBox(),
          photos: MemoryBox(),
        );
        addTearDown(owner.dispose);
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
                        loadStore: (_, _) async => fixture.store,
                      ),
                    ),
                  ),
                  child: const Text('Enter test'),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.text('Enter test'));
        await tester.pumpAndSettle();
        await reach(tester, find.text('Free project'));
        await tester.tap(find.text('Free project'));
        await tester.pumpAndSettle();
        await reach(tester, find.text('Kitchen'));
        await tester.tap(find.text('Kitchen'));
        await tester.pumpAndSettle();
        expect(
          find.byType(setup ? RoomSetupScreen : WorkspaceScreen),
          findsOneWidget,
        );
        fixture.store.documents.attach(
          fixture.room.projectId,
          FailedProjectFile(),
        );
        await tester.tap(find.byTooltip('Projects home'));
        await tester.pumpAndSettle();
        expect(find.byType(ProjectsTab), findsOneWidget);
        expect(find.byType(WorkspaceScreen), findsNothing);
        expect(find.byType(RoomSetupScreen), findsNothing);
        expect(find.text('Private tier test · Free'), findsOneWidget);
        expect(fixture.store.imageFor(fixture.room.originalId), isNotNull);
        expect(fixture.designs, hasLength(setup ? 0 : 3));
        expect(
          fixture.store.documents.hasPending(fixture.room.projectId),
          isTrue,
        );
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }
}
