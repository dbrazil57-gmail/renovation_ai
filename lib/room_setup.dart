import 'package:material_ui/material_ui.dart';

import 'ai_service.dart';
import 'ai_widgets.dart';
import 'ai_activity_widget.dart';
import 'colour_palette_widgets.dart';
import 'design_style_widgets.dart';
import 'design_styles.dart';
import 'exit_guard.dart';
import 'models.dart';
import 'project_transfer_widgets.dart';
import 'renovation_scope_widgets.dart';
import 'room_analysis_widgets.dart';
import 'room_draft.dart';
import 'room_photos.dart';
import 'room_prompt.dart';
import 'design_mode_widgets.dart';
import 'store.dart';
import 'image_viewer.dart';
import 'design_delete_widgets.dart';
import 'screen_toolbar.dart';
import 'context_help.dart';
import 'room_save_widgets.dart';
import 'brief_readiness.dart';
import 'app_session.dart';
import 'app_notices.dart';
import 'ai_usage.dart';
import 'ai_usage_widgets.dart';

enum _SetupExit { previous, workspace, rooms, projects }

/// Saved versions, rather than the transient generation card, are the source of
/// truth. They remain available across setup steps, navigation and restarts.
class _SetupSavedDesigns extends StatelessWidget {
  final RenovisionStore store;
  final String roomId;
  final bool enabled;
  final ValueChanged<DesignVersion> onOpen;
  const _SetupSavedDesigns({
    required this.store,
    required this.roomId,
    required this.enabled,
    required this.onOpen,
  });
  @override
  Widget build(BuildContext context) {
    final designs = store.designsFor(roomId);
    if (designs.isEmpty) return const SizedBox.shrink();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Saved designs (${designs.length})',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const Text(
              'Tap a design to open paint, crop, markup and refinement tools.',
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 116,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: designs.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final design = designs[index],
                      bytes = store.imageFor(designs[index].imageId);
                  return SizedBox(
                    width: 148,
                    child: Tooltip(
                      message: 'Edit ${design.title}',
                      child: InkWell(
                        key: ValueKey('setup-edit-design-${design.id}'),
                        onTap: enabled ? () => onOpen(design) : null,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: bytes == null
                                    ? const Icon(Icons.broken_image_outlined)
                                    : Image.memory(
                                        bytes,
                                        fit: BoxFit.cover,
                                        cacheWidth: 300,
                                        gaplessPlayback: true,
                                      ),
                              ),
                            ),
                            Text(
                              design.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RoomSetupScreen extends StatefulWidget {
  final RenovisionStore store;
  final String roomId;
  final Widget Function(String? designId) workspace;
  final WidgetBuilder? settingsBuilder;
  final WidgetBuilder? projectBuilder, projectsBuilder;
  final bool returnToWorkspace;
  const RoomSetupScreen({
    super.key,
    required this.store,
    required this.roomId,
    required this.workspace,
    this.settingsBuilder,
    this.projectBuilder,
    this.projectsBuilder,
    this.returnToWorkspace = false,
  });
  @override
  State<RoomSetupScreen> createState() => _RoomSetupScreenState();
}

class _RoomSetupScreenState extends State<RoomSetupScreen> {
  late final RoomDraft draft;
  late final PageExitGuard exitGuard;
  final scroll = ScrollController();
  bool analysing = false, generating = false, saving = false;
  bool get busy => analysing || generating || saving;
  String? message, designId;
  RenovationRoom get room => widget.store.roomById(widget.roomId)!;
  int get step => room.setupStep;
  DesignVersion? get selectedDesign {
    final designs = widget.store.designsFor(widget.roomId);
    return designs.where((d) => d.id == designId).firstOrNull ??
        designs.where((d) => d.id == room.approvedDesignId).firstOrNull ??
        designs.firstOrNull;
  }

  static const steps = [
    'Room photos',
    'Design direction',
    'Analyse and review',
    'Finalise and generate',
  ];

  @override
  void initState() {
    super.initState();
    draft = RoomDraft(widget.store, room);
    exitGuard = createPageExitGuard(() {
      draft.save();
    });
    draft.addListener(updateGuard);
    widget.store.documents.addListener(updateGuard);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      try {
        await widget.store.rememberRoom(widget.roomId);
      } catch (_) {
        /* Local room still available. */
      }
    });
  }

  void updateGuard() => exitGuard.setPending(
    draft.dirty || busy || widget.store.documents.pending,
  );

  Future<bool> save() async {
    if (!await draft.save()) {
      if (mounted) {
        setState(
          () => message = 'Saving failed. Keep this screen open and try again.',
        );
      }
      return false;
    }
    return true;
  }

  Future<void> move(int next) async {
    if (busy) return;
    setState(() {
      saving = true;
      message = null;
    });
    try {
      if (!await save()) return;
      await widget.store.updateRoom(room.copyWith(setupStep: next.clamp(0, 3)));
      if (scroll.hasClients) scroll.jumpTo(0);
    } catch (_) {
      if (mounted) {
        setState(
          () => message = 'Could not save your setup progress. Try again.',
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
      updateGuard();
    }
  }

  Future<void> leave({_SetupExit destination = _SetupExit.previous}) async {
    if (busy) return;
    setState(() => saving = true);
    try {
      if (!await save()) return;
      if (destination == _SetupExit.workspace) {
        await widget.store.updateRoom(room.copyWith(setupComplete: true));
      }
      if (widget.store.documents.linked(room.projectId)) {
        try {
          await widget.store.documents.save(room.projectId);
        } catch (_) {
          if (mounted) {
            showAppNotice(
              context,
              'Saved locally. The project file could not be updated; retry Save project when its location is available.',
            );
          }
        }
      }
      if (!mounted) return;
      if (destination == _SetupExit.projects) {
        Navigator.pushAndRemoveUntil<void>(
          context,
          MaterialPageRoute(builder: widget.projectsBuilder!),
          (_) => false,
        );
      } else if (destination == _SetupExit.rooms) {
        final previous = AppPageSessionScope.maybeOf(context)
            ?.projectRoute(room.projectId);
        if (previous != null) {
          Navigator.popUntil(context, (route) => route == previous);
        } else {
          Navigator.pushReplacement<void, void>(
            context,
            MaterialPageRoute(builder: widget.projectBuilder!),
          );
        }
      } else if (widget.returnToWorkspace) {
        Navigator.pop(
          context,
          destination == _SetupExit.workspace ? selectedDesign?.id : designId,
        );
      } else if (destination == _SetupExit.workspace) {
        Navigator.pushReplacement<void, void>(
          context,
          MaterialPageRoute(
            builder: (_) => widget.workspace(selectedDesign?.id),
          ),
        );
      } else {
        Navigator.pop(context);
      }
    } catch (_) {
      if (mounted) {
        setState(
          () => message = 'Could not finish saving. Your local work is retained; retry saving or choose a project file in Settings.',
        );
      }
    } finally {
      if (mounted) setState(() => saving = false);
      if (mounted) updateGuard();
    }
  }

  AiEditRequest request({bool analysis = false}) {
    final current = room;
    final sourceDesign = widget.store
        .designsFor(current.id)
        .where((d) => d.id == designId)
        .firstOrNull;
    final sourceId = sourceDesign?.imageId ?? current.primaryId;
    final supporting = {
      for (final id in current.photoIds.where((id) => id != sourceId))
        id:
            widget.store.imageFor(id) ??
            (throw const AiFailure('A room photo is unavailable.')),
    };
    final text = draft.preciseEdit ? draft.correction.text : draft.changes.text;
    if (draft.preciseEdit &&
        (text.trim().isEmpty || isWholeRoomRequest(text))) {
      throw const AiFailure(
        'Describe one specific correction, or choose Whole-room renovation.',
      );
    }
    final template = roomTemplatePrompt(current, draft);
    final prompt = analysis
        ? template
        : reviewedRoomPrompt(
            template,
            draft,
            sourceImageId: sourceId,
            proposalRequirements: roomTemplatePrompt(
              current,
              draft,
              conciseDesignDirection: true,
            ),
            supportingImageIds: supporting.keys,
          );
    if (prompt.length > 16000) {
      throw const AiFailure('Shorten the prompt before generating.');
    }
    return AiEditRequest(
      roomId: current.id,
      parentId: sourceDesign?.id,
      sourceImageId: sourceId,
      image: widget.store.imageFor(sourceId)!,
      supportingImages: supporting,
      styleIds: draft.styleIds.toList(),
      otherStyle: draft.otherStyle.text,
      prompt: prompt,
      instructions: text,
      precise: draft.preciseEdit,
      title:
          '${current.shortTypeName} ${draft.preciseEdit ? 'correction' : 'concept'}',
    );
  }

  Future<void> openDesign(DesignVersion design) async {
    if (busy || widget.store.isDesignDeleted(design.id)) return;
    setState(() => designId = design.id);
    await leave(destination: _SetupExit.workspace);
  }

  String previewPrompt() {
    final current = room;
    final sourceId =
        widget.store
            .designsFor(current.id)
            .where((d) => d.id == designId)
            .firstOrNull
            ?.imageId ??
        current.primaryId;
    return reviewedRoomPrompt(
      roomTemplatePrompt(current, draft),
      draft,
      sourceImageId: sourceId,
      proposalRequirements: roomTemplatePrompt(
        current,
        draft,
        conciseDesignDirection: true,
      ),
      supportingImageIds: current.photoIds.where((id) => id != sourceId),
    );
  }

  @override
  void dispose() {
    draft.removeListener(updateGuard);
    widget.store.documents.removeListener(updateGuard);
    exitGuard.dispose();
    draft.dispose();
    scroll.dispose();
    super.dispose();
  }

  Future<void> openSettings() async {
    if (busy || widget.settingsBuilder == null) return;
    setState(() => saving = true);
    updateGuard();
    try {
      if (await save() && mounted) {
        await Navigator.push<void>(
          context,
          MaterialPageRoute(builder: widget.settingsBuilder!),
        );
      }
    } finally {
      if (mounted) {
        setState(() => saving = false);
        updateGuard();
      }
    }
  }

  Future<void> chooseStep() async {
    if (busy) return;
    final next = await showDialog<int>(
      context: context,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('4-step room setup'),
        children: [
          for (var index = 0; index < steps.length; index++)
            SimpleDialogOption(
              onPressed: () => Navigator.pop(dialogContext, index),
              child: Row(
                children: [
                  Expanded(child: Text('${index + 1}. ${steps[index]}')),
                  if (index == step) const Icon(Icons.check, size: 20),
                ],
              ),
            ),
        ],
      ),
    );
    if (next != null && mounted) await move(next);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      widget.store,
      draft,
      widget.store.documents,
      widget.store.ai,
    ]),
    builder: (context, _) {
      final current = room;
      final preview = selectedDesign;
      return SavedAppPage(
        page: {
          'page': 'setup',
          'projectId': room.projectId,
          'roomId': room.id,
          'returnToWorkspace': widget.returnToWorkspace,
        },
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop && !busy) {
              leave();
            }
          },
          child: Scaffold(
            appBar: AppBar(
              title: Text(
                'Set up ${current.displayName}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(32),
                child: SizedBox(
                  height: 32,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Row(
                      children: [
                        AutosaveSwitch(store: widget.store, enabled: !busy),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                ScreenToolbar(
                  tools: [
                    ScreenTool(
                      ScreenAction.save,
                      label: 'Save project file',
                      onPressed: busy
                          ? null
                          : () => showProjectSaveDialog(
                              context,
                              store: widget.store,
                              projectId: current.projectId,
                              beforeSave: save,
                            ),
                    ),
                    ScreenTool(
                      ScreenAction.setup,
                      label: 'Guided room setup',
                      onPressed: busy ? null : chooseStep,
                    ),
                    if (widget.settingsBuilder != null)
                      ScreenTool(
                        ScreenAction.settings,
                        label: 'Room settings',
                        onPressed: busy ? null : openSettings,
                      ),
                    if (widget.projectBuilder != null)
                      ScreenTool(
                        ScreenAction.projectRooms,
                        label: 'Rooms & spaces',
                        menuOnly: true,
                        onPressed: busy
                            ? null
                            : () => leave(destination: _SetupExit.rooms),
                      ),
                    if (widget.projectsBuilder != null)
                      ScreenTool(
                        ScreenAction.projectsHome,
                        label: 'Projects home',
                        onPressed: busy
                            ? null
                            : () => leave(destination: _SetupExit.projects),
                      ),
                    ScreenTool(
                      ScreenAction.finishLater,
                      label: 'Finish later',
                      onPressed: busy ? null : () => leave(),
                    ),
                    ScreenTool.help(
                      context,
                      title: 'Room setup tools',
                      message: 'Start a room in four steps or open its workspace. Tap for navigation and saving.',
                      sections: const [
                        HelpSection(
                          'Setup or workspace',
                          'Open the workspace at any step without analysing or generating first. Tap a saved design for paint, crop, markup and refinement tools.',
                        ),
                        HelpSection(
                          'Return to your work',
                          'Rooms with designs reopen in the workspace. Unfinished rooms without designs resume their saved step. Guided room setup reopens the steps when needed.',
                        ),
                        HelpSection(
                          'Move between screens',
                          'The top arrow leaves setup. Bottom Back and Continue change steps. Home saves progress and returns to Projects in the current workspace. More tools includes Rooms & spaces and Finish later.',
                        ),
                        HelpSection(
                          'Keep a project file',
                          'Save writes a complete portable project file.',
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            body: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 950),
                child: ListView(
                  controller: scroll,
                  padding: const EdgeInsets.all(12),
                  children: [
                    Text(
                      'Step ${step + 1} of 4 · ${steps[step]}',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(value: (step + 1) / 4),
                    const SizedBox(height: 12),
                    Semantics(
                      liveRegion: true,
                      child: Text(
                        analysing
                            ? 'Analysing photos…'
                            : generating
                            ? 'Generating design and saving the result…'
                            : saving
                            ? 'Saving your work…'
                            : draft.status,
                      ),
                    ),
                    if (message != null) Text(message!),
                    const SizedBox(height: 16),
                    // Keep this slot mounted while results arrive: inserting it
                    // conditionally could dispose an active multi-image request.
                    _SetupSavedDesigns(
                      store: widget.store,
                      roomId: current.id,
                      enabled: !busy,
                      onOpen: openDesign,
                    ),
                    if (step == 0) ...[
                      const Text(
                        'Your first photos are saved. Add more angles if useful and choose the primary view. This sets the camera viewpoint for the design.',
                      ),
                      RoomPhotosCard(
                        store: widget.store,
                        room: current,
                        selectedPhotoId: current.primaryId,
                        onView: (id) {
                          widget.store
                              .setPrimaryPhoto(current.id, id)
                              .catchError((_) {
                                if (mounted) {
                                  setState(
                                    () => message =
                                        'Could not save the primary view.',
                                  );
                                }
                              });
                        },
                        includeContext: true,
                        onContextChanged: null,
                      ),
                      ProjectFileControls(
                        store: widget.store,
                        projectId: current.projectId,
                        beforeSave: save,
                      ),
                    ],
                    if (step == 1 || step == 3) ...[
                      if (step == 3)
                        ExpandableImage(
                          bytes: widget.store.imageFor(current.primaryId)!,
                          title: '${current.displayName} · original',
                          height: 220,
                        ),
                      DesignModeControls(draft: draft, enabled: !busy),
                      const SizedBox(height: 12),
                      TextField(
                        key: ValueKey('setup-goal-${draft.preciseEdit}'),
                        controller: draft.preciseEdit
                            ? draft.correction
                            : draft.changes,
                        minLines: 2,
                        maxLines: 5,
                        enabled: !busy,
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(),
                          labelText: draft.preciseEdit
                              ? 'Specific correction'
                              : 'Your renovation goal (optional)',
                          hintText:
                              'Modernise the whole room; keep the layout.',
                        ),
                      ),
                      if (!draft.preciseEdit)
                        TextButton(
                          onPressed: busy
                              ? null
                              : () {
                                  draft.changes.text = 'Suggest a coordinated whole-room design using these photos.';
                                },
                          child: const Text('Suggest a design for me'),
                        ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: draft.protected,
                        minLines: 2,
                        maxLines: 4,
                        enabled: !busy,
                        decoration: const InputDecoration(
                          labelText: 'What must stay? (optional)',
                          hintText: 'Layout, windows, favourite furniture…',
                          border: OutlineInputBorder(),
                        ),
                      ),
                      SwitchListTile(
                        title: const Text('Keep the existing layout'),
                        value: draft.keepLayout,
                        onChanged: busy ? null : draft.setKeepLayout,
                      ),
                      if (!draft.preciseEdit) ...[
                        RoomColourPaletteCard(
                          store: widget.store,
                          room: current,
                          preview: widget.store.imageFor(current.primaryId),
                        ),
                        DesignStyleControls(draft: draft),
                        ExpansionTile(
                          key: const ValueKey('setup-advanced'),
                          title: const Text('Advanced Keep / Replace controls'),
                          children: [RenovationScopeControls(draft: draft)],
                        ),
                      ],
                    ],
                    if (step == 2) ...[
                      if (!widget.store.ai.supportsAnalysis)
                        const Text(
                          'AI analysis is optional. Your room is saved; connect AI below or continue with a clearly labelled prepared brief.',
                        ),
                      RoomAnalysisCard(
                        store: widget.store,
                        draft: draft,
                        buildRequest: () => request(analysis: true),
                        onBusyChanged: (value) {
                          setState(() => analysing = value);
                          updateGuard();
                        },
                      ),
                      AiConnectionSettingsCard(ai: widget.store.ai),
                    ],
                    if (step == 3) ...[
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Create design images'),
                        subtitle: Text(
                          draft.analysis == null
                              ? 'Photo analysis is optional. Generate from your photos and choices.'
                              : 'Saved photo analysis is available. Review your choices, then generate images.',
                        ),
                        trailing: TextButton(
                          onPressed: busy ? null : () => move(2),
                          child: const Text('Review analysis'),
                        ),
                      ),
                      ExpansionTile(
                        title: const Text('Preview final prompt'),
                        children: [SelectableText(previewPrompt())],
                      ),
                      AiEditCard(
                        store: widget.store,
                        showSavedPreview: false,
                        draft: draft,
                        onImproveBrief: (target) =>
                            move(target == BriefTarget.room ? 0 : 1),
                        buildRequest: request,
                        onPendingChanged: (value) {
                          if (mounted) setState(() => generating = value);
                          updateGuard();
                        },
                        onSaved: (design) {
                          if (mounted) setState(() => designId = design.id);
                        },
                      ),
                      if (preview != null &&
                          widget.store.imageFor(preview.imageId) != null) ...[
                        Text(
                          preview.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        if (preview.aiProvider != null)
                          AiUsageSummary(
                            operation: 'Design',
                            model: preview.aiModel,
                            usage: preview.recipe?.toMap()['usage'] is Map
                                ? AiUsage.fromMap(
                                    preview.recipe!.toMap()['usage'] as Map,
                                  )
                                : null,
                          ),
                        ExpandableImage(
                          bytes: widget.store.imageFor(preview.imageId)!,
                          title: preview.title,
                          height: 180,
                        ),
                        FilledButton.tonalIcon(
                          key: const ValueKey('setup-edit-selected-design'),
                          onPressed: busy ? null : () => openDesign(preview),
                          icon: const Icon(Icons.edit_outlined),
                          label: const Text('Edit this design'),
                        ),
                      ],
                      DeletedDesignsCard(
                        store: widget.store,
                        roomId: current.id,
                      ),
                      ProjectFileControls(
                        store: widget.store,
                        projectId: current.projectId,
                        beforeSave: save,
                      ),
                    ],
                  ],
                ),
              ),
            ),
            bottomNavigationBar: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AiActivityStrip(
                    activity: widget.store.ai.activity,
                    roomId: current.id,
                    safeArea: false,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      alignment: WrapAlignment.end,
                      children: [
                        if (step < 3)
                          Tooltip(
                            message:
                                'Open design workspace with your saved choices',
                            child: TextButton(
                              key: const ValueKey('setup-open-workspace'),
                              onPressed: busy
                                  ? null
                                  : () => leave(
                                      destination: _SetupExit.workspace,
                                    ),
                              child: const Text('Workspace'),
                            ),
                          ),
                        if (step > 0)
                          OutlinedButton(
                            onPressed: busy ? null : () => move(step - 1),
                            child: const Text('Back'),
                          ),
                        if (step < 3)
                          FilledButton(
                            onPressed: busy ? null : () => move(step + 1),
                            child: Text(
                              step == 2 ? 'Continue to generation' : 'Continue',
                            ),
                          ),
                        if (step == 3)
                          FilledButton(
                            key: const ValueKey('setup-open-workspace'),
                            onPressed: busy
                                ? null
                                : () =>
                                      leave(destination: _SetupExit.workspace),
                            child: const Text('Open design workspace'),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
