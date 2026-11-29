import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hive_ce/hive_ce.dart';

import 'models.dart';
import 'australian_design.dart';
import 'room_analysis.dart';
import 'ai_service.dart';
import 'project_backup.dart';
import 'design_recipe.dart';
import 'local_paint.dart';
import 'file_transfer.dart';
import 'design_palettes.dart';
import 'design_styles.dart';
import 'room_features.dart';
import 'project_documents.dart';
import 'room_starters.dart';
import 'app_appearance.dart';
import 'wording_region.dart';
import 'archive_cleanup.dart';
import 'workspace_layout.dart';
import 'app_access.dart';
import 'free_photo_allowance.dart';

/// Stage 1 local-only prototype storage. Photos are kept in a dedicated box.
/// For production-scale image libraries, move large originals to app-private
/// files while retaining stable IDs in this metadata store.
class RenovisionStore extends ChangeNotifier {
  final Box<dynamic> records;
  final Box<dynamic> photos;
  final AiService ai;
  final AppFiles files;
  final AppAccess access;
  final bool tierTestWorkspace;
  late final ProjectDocuments documents;
  int _sequence = 0;
  final _purgingProjects = <String>{};
  bool _restoringAi = false;
  Future<void> _aiSettingsQueue = Future.value();
  Future<void> _diagnosticQueue = Future.value();
  Future<void> _workspaceQueue = Future.value();
  Future<void> _allowanceQueue = Future.value();
  late final ValueNotifier<AppThemeChoice> appearance;
  WorkspaceLayout get workspaceLayout =>
      WorkspaceLayout.fromMap(records.get('settings:workspace_layout'));
  Future<void> setWorkspaceLayout(WorkspaceLayout layout) async {
    await records.put('settings:workspace_layout', layout.toMap());
    await records.flush();
  }

  WordingRegion get wordingRegion =>
      WordingRegion.values
          .where((r) => r.name == records.get('settings:wording_region'))
          .firstOrNull ??
      WordingRegion.australia;
  Future<void> setWordingRegion(WordingRegion region) async {
    await records.put('settings:wording_region', region.name);
    notifyListeners();
  }

  Future<void> setAppTheme(AppThemeChoice choice) async {
    await records.put('settings:appearance', {
      'theme': choice.name,
      'brandThemeVersion': 1,
    });
    // Device appearance is not a project edit or a portable-file revision.
    appearance.value = choice;
  }

  RenovisionStore({
    required this.records,
    required this.photos,
    AiService? ai,
    AppFiles? files,
    AppAccess? access,
    this.tierTestWorkspace = false,
  }) : ai = ai ?? AiService(),
       files = files ?? createAppFiles(),
       access = access ?? AppAccess() {
    this.ai.featureGuard = (feature, inputs) async {
      if (this.access.unrestricted) return;
      try {
        final allowed = await requireFeatures({feature}, online: true);
        await _claimFreePhotos(inputs, allowed);
      } on AccessFailure catch (error) {
        throw AiFailure(error.message);
      }
    };
    final savedAppearance = records.get('settings:appearance');
    appearance = ValueNotifier(AppThemeChoice.fromSaved(savedAppearance));
    documents = ProjectDocuments(
      encode: (id) => backupFor(id).encode(),
      autosave: () => autosaveEnabled,
    );
    addListener(documents.changed);
    this.ai.addListener(_rememberAiConnection);
    this.ai.diagnostics.restore(records.get('settings:ai_diagnostics'));
    this.ai.diagnostics.addListener(_rememberDiagnostics);
  }

  void _rememberDiagnostics() {
    final snapshot = ai.diagnostics.entries.reversed.toList();
    _diagnosticQueue = _diagnosticQueue
        .catchError((_) {})
        .then((_) async {
          await records.put('settings:ai_diagnostics', snapshot);
          await records.flush();
        })
        .catchError((_) {
          /* Diagnostic storage cannot fail an AI result. */
        });
  }

  void _rememberAiConnection() {
    if (_restoringAi) return;
    final snapshot = ai.rememberedConnection;
    _aiSettingsQueue = _aiSettingsQueue
        .catchError((_) {})
        .then((_) async {
          if (snapshot == null) {
            await records.delete('settings:ai_connection');
          } else {
            await records.put('settings:ai_connection', snapshot);
          }
        })
        .catchError((_) {
          ai.connectionNotice = 'AI is connected, but its settings could not be remembered on this device.';
        });
  }

  Future<void> restoreAiConnection() async {
    final saved = records.get('settings:ai_connection');
    if (saved is! Map) return;
    _restoringAi = true;
    try {
      await ai.restoreConnection(saved);
    } finally {
      _restoringAi = false;
    }
  }

  @override
  void dispose() {
    appearance.dispose();
    ai.diagnostics.removeListener(_rememberDiagnostics);
    ai.removeListener(_rememberAiConnection);
    removeListener(documents.changed);
    documents.dispose();
    ai.dispose();
    access.dispose();
    super.dispose();
  }

  String _newId() => '${DateTime.now().microsecondsSinceEpoch}_${_sequence++}';

  int get activeRoomCount =>
      projects.fold(0, (count, project) => count + roomsFor(project.id).length);

  /// Read-only presentation checks. Actual writes still validate permissions
  /// inside the serialized workspace operation, including concurrent requests.
  String? workspaceCreationRestriction({
    int additionalProjects = 0,
    int additionalRooms = 0,
    String? projectId,
  }) {
    final allowed = access.permissions;
    if (!allowed.allows(AppFeature.workspace)) {
      return 'Creating work is unavailable. Check Plans & access in Settings.';
    }
    if (projectId != null && freeProjectNeedsStandard(projectId)) {
      return 'This Free project belongs to another installation. You can view and export it; Standard is needed to add rooms or photos.';
    }
    final projectsLimit = allowed.projectLimit, roomsLimit = allowed.roomLimit;
    if (projectsLimit != null &&
        projects.length + additionalProjects > projectsLimit) {
      return '${allowed.label} is limited to $projectsLimit active project${projectsLimit == 1 ? '' : 's'}. Open your saved project to continue.'
          '${allowed.tier == AppTier.free ? ' Standard allows more projects.' : ''}';
    }
    if (roomsLimit != null && activeRoomCount + additionalRooms > roomsLimit) {
      return '${allowed.label} is limited to $roomsLimit active room${roomsLimit == 1 ? '' : 's'}. Open your saved room to continue.'
          '${allowed.tier == AppTier.free ? ' Standard allows more rooms.' : ''}';
    }
    return null;
  }

  String? get newOriginalPhotoRestriction {
    final workspace = workspaceCreationRestriction();
    if (workspace != null) return workspace;
    final allowed = access.permissions,
        limit = access.permissions.originalPhotoLimit;
    if (limit == null) return null;
    final saved = records.get(_allowanceKey);
    if (saved == null) return null;
    try {
      if (FreePhotoAllowance.restore(saved).originals.length < limit) {
        return null;
      }
    } on AccessFailure catch (error) {
      return error.message;
    }
    return '${allowed.label} includes $limit chosen original photo${limit == 1 ? '' : 's'}. Keep designing from your saved photo.'
        '${allowed.tier == AppTier.free ? ' Additional original photos need Standard.' : ''}';
  }

  Future<AppPermissions> requireFeatures(
    Set<AppFeature> features, {
    bool online = false,
    int additionalProjects = 0,
    int additionalRooms = 0,
  }) async {
    final allowed = await access.requireFeatures(features, online: online);
    if (features.every((feature) => feature == AppFeature.savedWork)) {
      return allowed;
    }
    if ((allowed.projectLimit != null &&
            projects.length + additionalProjects > allowed.projectLimit!) ||
        (allowed.roomLimit != null &&
            activeRoomCount + additionalRooms > allowed.roomLimit!)) {
      throw AccessFailure(
        '${allowed.label}: ${allowed.workspaceSummary}. '
        'Use Standard for additional workspaces, or manage your active projects and rooms. '
        'Saved and restored work remains available to view and export.',
      );
    }
    return allowed;
  }

  Future<AppPermissions> requireFeature(
    AppFeature feature, {
    bool online = false,
    int additionalProjects = 0,
    int additionalRooms = 0,
  }) => requireFeatures(
    {feature},
    online: online,
    additionalProjects: additionalProjects,
    additionalRooms: additionalRooms,
  );

  Future<void> requireImageFeature(AppFeature feature, Uint8List image) async {
    final allowed = await requireFeature(feature);
    await _claimFreePhotos([image], allowed);
  }

  /// Existing designs may predate Free testing. Follow their saved ancestry so
  /// the chosen Free photo is the immutable original, not an AI/cropped result.
  Future<void> requireRoomImageFeature(
    AppFeature feature,
    String roomId,
    String imageId, {
    bool online = false,
  }) async {
    final allowed = await requireFeature(feature, online: online);
    if (allowed.originalPhotoLimit == null) return;
    checkRoomEditing(roomId);
    final room = roomById(roomId);
    if (room == null || !_roomHasImage(room, imageId)) {
      throw const AccessFailure('The selected room image is unavailable.');
    }
    final designs = _storedDesigns
        .where((design) => design.roomId == roomId)
        .toList();
    final byImage = {for (final design in designs) design.imageId: design};
    final byId = {for (final design in designs) design.id: design};
    String? originalFor(String id) {
      final seen = <String>{};
      while (!room.photoIds.contains(id)) {
        final design = byImage[id];
        if (!seen.add(id) || design == null) return null;
        id =
            design.sourceImageId ??
            byId[design.parentId]?.imageId ??
            room.originalId;
      }
      return id;
    }

    final rootId = originalFor(imageId);
    if (rootId == null) {
      throw const AccessFailure(
        'The original photo for this design could not be identified. Saved images are kept.',
      );
    }
    final root = imageFor(rootId), selected = imageFor(imageId);
    if (root == null || selected == null) {
      throw const AccessFailure(
        'The original or selected photo is unavailable.',
      );
    }
    try {
      await _withPhotoAllowance((allowance) {
        final rootHash = FreePhotoAllowance.fingerprint(root);
        if (!allowance.originals.contains(rootHash)) {
          // Older tests could bind the first selected AI result as the original.
          // Repair that slot only when saved ancestry ties it to this same photo.
          for (final design in designs) {
            if (originalFor(design.imageId) != rootId) continue;
            final bytes = imageFor(design.imageId);
            if (bytes == null) continue;
            final oldHash = FreePhotoAllowance.fingerprint(bytes);
            if (allowance.originals.remove(oldHash)) {
              allowance.originals.add(rootHash);
              allowance.derivatives.updateAll(
                (_, value) => value == oldHash ? rootHash : value,
              );
            }
          }
        }
        allowance.claim([root], allowed.originalPhotoLimit!);
        if (imageId != rootId) {
          allowance.derivatives[FreePhotoAllowance.fingerprint(selected)] =
              rootHash;
        }
      });
    } on AccessFailure {
      rethrow;
    } catch (_) {
      throw const AccessFailure(
        'The Free photo history could not be saved. Check device storage; your images are retained.',
      );
    }
  }

  Future<void> requireAiImageAccess(
    AppFeature feature,
    String roomId,
    String imageId,
  ) async {
    if (access.unrestricted) return;
    try {
      await requireRoomImageFeature(feature, roomId, imageId, online: true);
    } on AccessFailure catch (error) {
      throw AiFailure(error.message);
    }
  }

  // Serialize quota decisions with writes so double taps cannot create two
  // Free workspaces. Failed writes do not break subsequent requests.
  Future<T> _workspaceWrite<T>(Future<T> Function() action) {
    if (access.unrestricted) return action();
    final task = _workspaceQueue.then((_) => action());
    _workspaceQueue = task.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return task;
  }

  static const _freePhotoKey = 'settings:free_photo_allowance_v1';
  String get _allowanceKey => tierTestWorkspace
      ? 'settings:test_free_photo_allowance_v1'
      : _freePhotoKey;

  Future<void> setPrivateTestTier(AppTier tier) async {
    if (!tierTestWorkspace ||
        !access.privateBuild ||
        (tier != AppTier.free && tier != AppTier.standard)) {
      throw const AccessFailure(
        'Use the separate private tier-testing workspace.',
      );
    }
    if (ai.activity.active) {
      throw const AccessFailure(
        'Wait for the current AI request to finish before switching tiers.',
      );
    }
    await records.put('settings:private_test_tier', tier.name);
    await records.flush();
    access.setTestTier(tier);
    notifyListeners();
  }

  Future<void> _withPhotoAllowance(void Function(FreePhotoAllowance) action) {
    final task = _allowanceQueue.then((_) async {
      final allowance = FreePhotoAllowance.restore(records.get(_allowanceKey));
      action(allowance);
      await records.put(_allowanceKey, allowance.toMap());
      await records.flush();
    });
    _allowanceQueue = task.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return task;
  }

  Future<void> _claimFreePhotos(
    List<Uint8List> inputs,
    AppPermissions allowed,
  ) async {
    if (inputs.isEmpty || allowed.originalPhotoLimit == null) return;
    try {
      await _withPhotoAllowance(
        (allowance) => allowance.claim(inputs, allowed.originalPhotoLimit!),
      );
    } on AccessFailure {
      rethrow;
    } catch (_) {
      throw const AccessFailure(
        'The Free photo allowance could not be saved. Check device storage before starting new work.',
      );
    }
  }

  Future<void> _rememberImportedOrigin(ProjectBackup backup) async {
    final code = backup.project.freeInstallationCode;
    if (access.unrestricted || code == null) return;
    await _withPhotoAllowance((allowance) {
      if (code != allowance.installationCode) {
        allowance.foreignPhotos.addAll(
          backup.photos.values.map(FreePhotoAllowance.fingerprint),
        );
      }
    });
  }

  bool freeProjectNeedsStandard(String projectId) {
    final origin = projectById(projectId)?.freeInstallationCode;
    if (access.permissions.tier != AppTier.free || origin == null) return false;
    final local = records.get(_allowanceKey);
    return local is! Map || local['installationCode'] != origin;
  }

  void checkRoomEditing(String roomId) {
    final room = roomById(roomId);
    if (room != null && freeProjectNeedsStandard(room.projectId)) {
      throw const AccessFailure(
        'This Free project belongs to another installation. You can view and export it. Standard is needed to resume editing or AI work.',
      );
    }
  }

  void checkAiRoom(String roomId) {
    try {
      checkRoomEditing(roomId);
    } on AccessFailure catch (error) {
      throw AiFailure(error.message);
    }
  }

  /// A derived version stays usable after deleting its source/room. This ledger
  /// is installation data, never restored from an editable project document.
  Future<void> _rememberFreeDerivative(
    String sourceId,
    Uint8List result,
  ) async {
    if (access.unrestricted || records.get(_allowanceKey) == null) return;
    await _withPhotoAllowance((allowance) {
      final source = imageFor(sourceId);
      if (source != null) {
        final hash = FreePhotoAllowance.fingerprint(source);
        final root = allowance.originals.contains(hash)
            ? hash
            : allowance.derivatives[hash];
        if (root != null) {
          allowance.derivatives[FreePhotoAllowance.fingerprint(result)] = root;
        }
      }
    });
  }

  String _briefReviewKey(String roomId, bool precise) =>
      'settings:brief_review:$roomId:${precise ? 'precise' : 'design'}';

  bool briefGuidanceReviewed(String roomId, {required bool precise}) {
    final saved = records.get(_briefReviewKey(roomId, precise));
    return saved is Map && saved['reviewed'] == true;
  }

  Future<void> rememberBriefReview(
    String roomId, {
    required bool precise,
  }) async {
    if (roomById(roomId) == null) return;
    await records.put(_briefReviewKey(roomId, precise), {'reviewed': true});
    // Device guidance preference, not a project edit or generation recipe.
  }

  RenovationRoom? get resumeRoom {
    final saved = records.get('settings:resume');
    final previous = saved is Map ? roomById(saved['roomId'].toString()) : null;
    final previousProject = previous == null
        ? null
        : projectById(previous.projectId);
    if (previous != null &&
        previousProject != null &&
        !previousProject.archived &&
        !previousProject.deleted) {
      return previous;
    }
    final rooms = projects.expand((p) => roomsFor(p.id)).toList()
      ..sort((a, b) => b.created.compareTo(a.created));
    return rooms.isEmpty ? null : rooms.first;
  }

  Future<void> rememberRoom(String roomId) async {
    if (roomById(roomId) == null) return;
    await records.put('settings:resume', {'roomId': roomId});
    notifyListeners();
  }

  static const defaultHomeCoverSampleId = 'coastal_living';

  String get homeCoverSampleId {
    final saved = records.get('settings:home_cover');
    final id = saved is Map ? saved['sampleId'] : null;
    return roomStarters.any((sample) => sample.id == id)
        ? id as String
        : defaultHomeCoverSampleId;
  }

  String get homeCoverAsset =>
      roomStarters.firstWhere((sample) => sample.id == homeCoverSampleId).asset;

  bool _validHomeCoverImage(String roomId, String imageId) {
    final room = roomById(roomId);
    final project = room == null ? null : projectById(room.projectId);
    return room != null &&
        project != null &&
        !project.archived &&
        !project.deleted &&
        imageFor(imageId) != null &&
        (room.photoIds.contains(imageId) ||
            designsFor(roomId).any((design) => design.imageId == imageId));
  }

  String? get homeCoverImageId {
    final saved = records.get('settings:home_cover');
    if (saved is! Map ||
        saved['roomId'] is! String ||
        saved['imageId'] is! String) {
      return null;
    }
    return _validHomeCoverImage(saved['roomId'], saved['imageId'])
        ? saved['imageId'] as String
        : null;
  }

  Future<void> setHomeCoverSample(String id) async {
    if (!roomStarters.any((sample) => sample.id == id)) {
      throw ArgumentError('Choose an app example.');
    }
    await records.put('settings:home_cover', {'sampleId': id});
    notifyListeners();
  }

  Future<void> setHomeCoverImage(String roomId, String imageId) async {
    if (!_validHomeCoverImage(roomId, imageId)) {
      throw ArgumentError('Choose an available room photo or design.');
    }
    await records.put('settings:home_cover', {
      'roomId': roomId,
      'imageId': imageId,
    });
    notifyListeners();
  }

  bool get autosaveEnabled {
    final settings = records.get('settings:saving');
    return settings is! Map || settings['autosave'] != false;
  }

  Future<void> setAutosaveEnabled(bool enabled) async {
    await records.put('settings:saving', {'autosave': enabled});
    notifyListeners();
  }

  DateTime? get lastStorageCheck {
    final value = records.get('meta:storage_check');
    return value is Map
        ? DateTime.tryParse(value['checkedAt'].toString())
        : null;
  }

  /// Explicit small write/read check; never overwrite any project/photo record.
  /// A successful check proves this session's writes, not restart durability.
  Future<void> checkLocalStorage() async {
    final token = _newId();
    final probe = Uint8List.fromList(token.codeUnits);
    await photos.put('diagnostic:storage_check', probe);
    if (!listEquals(imageFor('diagnostic:storage_check'), probe)) {
      throw StateError('Photo storage read-back failed.');
    }
    await records.put('meta:storage_check', {
      'token': token,
      'checkedAt': DateTime.now().toUtc().toIso8601String(),
    });
    final saved = records.get('meta:storage_check');
    if (saved is! Map || saved['token'] != token) {
      throw StateError('Project storage read-back failed.');
    }
    notifyListeners();
  }

  List<RenovationProject> get storedProjects =>
      records.keys
          .where((key) => key.toString().startsWith('project:'))
          .map((key) => RenovationProject.fromMap(records.get(key) as Map))
          .toList()
        ..sort((a, b) => b.created.compareTo(a.created));

  List<RenovationProject> get projects =>
      storedProjects.where((p) => !p.archived && !p.deleted).toList();
  List<RenovationProject> get archivedProjects =>
      storedProjects.where((p) => p.archived || p.deleted).toList();

  String projectLabel(RenovationProject project) {
    final matches =
        storedProjects
            .where(
              (p) =>
                  p.name.trim().toLowerCase() ==
                  project.name.trim().toLowerCase(),
            )
            .toList()
          ..sort((a, b) => a.id.compareTo(b.id));
    if (matches.length < 2) return project.name;
    return '${project.name} · ${matches.indexWhere((p) => p.id == project.id) + 1}';
  }

  String uniqueProjectName(String proposed, {String? excludingId}) {
    final base = _validName(proposed);
    final used = storedProjects
        .where((p) => p.id != excludingId)
        .map((p) => p.name.trim().toLowerCase())
        .toSet();
    if (!used.contains(base.toLowerCase())) return base;
    for (var n = 2; ; n++) {
      final suffix = ' ($n)';
      final candidate =
          '${base.substring(0, base.length.clamp(0, 80 - suffix.length))}$suffix';
      if (!used.contains(candidate.toLowerCase())) return candidate;
    }
  }

  Future<void> archiveProject(
    String id, {
    bool delete = false,
    required String confirmation,
  }) async {
    if (ai.activity.active || _purgingProjects.contains(id)) {
      throw StateError('Wait for the AI request to finish.');
    }
    final current = projectById(id);
    if (current == null || confirmation.trim() != current.name) {
      throw ArgumentError('Type the project name to confirm.');
    }
    await documents.flushAndDetach(
      id,
      beforeDetach: () => records.put('project:$id', {
        ...current.toMap(),
        'archived': !delete,
        'deleted': delete,
      }),
    );
    notifyListeners();
  }

  Future<void> restoreProject(String id) async {
    if (_purgingProjects.contains(id)) throw StateError('Cleanup is running.');
    final current = projectById(id);
    if (current == null) throw StateError('Project unavailable.');
    await records.put('project:$id', {
      ...current.toMap(),
      'archived': false,
      'deleted': false,
    });
    notifyListeners();
  }

  ArchiveRemovalPlan archiveRemovalPlan(String id) =>
      ArchiveRemovalPlan.inspect(records, photos, id);

  Future<void> purgeArchivedProject(
    String id, {
    required String confirmation,
    required String revision,
  }) async {
    if (ai.activity.active || _purgingProjects.isNotEmpty) {
      throw StateError('Wait for the current operation to finish.');
    }
    var plan = archiveRemovalPlan(id);
    if (confirmation.trim() != plan.project.name) {
      throw ArgumentError(
        'Type the project name to confirm permanent deletion.',
      );
    }
    if (revision != plan.revision) {
      throw StateError('The archive changed. Review it again.');
    }
    _purgingProjects.add(id);
    try {
      await documents.flushAndDetach(id);
      plan = archiveRemovalPlan(id);
      if (revision != plan.revision) {
        throw StateError('The archive changed. Review it again.');
      }
      try {
        for (final key in plan.records.keys) {
          await records.delete(key);
        }
        for (final key in plan.images.keys) {
          await photos.delete(key);
        }
      } catch (_) {
        // Restore snapshots on an ordinary write failure. Active projects and
        // exported files were never deletion targets. Keep project metadata last.
        var recovered = true;
        for (final entry in plan.images.entries) {
          try {
            await photos.put(entry.key, entry.value);
          } catch (_) {
            recovered = false;
          }
        }
        for (final entry in plan.records.entries.toList().reversed) {
          try {
            await records.put(entry.key, entry.value);
          } catch (_) {
            recovered = false;
          }
        }
        throw StateError(
          recovered
              ? 'Cleanup failed; the local archive was restored. Check storage and retry.'
              : 'Cleanup was interrupted and recovery is incomplete. Restore your offline backup.',
        );
      }
    } finally {
      _purgingProjects.remove(id);
      notifyListeners();
    }
  }

  List<RenovationRoom> roomsFor(
    String projectId, {
    bool includeDeleted = false,
  }) =>
      records.keys
          .where((key) => key.toString().startsWith('room:'))
          .map((key) => RenovationRoom.fromMap(records.get(key) as Map))
          .where(
            (r) => r.projectId == projectId && (includeDeleted || !r.deleted),
          )
          .toList()
        ..sort((a, b) => b.created.compareTo(a.created));

  List<DesignVersion> get _storedDesigns =>
      records.keys
          .where((key) => key.toString().startsWith('design:'))
          .map((key) => DesignVersion.fromMap(records.get(key) as Map))
          .toList()
        ..sort((a, b) => b.created.compareTo(a.created));
  List<DesignVersion> get storedDesignsForUsage => _storedDesigns;
  Future<void> setImageBudget(double? value) async {
    if (value == null) {
      await records.delete('settings:image_budget_usd');
    } else {
      if (!value.isFinite || value < 0) {
        throw ArgumentError('Use a valid budget.');
      }
      await records.put('settings:image_budget_usd', value);
    }
    notifyListeners();
  }

  List<DesignVersion> get allDesigns {
    final hiddenProjects = archivedProjects.map((p) => p.id).toSet();
    final deletedRooms = <String>{
      for (final key in records.keys)
        if (key.toString().startsWith('room:') &&
            records.get(key) is Map &&
            ((records.get(key) as Map)['deleted'] == true ||
                hiddenProjects.contains(
                  (records.get(key) as Map)['projectId'],
                )))
          key.toString().substring(5),
    };
    return _storedDesigns
        .where((d) => !d.deleted && !deletedRooms.contains(d.roomId))
        .toList();
  }

  List<DesignVersion> deletedDesignsFor(String roomId) =>
      _storedDesigns.where((d) => d.roomId == roomId && d.deleted).toList();

  bool isDesignDeleted(String id) {
    final value = records.get('design:$id');
    return value is! Map || value['deleted'] == true;
  }

  List<DesignVersion> designsFor(String roomId) =>
      allDesigns.where((d) => d.roomId == roomId).toList();

  RenovationProject? projectById(String id) {
    final value = records.get('project:$id');
    return value is Map ? RenovationProject.fromMap(value) : null;
  }

  String _validName(String value) {
    final name = value.trim();
    if (name.isEmpty || name.length > 80) {
      throw ArgumentError('Use a name between 1 and 80 characters.');
    }
    return name;
  }

  Future<void> renameProject(String id, String name) async {
    final trimmed = _validName(name);
    final current = records.get('project:$id');
    if (current is! Map) throw StateError('Project is unavailable.');
    if (storedProjects.any(
      (p) => p.id != id && p.name.toLowerCase() == trimmed.toLowerCase(),
    )) {
      throw ArgumentError(
        'A project already has this name. Choose a different name.',
      );
    }
    await records.put('project:$id', {...current, 'name': trimmed});
    notifyListeners();
  }

  Future<void> renameRoom(String id, String name) async {
    final trimmed = _validName(name);
    final current = records.get('room:$id');
    if (current is! Map) throw StateError('Room is unavailable.');
    await records.put('room:$id', {
      ...current,
      'name': trimmed,
      'automaticLiveName': false,
    });
    notifyListeners();
  }

  RenovationRoom? roomById(String id) {
    final value = records.get('room:$id');
    if (value is! Map) return null;
    final room = RenovationRoom.fromMap(value);
    return room.deleted ? null : room;
  }

  List<RenovationRoom> deletedRoomsFor(String projectId) => roomsFor(
    projectId,
    includeDeleted: true,
  ).where((r) => r.deleted).toList();

  Future<void> deleteRoom(String id, {required String confirmation}) async {
    if (ai.activity.active) {
      throw StateError('Wait for the AI request to finish.');
    }
    final room = roomById(id);
    if (room == null) throw StateError('Room is unavailable.');
    if (confirmation.trim() != room.displayName) {
      throw ArgumentError('Enter the room name exactly to delete it.');
    }
    await records.put('room:$id', room.copyWith(deleted: true).toMap());
    notifyListeners();
  }

  Future<void> restoreRoom(String id) async {
    final value = records.get('room:$id');
    if (value is! Map || value['deleted'] != true) {
      throw StateError('Deleted room is unavailable.');
    }
    final room = RenovationRoom.fromMap(value);
    if (projectById(room.projectId) == null) {
      throw StateError('Project is unavailable.');
    }
    await records.put('room:$id', room.copyWith(deleted: false).toMap());
    notifyListeners();
  }

  Uint8List? imageFor(String id) {
    final value = photos.get(id);
    if (value is Uint8List) return value;
    if (value is List<int>) return Uint8List.fromList(value);
    return null;
  }

  ProjectBackup backupFor(String projectId) {
    final raw = records.get('project:$projectId');
    if (raw is! Map) throw const BackupFailure('Project is unavailable.');
    final rooms = roomsFor(projectId, includeDeleted: true);
    final roomIds = rooms.map((room) => room.id).toSet();
    final designs = _storedDesigns
        .where((design) => roomIds.contains(design.roomId))
        .toList();
    final ids = <String>{
      ...rooms.expand((room) => room.photoIds),
      ...designs.map((design) => design.imageId),
      ...designs.map((design) => design.sourceImageId).whereType<String>(),
      ...designs.expand((design) => design.supportingImageIds),
    };
    final images = <String, Uint8List>{};
    for (final id in ids) {
      final bytes = imageFor(id);
      if (bytes == null) {
        throw const BackupFailure(
          'A project image is missing. Backup was not created.',
        );
      }
      images[id] = Uint8List.fromList(bytes);
    }
    return ProjectBackup(
      project: RenovationProject.fromMap({
        ...raw,
        if (access.permissions.tier == AppTier.free &&
            raw['freeInstallationCode'] == null &&
            records.get(_allowanceKey) is Map)
          'freeInstallationCode':
              (records.get(_allowanceKey) as Map)['installationCode'],
      }),
      rooms: rooms,
      designs: designs,
      photos: images,
    );
  }

  /// Open keeps portable identities; restoreBackup deliberately creates a copy.
  /// Conflicts are decided by the UI, never silently overwritten.
  Future<RenovationProject> openBackup(ProjectBackup backup) async {
    final checked = ProjectBackup.decode(backup.encode());
    await _rememberImportedOrigin(checked);
    final existing = projectById(checked.project.id);
    if (existing != null) {
      if (backupFor(existing.id).contentSignature != checked.contentSignature) {
        throw const BackupFailure(
          'This file differs from the local project. Keep local work or restore a separate copy.',
        );
      }
      return existing;
    }
    final staged = <String, Map<String, dynamic>>{
      for (final room in checked.rooms) 'room:${room.id}': room.toMap(),
      for (final design in checked.designs)
        'design:${design.id}': design.toMap(),
      'project:${checked.project.id}': checked.project.toMap(),
    };
    if (staged.keys.any((key) => records.get(key) != null) ||
        checked.photos.keys.any((id) => photos.get(id) != null)) {
      throw const BackupFailure(
        'This file shares image or room identifiers with existing work. Use Restore copy to keep both projects safely.',
      );
    }
    final writtenRecords = <String>[], writtenPhotos = <String>[];
    try {
      for (final photo in checked.photos.entries) {
        writtenPhotos.add(photo.key);
        await photos.put(photo.key, photo.value);
      }
      // Publish the project last, after every validated image and child record.
      for (final entry in staged.entries) {
        writtenRecords.add(entry.key);
        await records.put(entry.key, entry.value);
      }
    } catch (_) {
      var failedCleanup = false;
      for (final key in writtenRecords.reversed) {
        try {
          await records.delete(key);
        } catch (_) {
          failedCleanup = true;
        }
      }
      for (final id in writtenPhotos) {
        try {
          await photos.delete(id);
        } catch (_) {
          failedCleanup = true;
        }
      }
      throw BackupFailure(
        failedCleanup
            ? 'Open failed and some newly staged records need recovery. Existing work was not overwritten. Keep the file and check storage.'
            : 'The project could not be opened. Newly staged records were removed; existing work is unchanged.',
      );
    }
    notifyListeners();
    return checked.project;
  }

  /// Restore into new identifiers; publish the project last. Roll back only
  /// identifiers allocated by this operation if a write fails.
  Future<RenovationProject> restoreBackup(
    ProjectBackup backup, {
    String? projectName,
    String? targetProjectId,
  }) async {
    // Callers cannot bypass validation by constructing a ProjectBackup directly.
    final validated = ProjectBackup.decode(backup.encode());
    await _rememberImportedOrigin(validated);
    String recordId(String type) {
      var id = _newId();
      while (records.get('$type:$id') != null) {
        id = _newId();
      }
      return id;
    }

    final restoredBaseName = validated.project.name.replaceFirst(
      RegExp(r'(?:\s+\(restored\)(?:\s+\(\d+\))?)+\s*$', caseSensitive: false),
      '',
    );
    final target = targetProjectId == null
        ? null
        : projectById(targetProjectId);
    if (targetProjectId != null &&
        (target == null ||
            target.archived ||
            target.deleted ||
            ai.activity.active)) {
      throw const BackupFailure(
        'Open an active project and finish AI work before importing rooms.',
      );
    }
    final project =
        target ??
        RenovationProject(
          id: recordId('project'),
          freeInstallationCode: validated.project.freeInstallationCode,
          name: projectName == null
              ? uniqueProjectName(
                  '${restoredBaseName.substring(0, restoredBaseName.length.clamp(0, 69))} (restored)',
                )
              : uniqueProjectName(projectName),
          created: validated.project.created,
        );
    final roomIds = {
      for (final room in validated.rooms) room.id: recordId('room'),
    };
    final designIds = {
      for (final design in validated.designs) design.id: recordId('design'),
    };
    final photoIds = <String, String>{};
    for (final id in validated.photos.keys) {
      var newId = 'photo_${_newId()}';
      while (photos.get(newId) != null) {
        newId = 'photo_${_newId()}';
      }
      photoIds[id] = newId;
    }
    final stagedRecords = <String, Map<String, dynamic>>{};
    for (final room in validated.rooms) {
      stagedRecords['room:${roomIds[room.id]}'] = {
        ...room.toMap(),
        'id': roomIds[room.id],
        'projectId': project.id,
        'originalId': photoIds[room.originalId],
        'additionalPhotoIds': room.additionalPhotoIds
            .map((id) => photoIds[id]!)
            .toList(),
        'primaryPhotoId': room.primaryPhotoId == null
            ? null
            : photoIds[room.primaryPhotoId],
        'paintDrafts': {
          for (final entry in room.paintDrafts.entries)
            photoIds[entry.key]!: entry.value.toMap(),
        },
        'approvedDesignId': room.approvedDesignId == null
            ? null
            : designIds[room.approvedDesignId],
        if (room.analysis != null)
          'analysis': {
            ...room.analysis!.toMap(),
            'sourceImageId': photoIds[room.analysis!.sourceImageId],
            'supportingImageIds': room.analysis!.supportingImageIds
                .map((id) => photoIds[id]!)
                .toList(),
          },
      };
    }
    for (final design in validated.designs) {
      stagedRecords['design:${designIds[design.id]}'] = {
        ...design.toMap(),
        if (design.recipe?.analysis != null)
          'recipe': {
            ...design.recipe!.toMap(),
            'analysis': {
              ...design.recipe!.analysis!.toMap(),
              'sourceImageId': photoIds[design.recipe!.analysis!.sourceImageId],
              'supportingImageIds': design.recipe!.analysis!.supportingImageIds
                  .map((id) => photoIds[id]!)
                  .toList(),
            },
          },
        'id': designIds[design.id],
        'roomId': roomIds[design.roomId],
        'imageId': photoIds[design.imageId],
        'supportingImageIds': design.supportingImageIds
            .map((id) => photoIds[id]!)
            .toList(),
        'parentId': design.parentId == null ? null : designIds[design.parentId],
        'sourceImageId': design.sourceImageId == null
            ? null
            : photoIds[design.sourceImageId],
      };
    }
    if (target == null) {
      stagedRecords['project:${project.id}'] = project.toMap();
    }
    final writtenPhotos = <String>[];
    final writtenRecords = <String>[];
    try {
      for (final entry in validated.photos.entries) {
        writtenPhotos.add(photoIds[entry.key]!);
        await photos.put(photoIds[entry.key]!, entry.value);
      }
      for (final entry in stagedRecords.entries) {
        writtenRecords.add(entry.key);
        await records.put(entry.key, entry.value);
      }
    } catch (_) {
      var cleanupFailed = false;
      for (final key in writtenRecords.reversed) {
        try {
          await records.delete(key);
        } catch (_) {
          cleanupFailed = true;
        }
      }
      for (final id in writtenPhotos) {
        try {
          await photos.delete(id);
        } catch (_) {
          cleanupFailed = true;
        }
      }
      if (cleanupFailed) {
        throw const BackupFailure(
          'Restore failed and some new records could not be removed. Existing projects were not overwritten. Keep the backup and check storage before retrying.',
        );
      }
      throw const BackupFailure(
        'Restore could not be saved. New records were removed; existing projects are unchanged. Check available storage.',
      );
    }
    notifyListeners();
    return project;
  }

  Future<RenovationProject> createProject(String name) => _workspaceWrite(
    () async {
      final allowed = await requireFeature(
        AppFeature.workspace,
        additionalProjects: 1,
      );
      if (allowed.tier == AppTier.free) await _withPhotoAllowance((_) {});
      final project = RenovationProject(
        id: _newId(),
        name: uniqueProjectName(name),
        freeInstallationCode: allowed.tier == AppTier.free
            ? (records.get(_allowanceKey) as Map)['installationCode'] as String
            : null,
        created: DateTime.now(),
      );
      await records.put('project:${project.id}', project.toMap());
      notifyListeners();
      return project;
    },
  );

  Future<RenovationRoom> createRoom({
    required String projectId,
    required String name,
    required Uint8List originalImage,
    List<Uint8List> additionalImages = const [],
    String colourPaletteId = '',
    String roomTypeId = '',
    List<String> designStyleIds = const [],
    bool guidedSetup = false,
    bool automaticLiveName = false,
  }) => _workspaceWrite(() async {
    _validatePalette(colourPaletteId);
    final allowed = await requireFeature(
      AppFeature.workspace,
      additionalRooms: 1,
    );
    if (_purgingProjects.contains(projectId) ||
        projectById(projectId) == null) {
      throw StateError('The project is unavailable.');
    }
    if (roomTypeId.isNotEmpty && !roomTypes.containsKey(roomTypeId)) {
      throw ArgumentError('Choose an available room type.');
    }
    final styles = canonicalStyleIds(designStyleIds);
    if (styles.any((id) => !designStyles.containsKey(id))) {
      throw ArgumentError('Choose an available design style.');
    }
    _validateRoomPhotos([originalImage, ...additionalImages], existingCount: 0);
    await _claimFreePhotos([originalImage, ...additionalImages], allowed);
    final photoId = 'photo_${_newId()}';
    final added = <String>[];
    try {
      added.add(photoId);
      await photos.put(photoId, originalImage);
      final extraIds = <String>[];
      for (final bytes in additionalImages) {
        final id = 'photo_${_newId()}';
        added.add(id);
        extraIds.add(id);
        await photos.put(id, bytes);
      }
      final room = RenovationRoom(
        id: _newId(),
        projectId: projectId,
        name: name.trim(),
        originalId: photoId,
        additionalPhotoIds: extraIds,
        colourPaletteId: colourPaletteId,
        roomTypeId: roomTypeId,
        automaticLiveName: automaticLiveName,
        designStyleIds: styles,
        preciseEdit: false,
        setupComplete: !guidedSetup,
        instructions: '',
        protectedFeatures: '',
        created: DateTime.now(),
      );
      await records.put('room:${room.id}', room.toMap());
      notifyListeners();
      return room;
    } catch (_) {
      for (final id in added) {
        try {
          await photos.delete(id);
        } catch (_) {}
      }
      rethrow;
    }
  });

  static const maxRoomPhotos = 6;
  Future<void> saveRoomDraft(
    String roomId, {
    required String instructions,
    String? correctionInstructions,
    required String protectedFeatures,
    required List<String> designStyleIds,
    required String otherStyle,
    AustralianDesignSettings? australianSetting,
    required bool preciseEdit,
    required bool keepLayout,
    bool? fullRenovation,
    int? conceptCount,
    int? precisionConceptCount,
    bool? compareStyles,
    RoomAnalysis? analysis,
    String? aiPrompt,
    bool? useAiPrompt,
    List<String>? renovationScopeIds,
    String? flooringNotes,
    String? removeItems,
    String? roomTypeId,
    Map<String, String>? roomItemChoices,
  }) async {
    final room = roomById(roomId);
    if (room == null) throw StateError('Room is unavailable.');
    await updateRoom(
      room.copyWith(
        instructions: instructions,
        correctionInstructions: correctionInstructions,
        protectedFeatures: protectedFeatures,
        designStyleIds: designStyleIds,
        otherStyle: otherStyle,
        australianSetting: australianSetting,
        preciseEdit: preciseEdit,
        keepLayout: keepLayout,
        fullRenovation: fullRenovation,
        conceptCount: conceptCount,
        precisionConceptCount: precisionConceptCount,
        compareStyles: compareStyles,
        analysis: analysis,
        aiPrompt: aiPrompt,
        useAiPrompt: useAiPrompt,
        renovationScopeIds: renovationScopeIds,
        flooringNotes: flooringNotes,
        removeItems: removeItems,
        roomTypeId: roomTypeId,
        roomItemChoices: roomItemChoices,
      ),
    );
  }

  void _validatePalette(String id) {
    if (id.isNotEmpty && paletteById(id) == null) {
      throw ArgumentError('Choose an available colour palette.');
    }
  }

  Future<void> setRoomPalette(String roomId, String paletteId) async {
    _validatePalette(paletteId);
    final room = roomById(roomId);
    if (room == null) throw StateError('Room is unavailable.');
    await updateRoom(room.copyWith(colourPaletteId: paletteId));
  }

  void _validateRoomPhotos(
    List<Uint8List> images, {
    required int existingCount,
  }) {
    if (images.isEmpty ||
        images.length + existingCount > maxRoomPhotos ||
        images.any(
          (image) => image.isEmpty || image.length > 18 * 1024 * 1024,
        )) {
      throw ArgumentError(
        'Choose up to 6 room photos, each smaller than 18 MB.',
      );
    }
  }

  Future<List<String>> addRoomPhotos(String roomId, List<Uint8List> images) =>
      _workspaceWrite(() async {
        final allowed = await requireFeature(AppFeature.workspace);
        final room = roomById(roomId);
        if (room == null) throw StateError('Room is unavailable.');
        _validateRoomPhotos(images, existingCount: room.photoIds.length);
        await _claimFreePhotos(images, allowed);
        final ids = <String>[];
        try {
          for (final bytes in images) {
            final id = 'photo_${_newId()}';
            ids.add(id);
            await photos.put(id, bytes);
          }
          final latest = roomById(roomId)!;
          if (latest.photoIds.length + ids.length > maxRoomPhotos) {
            throw StateError('Room photo limit reached.');
          }
          await updateRoom(
            latest.copyWith(
              additionalPhotoIds: [...latest.additionalPhotoIds, ...ids],
            ),
          );
          return ids;
        } catch (_) {
          for (final id in ids) {
            try {
              await photos.delete(id);
            } catch (_) {}
          }
          rethrow;
        }
      });

  Future<void> setPrimaryPhoto(String roomId, String photoId) async {
    final room = roomById(roomId);
    if (room == null || !room.photoIds.contains(photoId)) {
      throw ArgumentError('Choose a photo from this room.');
    }
    await updateRoom(room.copyWith(primaryPhotoId: photoId));
  }

  Future<void> updateRoom(RenovationRoom room) async {
    if (_purgingProjects.contains(room.projectId) ||
        projectById(room.projectId) == null) {
      throw StateError('The project is unavailable.');
    }
    final saved = records.get('room:${room.id}');
    if (saved is Map && saved['deleted'] == true && !room.deleted) {
      throw StateError('This room was deleted. Restore it from Deleted rooms.');
    }
    await records.put('room:${room.id}', room.toMap());
    notifyListeners();
  }

  bool _roomHasImage(RenovationRoom room, String imageId) =>
      room.photoIds.contains(imageId) ||
      _storedDesigns.any(
        (design) => design.roomId == room.id && design.imageId == imageId,
      );

  Future<void> savePaintDraft(
    String roomId,
    String sourceImageId,
    LocalPaintRecipe recipe,
  ) async {
    final room = roomById(roomId);
    if (room == null ||
        !_roomHasImage(room, sourceImageId) ||
        imageFor(sourceImageId) == null) {
      throw const FormatException(
        'The paint source is not available in this room.',
      );
    }
    final drafts = {...room.paintDrafts, sourceImageId: recipe};
    if (drafts.length > 100) {
      throw const FormatException(
        'This room has reached its paint-draft limit. Existing drafts are retained.',
      );
    }
    await updateRoom(room.copyWith(paintDrafts: Map.unmodifiable(drafts)));
  }

  Future<DesignVersion> createDesign({
    DesignRecipe? recipe,
    LocalPaintRecipe? paintRecipe,
    required String roomId,
    required Uint8List image,
    required String title,
    required String prompt,
    String? parentId,
    String? sourceImageId,
    String? aiProvider,
    String? aiModel,
    String? providerRequestId,
    List<String> supportingImageIds = const [],
  }) async {
    final owningRoom = roomById(roomId);
    if (owningRoom == null ||
        _purgingProjects.contains(owningRoom.projectId) ||
        projectById(owningRoom.projectId) == null) {
      throw StateError('The project is unavailable.');
    }
    if (aiProvider == null) {
      checkRoomEditing(roomId);
      if (imageFor(sourceImageId ?? owningRoom.originalId) == null) {
        throw StateError('The source photo is unavailable.');
      }
      await requireRoomImageFeature(
        AppFeature.localTools,
        roomId,
        sourceImageId ?? owningRoom.originalId,
      );
    }
    if (paintRecipe != null) {
      final room = roomById(roomId);
      if (room == null ||
          sourceImageId == null ||
          !_roomHasImage(room, sourceImageId) ||
          imageFor(sourceImageId) == null ||
          aiProvider != null ||
          aiModel != null ||
          providerRequestId != null ||
          recipe != null) {
        throw const FormatException(
          'Local paint needs its room source and cannot be labelled as an AI request.',
        );
      }
    }
    final photoId = 'photo_${_newId()}';
    await photos.put(photoId, image);
    final design = DesignVersion(
      recipe: recipe,
      paintRecipe: paintRecipe,
      id: _newId(),
      roomId: roomId,
      imageId: photoId,
      title: title.trim().isEmpty ? 'New design' : title.trim(),
      prompt: prompt,
      parentId: parentId,
      sourceImageId: sourceImageId,
      aiProvider: aiProvider,
      aiModel: aiModel,
      providerRequestId: providerRequestId,
      supportingImageIds: supportingImageIds,
      favourite: false,
      rejected: false,
      created: DateTime.now(),
    );
    try {
      await records.put('design:${design.id}', design.toMap());
    } catch (_) {
      // A failed write may still have published a record in a storage cache.
      // Remove this call's record first; retain its image if cleanup fails.
      var recordRemoved = false;
      try {
        await records.delete('design:${design.id}');
        recordRemoved = records.get('design:${design.id}') == null;
      } catch (_) {
        /* Keep the original write failure. */
      }
      if (recordRemoved) {
        try {
          await photos.delete(photoId);
        } catch (_) {
          /* Keep the original write failure. */
        }
      }
      rethrow;
    }
    // An already received AI image must be retained even if access expires or
    // allowance bookkeeping fails while the provider is generating it.
    try {
      await _rememberFreeDerivative(
        sourceImageId ?? owningRoom.originalId,
        image,
      );
    } catch (_) {
      ai.connectionNotice = 'Design saved. Its Free photo history could not be updated; check device storage.';
    }
    notifyListeners();
    return design;
  }

  Future<void> rateDesign(DesignVersion design, {required bool keep}) async {
    final value = records.get('design:${design.id}');
    if (value is! Map || value['deleted'] == true) {
      throw const DesignChangeFailure(
        'Restore this deleted design before reviewing it.',
      );
    }
    await records.put(
      'design:${design.id}',
      DesignVersion.fromMap(value)
          .copyWith(favourite: keep, rejected: !keep)
          .toMap(),
    );
    notifyListeners();
  }

  Future<void> trashDesign(String id) async {
    if (ai.activity.active) {
      throw const DesignChangeFailure(
        'Wait for the current AI request to finish before deleting designs.',
      );
    }
    final value = records.get('design:$id');
    if (value is! Map) {
      throw const DesignChangeFailure('This design is no longer available.');
    }
    final design = DesignVersion.fromMap(value);
    final room = roomById(design.roomId);
    if (room == null || room.photoIds.contains(design.imageId)) {
      throw const DesignChangeFailure(
        'Original room photos cannot be deleted here.',
      );
    }
    if (room.approvedDesignId == id) {
      throw const DesignChangeFailure(
        'This is the approved baseline. Approve the original or another design before deleting it.',
      );
    }
    if (design.deleted) return;
    // Keep image bytes and ancestry: refinements/analysis may still reference them.
    await records.put('design:$id', design.copyWith(deleted: true).toMap());
    notifyListeners();
  }

  Future<void> restoreDesign(String id) async {
    final value = records.get('design:$id');
    if (value is! Map) {
      throw const DesignChangeFailure('This deleted design is unavailable.');
    }
    final design = DesignVersion.fromMap(value);
    if (!design.deleted) return;
    await records.put('design:$id', design.copyWith(deleted: false).toMap());
    notifyListeners();
  }

  /// Removing a favourite returns it to pending review rather than rejecting it.
  Future<void> setFavourite(
    DesignVersion design, {
    required bool favourite,
  }) async {
    final current = records.get('design:${design.id}');
    if (current is! Map) throw StateError('Design no longer exists.');
    final saved = DesignVersion.fromMap(current);
    await records.put(
      'design:${design.id}',
      saved.copyWith(favourite: favourite, rejected: false).toMap(),
    );
    notifyListeners();
  }

  /// Undo a pass without approving the image or making it a favourite.
  Future<void> returnToReview(String designId) async {
    final current = records.get('design:$designId');
    if (current is! Map) throw StateError('Design is unavailable.');
    await records.put('design:$designId', {
      ...current,
      'favourite': false,
      'rejected': false,
    });
    notifyListeners();
  }

  /// Approval is independent of favourites and never changes image bytes.
  Future<void> approveBaseline(String roomId, {String? designId}) async {
    final room = roomById(roomId);
    if (room == null) throw StateError('Room no longer exists.');
    if (designId != null) {
      final value = records.get('design:$designId');
      if (value is! Map) throw StateError('Design no longer exists.');
      final design = DesignVersion.fromMap(value);
      if (design.deleted ||
          design.roomId != roomId ||
          imageFor(design.imageId) == null) {
        throw StateError('Choose an available design from this room.');
      }
    }
    await updateRoom(
      room.copyWith(
        approvedDesignId: designId,
        useOriginalBaseline: designId == null,
      ),
    );
  }
}

class DesignChangeFailure implements Exception {
  final String message;
  const DesignChangeFailure(this.message);
  @override
  String toString() => message;
}
