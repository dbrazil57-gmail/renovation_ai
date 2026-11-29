import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:material_ui/material_ui.dart';
import 'package:renovision_ai/ai_service.dart';
import 'package:renovision_ai/design_recipe.dart';
import 'package:renovision_ai/focus_workspace.dart';
import 'package:renovision_ai/local_paint.dart';
import 'package:renovision_ai/local_paint_screen.dart';
import 'package:renovision_ai/project_look_widgets.dart';
import 'package:renovision_ai/room_draft.dart';
import 'package:renovision_ai/room_prompt.dart';
import 'package:renovision_ai/screens.dart';
import 'package:renovision_ai/store.dart';
import 'package:renovision_ai/wall_selection.dart';

import 'support/focus_navigation.dart';
import 'support/memory_box.dart';

Future<void> ready(WidgetTester tester, bool Function() predicate) async {
  for (var i = 0; i < 150 && !predicate(); i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 12)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
  expect(predicate(), true);
}

Future<void> settlePaint(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 600));
  await ready(
    tester,
    () => find.byType(LinearProgressIndicator).evaluate().isEmpty,
  );
  await tester.pumpAndSettle();
}

Future<void> showPaintControl(WidgetTester tester, Finder target) async {
  final scrollable = find
      .byWidgetPredicate(
        (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      )
      .first;
  if (target.evaluate().isEmpty) {
    tester.state<ScrollableState>(scrollable).position.jumpTo(0);
    await tester.pump();
    await tester.scrollUntilVisible(target, 100, scrollable: scrollable);
  }
  await tester.ensureVisible(target);
  await tester.pumpAndSettle();
}

void main() {
  final photo = img.encodePng(
    img.Image(width: 100, height: 70)..clear(img.ColorRgb8(180, 170, 150)),
  );
  testWidgets(
    'selecting and adding missed areas stays in Select until Finish is chosen',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final image = img.Image(width: 100, height: 70);
      for (final pixel in image) {
        final tone = pixel.x == 49 || pixel.x == 50 ? 30 : 180;
        pixel
          ..r = tone
          ..g = tone
          ..b = tone;
      }
      final bytes = img.encodePng(image);
      LocalPaintRecipe? saved;
      await tester.pumpWidget(
        MaterialApp(
          home: LocalPaintScreen(
            source: bytes,
            before: bytes,
            saveDraft: (value) async {
              saved = value;
            },
            saveVersion: (_, _) async {},
          ),
        ),
      );
      await ready(
        tester,
        () => find.byKey(const ValueKey('paint-canvas')).evaluate().isNotEmpty,
      );
      await settlePaint(tester);
      final bounds = tester.getRect(find.byKey(const ValueKey('paint-canvas')));
      Future<void> tapPatch(double x, int count) async {
        await tester.tapAt(
          bounds.topLeft + Offset(bounds.width * x, bounds.height * .5),
        );
        await ready(tester, () => saved?.surfaces.single.marks.length == count);
        await settlePaint(tester);
        expect(
          tester.widget<Text>(find.text('1 Select area')).style?.fontWeight,
          FontWeight.bold,
        );
        expect(
          find.byKey(const ValueKey('surface-finish-paint')),
          findsNothing,
        );
      }

      await tapPatch(.25, 1);
      expect(saved!.surfaces.single.coverage, 1);
      expect(find.byKey(const ValueKey('surface-sensitivity')), findsNothing);
      await tester.scrollUntilVisible(
        find.byTooltip('Surface outline'),
        100,
        scrollable: find
            .byWidgetPredicate(
              (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
            )
            .first,
      );
      expect(find.byTooltip('Surface outline'), findsOneWidget);
      final addArea = find.byKey(const ValueKey('selection-mode-add'));
      await tester.scrollUntilVisible(
        addArea,
        100,
        scrollable: find
            .byWidgetPredicate(
              (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
            )
            .first,
      );
      await tester.ensureVisible(addArea);
      tester.widget<ChoiceChip>(addArea).onSelected!(true);
      await tester.pumpAndSettle();
      await tapPatch(.75, 2);
      expect(tester.widget<ChoiceChip>(addArea).selected, isTrue);
      await tester.tap(find.byKey(const ValueKey('selection-mode-remove')));
      await tester.pumpAndSettle();
      await tapPatch(.75, 3);
      expect(saved!.surfaces.single.marks.last.kind, PaintMarkKind.erase);
      expect(saved!.surfaces.single.marks.last.region, isNotNull);
      await tester.tap(find.byTooltip('Undo paint'));
      await settlePaint(tester);
      expect(saved!.surfaces.single.marks, hasLength(2));
      await tester.tap(find.byTooltip('Redo paint'));
      await settlePaint(tester);
      expect(saved!.surfaces.single.marks, hasLength(3));
      await tester.ensureVisible(addArea);
      await tester.pumpAndSettle();
      await tester.tap(addArea);
      await tester.pumpAndSettle();
      await tapPatch(.75, 4);
      final retained = saved!.toMap();

      final advanced = find.text('Advanced selection tools');
      await tester.scrollUntilVisible(
        advanced,
        100,
        scrollable: find
            .byWidgetPredicate(
              (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
            )
            .first,
      );
      await tester.ensureVisible(advanced);
      await tester.pumpAndSettle();
      await tester.tap(advanced);
      await tester.pumpAndSettle();
      await showPaintControl(tester, find.byTooltip('Move / zoom'));
      await tester.tap(find.byTooltip('Move / zoom'));
      await tester.pumpAndSettle();
      await showPaintControl(tester, advanced);
      await tester.tap(advanced);
      await tester.pumpAndSettle();
      await showPaintControl(tester, find.byTooltip('Tap to select surface'));
      expect(find.byTooltip('Move / zoom'), findsOneWidget);
      await tester.tap(find.byTooltip('Tap to select surface'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<GestureDetector>(find.byKey(const ValueKey('paint-canvas')))
            .onTapUp,
        isNotNull,
      );
      expect(saved!.toMap(), retained);

      await tester.tap(find.text('2 Finish'));
      await settlePaint(tester);
      expect(
        find.byKey(const ValueKey('surface-finish-paint')),
        findsOneWidget,
      );
      expect(find.text('Adjust surface boundary'), findsNothing);
      expect(find.text('Grow selected area'), findsNothing);
      expect(find.byKey(const ValueKey('finish-opacity-slider')), findsNothing);
      // Looking at the finish must not replace the selection on an image tap.
      await tester.tapAt(bounds.center);
      await settlePaint(tester);
      expect(saved!.toMap(), retained);
      await tester.tap(find.text('1 Select area'));
      await settlePaint(tester);
      await tester.ensureVisible(addArea);
      expect(tester.widget<ChoiceChip>(addArea).selected, isTrue);
      expect(saved!.surfaces.single.marks, hasLength(4));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Remove with Outline excludes only the traced area and retains the approved geometry',
    (tester) async {
      final initial = LocalPaintRecipe(
        width: 100,
        height: 70,
        surfaces: [
          PaintSurface(
            name: 'Tiles',
            finish: LocalFinish.rectangleTiles,
            fitTilePlane: true,
            marks: [
              PaintMark(PaintMarkKind.polygon, const [
                PaintPoint(.1, .1),
                PaintPoint(.9, .1),
                PaintPoint(.9, .9),
                PaintPoint(.1, .9),
              ]),
            ],
          ),
        ],
      );
      LocalPaintRecipe? saved;
      await tester.pumpWidget(
        MaterialApp(
          home: LocalPaintScreen(
            source: photo,
            before: photo,
            initial: initial,
            saveDraft: (value) async {
              saved = value;
            },
            saveVersion: (_, _) async {},
          ),
        ),
      );
      await ready(
        tester,
        () => find.byKey(const ValueKey('paint-canvas')).evaluate().isNotEmpty,
      );
      await settlePaint(tester);
      expect(find.byTooltip('Surface outline'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('selection-mode-remove')));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byTooltip('Surface outline'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Surface outline'));
      await tester.pumpAndSettle();
      final bounds = tester.getRect(find.byKey(const ValueKey('paint-canvas')));
      for (final point in [
        const Offset(.6, .2),
        const Offset(.8, .2),
        const Offset(.8, .8),
        const Offset(.6, .8),
      ]) {
        await tester.tapAt(
          bounds.topLeft +
              Offset(bounds.width * point.dx, bounds.height * point.dy),
        );
        await tester.pump();
      }
      await tester.ensureVisible(find.text('Remove outlined area'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Remove outlined area'));
      await ready(tester, () => saved?.surfaces.single.marks.length == 2);
      await settlePaint(tester);
      final surface = saved!.surfaces.single;
      expect(surface.fitTilePlane, isTrue);
      expect(
        surface.marks.first.toMap(),
        initial.surfaces.single.marks.first.toMap(),
      );
      expect(surface.marks.last.kind, PaintMarkKind.erase);
      expect(surface.marks.last.region!.contains(70, 35), isTrue);
      expect(surface.marks.last.region!.contains(20, 35), isFalse);
      final rendered = img.decodePng(
        renderLocalPaint(PaintRenderInput(photo, saved!)).bytes,
      )!;
      final original = img.decodePng(photo)!;
      expect(rendered.getPixel(70, 35).r, original.getPixel(70, 35).r);
      expect(rendered.getPixel(20, 35).r, isNot(original.getPixel(20, 35).r));
      expect(LocalPaintRecipe.fromMap(saved!.toMap()).toMap(), saved!.toMap());
      await tester.tap(find.byTooltip('Undo paint'));
      await settlePaint(tester);
      expect(saved!.toMap(), initial.toMap());
      await tester.tap(find.byTooltip('Redo paint'));
      await settlePaint(tester);
      expect(saved!.surfaces.single.marks, hasLength(2));
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'advanced boundary and rounded growth stay open, preserve patches and use toolbar history',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final image = img.Image(width: 100, height: 70);
      for (final pixel in image) {
        final tone = pixel.x == 49 || pixel.x == 50 ? 30 : 180;
        pixel
          ..r = tone
          ..g = tone
          ..b = tone;
      }
      final bytes = img.encodePng(image);
      final initial = LocalPaintRecipe(
        width: 100,
        height: 70,
        surfaces: [
          PaintSurface(
            name: 'Wall with two patches',
            marks: [
              for (final point in const [
                PaintPoint(.25, .5),
                PaintPoint(.75, .5),
              ])
                PaintMark(
                  PaintMarkKind.region,
                  [point],
                  region: selectWallRegion(WallSelectionInput(bytes, point))
                      .region,
                ),
            ],
          ),
        ],
      );
      LocalPaintRecipe? saved;
      await tester.pumpWidget(
        MaterialApp(
          home: LocalPaintScreen(
            source: bytes,
            before: bytes,
            initial: initial,
            initialPanel: 1,
            saveDraft: (recipe) async {
              saved = recipe;
            },
            saveVersion: (_, _) async {},
          ),
        ),
      );
      await ready(
        tester,
        () => find.byKey(const ValueKey('paint-canvas')).evaluate().isNotEmpty,
      );
      await settlePaint(tester);
      Future<void> reach(Finder target) async {
        final scrollable = find
            .byWidgetPredicate(
              (widget) =>
                  widget is Scrollable &&
                  widget.axisDirection == AxisDirection.down,
            )
            .first;
        tester.state<ScrollableState>(scrollable).position.jumpTo(0);
        await tester.pump();
        await tester.scrollUntilVisible(
          target,
          100,
          scrollable: find
              .byWidgetPredicate(
                (widget) =>
                    widget is Scrollable &&
                    widget.axisDirection == AxisDirection.down,
              )
              .first,
        );
        await tester.ensureVisible(target);
        await settlePaint(tester);
      }

      expect(find.text('Adjust surface boundary'), findsNothing);
      await tester.tap(find.text('1 Select area'));
      await tester.pumpAndSettle();
      await reach(find.text('Advanced selection tools'));
      await tester.tap(find.text('Advanced selection tools'));
      await tester.pumpAndSettle();
      await reach(find.text('Adjust surface boundary'));
      final sensitivity = find.byKey(const ValueKey('surface-sensitivity'));
      await reach(sensitivity);
      tester.widget<Slider>(sensitivity).onChanged!(34);
      tester.widget<Slider>(sensitivity).onChangeEnd!(34);
      await ready(
        tester,
        () => saved?.surfaces.single.marks.last.region?.sensitivity == 34,
      );
      await settlePaint(tester);
      expect(sensitivity, findsOneWidget);
      expect(saved!.surfaces.single.marks, hasLength(2));
      final addArea = find.byKey(const ValueKey('selection-mode-add'));
      await reach(addArea);
      tester.widget<ChoiceChip>(addArea).onSelected!(true);
      await tester.pumpAndSettle();
      await reach(find.text('Grow selected area'));
      await tester.tap(find.text('Grow selected area'));
      await tester.pumpAndSettle();
      final distance = find.byKey(const ValueKey('edge-distance'));
      await reach(distance);
      tester.widget<Slider>(distance).onChanged!(3);
      await tester.pumpAndSettle();
      expect(distance, findsOneWidget);
      final before = List<int>.of(
        saved!.surfaces.single.marks.first.region!.bits,
      );
      await reach(find.byKey(const ValueKey('grow-around-outline')));
      await tester.tap(find.byKey(const ValueKey('grow-around-outline')));
      await ready(
        tester,
        () =>
            saved!.surfaces.single.marks.first.region!.bits.toString() !=
            before.toString(),
      );
      await settlePaint(tester);
      expect(
        saved!.surfaces.single.marks.first.region!.bits,
        isNot(orderedEquals(before)),
      );
      await tester.tap(find.byTooltip('Undo paint'));
      await settlePaint(tester);
      expect(
        saved!.surfaces.single.marks.first.region!.bits,
        orderedEquals(before),
      );
      await reach(find.byKey(const ValueKey('grow-around-outline')));
      await tester.tap(find.byKey(const ValueKey('grow-around-outline')));
      await ready(
        tester,
        () =>
            saved!.surfaces.single.marks.first.region!.bits.toString() !=
            before.toString(),
      );
      await settlePaint(tester);
      expect(
        saved!.surfaces.single.marks.first.region!.bits,
        isNot(orderedEquals(before)),
      );
      final afterFirst = List<int>.of(
        saved!.surfaces.single.marks.last.region!.bits,
      );
      await tester.tap(find.byKey(const ValueKey('grow-around-outline')));
      await ready(
        tester,
        () =>
            saved!.surfaces.single.marks.last.region!.bits.toString() !=
            afterFirst.toString(),
      );
      await settlePaint(tester);
      expect(
        saved!.surfaces.single.marks.last.region!.bits,
        isNot(orderedEquals(afterFirst)),
      );
      final afterSecond = List<int>.of(
        saved!.surfaces.single.marks.last.region!.bits,
      );
      await tester.tap(find.byTooltip('Undo paint'));
      await settlePaint(tester);
      expect(
        saved!.surfaces.single.marks.last.region!.bits,
        orderedEquals(afterFirst),
      );
      await tester.tap(find.byTooltip('Redo paint'));
      await settlePaint(tester);
      expect(
        saved!.surfaces.single.marks.last.region!.bits,
        orderedEquals(afterSecond),
      );
      expect(distance, findsOneWidget);
      await reach(addArea);
      expect(tester.widget<ChoiceChip>(addArea).selected, isTrue);
      await tester.tap(find.text('2 Finish'));
      await tester.pumpAndSettle();
      expect(distance, findsNothing);
      expect(find.text('Adjust surface boundary'), findsNothing);
      expect(find.byKey(const ValueKey('finish-opacity-slider')), findsNothing);
      await tester.tap(find.text('1 Select area'));
      await tester.pumpAndSettle();
      await reach(distance);
      expect(distance, findsOneWidget);
      expect(tester.widget<Slider>(distance).value, 3);
      await reach(addArea);
      expect(tester.widget<ChoiceChip>(addArea).selected, isTrue);
      expect(tester.takeException(), isNull);
    },
  );
  test('directional growth extends right and down without shifting or widening other edges', () {
    final bytes = Uint8List(7);
    final index = 3 * 7 + 3;
    bytes[index >> 3] |= 1 << (index & 7);
    final original = PaintRegion(width: 7, height: 7, bits: bytes);
    final grown = extendWallSelectionEdge(
      original,
      left: 0,
      top: 0,
      right: 2,
      bottom: 1,
    );
    for (var y = 0; y < 7; y++) {
      for (var x = 0; x < 7; x++) {
        expect(grown.contains(x, y), x >= 3 && x <= 5 && y >= 3 && y <= 4);
        expect(original.contains(x, y), x == 3 && y == 3);
      }
    }
  });

  test('approved project look reuses only style/palette, not facts, instructions or geometry, without AI', () async {
    var requests = 0;
    final store = RenovisionStore(
      records: MemoryBox(),
      photos: MemoryBox(),
      ai: AiService(
        clientFactory: () {
          requests++;
          throw StateError('No paid request');
        },
      ),
    );
    addTearDown(store.dispose);
    final project = await store.createProject('Home');
    final source = await store.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      originalImage: photo,
    );
    final target = await store.createRoom(
      projectId: project.id,
      name: 'Bedroom',
      originalImage: photo,
    );
    final approved = await store.createDesign(
      roomId: source.id,
      image: photo,
      title: 'Approved',
      prompt: 'Kitchen has one large window; remove the oven',
      recipe: DesignRecipe({
        'designStyleIds': ['modern'],
        'colourPaletteId': 'sage_oak',
        'instructions': 'Remove the oven',
        'protectedFeatures': 'Kitchen window',
      }),
    );
    await store.approveBaseline(source.id, designId: approved.id);
    await store.updateRoom(
      target.copyWith(
        instructions: 'Keep the bed',
        protectedFeatures: 'Bedroom door',
      ),
    );
    final draft = RoomDraft(store, store.roomById(target.id)!);
    addTearDown(draft.dispose);
    final look = savedProjectLooks(store, target.id).single;
    expect(look.approved, true);
    expect(await applyProjectLook(store, draft, look), true);
    final saved = store.roomById(target.id)!;
    expect(saved.colourPaletteId, 'sage_oak');
    expect(saved.designStyleIds, ['modern']);
    expect(saved.instructions, 'Keep the bed');
    expect(saved.protectedFeatures, 'Bedroom door');
    expect(saved.analysis, isNull);
    expect(saved.originalId, target.originalId);
    expect(
      roomTemplatePrompt(saved, draft),
      isNot(contains('Remove the oven')),
    );
    expect(store.imageFor(saved.originalId), orderedEquals(photo));
    expect(requests, 0);
  });

  testWidgets(
    'selected result starts a focused update and hides the original broad brief; new design remains explicit',
    (tester) async {
      final store = RenovisionStore(records: MemoryBox(), photos: MemoryBox());
      addTearDown(store.dispose);
      final project = await store.createProject('Home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: photo,
      );
      await store.updateRoom(
        room.copyWith(instructions: 'Replace every cupboard and light'),
      );
      final design = await store.createDesign(
        roomId: room.id,
        image: photo,
        title: 'Chosen',
        prompt: 'Original broad brief',
      );
      await tester.pumpWidget(
        MaterialApp(
          home: WorkspaceScreen(
            store: store,
            roomId: room.id,
            initialDesignId: design.id,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('selected-design-update')),
        findsOneWidget,
      );
      expect(
        find.widgetWithText(TextField, 'What should change?'),
        findsNothing,
      );
      expect(find.textContaining('Partial: update only'), findsOneWidget);
      expect(
        tester
            .widget<SegmentedButton<RoomDesignMode>>(
              find.byKey(const ValueKey('design-edit-mode')),
            )
            .selected,
        {RoomDesignMode.partial},
      );
      await tester.tap(find.byKey(const ValueKey('focus-section-style')));
      await tester.pumpAndSettle();
      expect(find.text('Current room look'), findsOneWidget);
      expect(find.text('Style: No saved preference'), findsOneWidget);
      await tester.ensureVisible(find.text('New design style'));
      await tester.tap(find.text('New design style'));
      await tester.pumpAndSettle();
      final original = find.widgetWithText(TextField, 'What should change?');
      await ensureFocusVisible(tester, original);
      expect(
        tester.widget<TextField>(original).controller!.text,
        'Replace every cupboard and light',
      );
      expect(
        find.byKey(const ValueKey('selected-design-update')),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    },
  );

  test('partial update of a chosen design uses only the next request and does not reapply its broad original brief', () async {
    final store = RenovisionStore(records: MemoryBox(), photos: MemoryBox());
    addTearDown(store.dispose);
    final project = await store.createProject('Fixture home');
    final room = await store.createRoom(
      projectId: project.id,
      name: 'Kitchen',
      originalImage: photo,
    );
    final draft = RoomDraft(store, room);
    addTearDown(draft.dispose);
    draft.changes.text = 'Replace every cupboard and floor';
    draft.correction.text = 'Add glass fronts only to the two upper doors';
    draft.updatingSelectedDesign = true;
    draft.setDesignMode(RoomDesignMode.partial);
    final prompt = roomTemplatePrompt(room, draft);
    expect(prompt, contains('PARTIAL RENOVATION'));
    expect(prompt, contains(draft.correction.text));
    expect(prompt, isNot(contains(draft.changes.text)));
    expect(prompt, contains('Keep all other finishes'));
    draft.setDesignMode(RoomDesignMode.newDesign);
    expect(roomTemplatePrompt(room, draft), contains(draft.changes.text));
  });

  testWidgets(
    'thumbnail selection changes New design to Partial each time; a restored explicit mode is respected',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(1100, 800));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final store = RenovisionStore(records: MemoryBox(), photos: MemoryBox());
      addTearDown(store.dispose);
      final project = await store.createProject('Fixture home');
      final room = await store.createRoom(
        projectId: project.id,
        name: 'Kitchen',
        originalImage: photo,
      );
      final design = await store.createDesign(
        roomId: room.id,
        image: photo,
        title: 'AI fixture',
        prompt: 'Saved original brief',
        aiProvider: 'Gemini',
        aiModel: 'gemini-3-pro-image',
      );
      final selections = <String?>[];
      await tester.pumpWidget(
        MaterialApp(
          home: WorkspaceScreen(
            store: store,
            roomId: room.id,
            initialDesignId: design.id,
            initialMode: RoomDesignMode.newDesign,
            onDesignSelected: selections.add,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final mode = find.byKey(const ValueKey('design-edit-mode'));
      expect(tester.widget<SegmentedButton<RoomDesignMode>>(mode).selected, {
        RoomDesignMode.newDesign,
      });
      for (var i = 0; i < 2; i++) {
        final thumbnail = find.byWidgetPredicate(
          (w) => w is FocusVersionThumbnail && w.title == 'AI fixture',
        );
        await tester.tap(thumbnail);
        await tester.pumpAndSettle();
        expect(tester.widget<SegmentedButton<RoomDesignMode>>(mode).selected, {
          RoomDesignMode.partial,
        });
        expect(
          find.byKey(const ValueKey('selected-design-update')),
          findsOneWidget,
        );
        if (i == 0) {
          await ensureFocusVisible(tester, find.text('New design'));
          await tester.tap(find.text('New design'));
          await tester.pumpAndSettle();
        }
      }
      expect(selections, [design.id, design.id]);
      expect(store.imageFor(room.originalId), photo);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'tile controls stay open after slider changes; four corners replace patchy selection with a full tiled plane',
    (tester) async {
      final initial = LocalPaintRecipe(
        width: 100,
        height: 70,
        surfaces: [
          PaintSurface(
            name: 'Splashback 1',
            kind: LocalSurfaceKind.splashback,
            finish: LocalFinish.brickTiles,
            marks: [
              PaintMark(PaintMarkKind.polygon, const [
                PaintPoint(.1, .1),
                PaintPoint(.3, .1),
                PaintPoint(.3, .4),
                PaintPoint(.1, .4),
              ]),
            ],
          ),
        ],
      );
      LocalPaintRecipe? saved;
      await tester.pumpWidget(
        MaterialApp(
          home: LocalPaintScreen(
            source: photo,
            before: photo,
            initial: initial,
            saveDraft: (value) async {
              saved = value;
            },
            saveVersion: (_, _) async {},
          ),
        ),
      );
      await ready(tester, () => find.text('2 Finish').evaluate().isNotEmpty);
      await tester.tap(find.text('2 Finish'));
      await settlePaint(tester);
      await tester.ensureVisible(find.text('Tile layout & grout'));
      await tester.tap(find.text('Tile layout & grout'));
      await tester.pumpAndSettle();
      final size = find.byKey(const ValueKey('tile-size-slider'));
      await tester.ensureVisible(size);
      await tester.pumpAndSettle();
      tester.widget<Slider>(size).onChanged!(.18);
      await ready(tester, () => saved?.surfaces.single.tileSize == .18);
      expect(size, findsOneWidget);
      tester.widget<Slider>(size).onChanged!(.22);
      await ready(tester, () => saved?.surfaces.single.tileSize == .22);
      await settlePaint(tester);
      await tester.tap(find.text('1 Select area'));
      await settlePaint(tester);
      final outline = find.text('Outline full splashback');
      if (outline.evaluate().isEmpty) {
        await tester.scrollUntilVisible(
          outline,
          150,
          scrollable: find
              .byWidgetPredicate(
                (w) => w is Scrollable && w.axisDirection == AxisDirection.down,
              )
              .first,
        );
      }
      await tester.ensureVisible(outline);
      await tester.pumpAndSettle();
      await tester.tap(outline);
      await settlePaint(tester);
      final bounds = tester.getRect(find.byKey(const ValueKey('paint-canvas')));
      for (final p in const [
        Offset(.1, .1),
        Offset(.9, .1),
        Offset(.9, .9),
        Offset(.1, .9),
      ]) {
        await tester.tapAt(
          bounds.topLeft + Offset(p.dx * bounds.width, p.dy * bounds.height),
        );
        await tester.pump();
      }
      await ready(tester, () => saved?.surfaces.single.fitTilePlane == true);
      expect(find.byTooltip('Surface outline'), findsOneWidget);
      expect(saved!.surfaces.single.marks.single.points, hasLength(4));
      expect(saved!.surfaces.single.tileSize, .22);
      expect(
        renderLocalPaint(PaintRenderInput(photo, saved!)).changedPixels,
        greaterThan(
          renderLocalPaint(PaintRenderInput(photo, initial)).changedPixels,
        ),
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpAndSettle();
    },
  );
}
