/// Stable product-independent IDs. A store SKU buys an entitlement; it is never
/// itself proof that a feature is available.
enum AppFeature {
  savedWork('saved_work', 'View, compare, save and share existing work', true),
  workspace('workspace', 'Room photos, styles and design briefs', true),
  aiAnalysis('ai_analysis', 'Analyse photos with your own AI key', true),
  aiDesign('ai_design', 'Create and refine designs with your own AI key', true),
  localTools('local_tools', 'Crop, markup, paint and tiles', true),
  camera('camera', 'Camera capture and still-design overlay', true),
  multipleWorkspaces(
    'multiple_workspaces',
    'Additional projects and rooms',
    false,
  ),
  multipleIdeas('multiple_ideas', 'Try models and multiple design ideas', true),
  referenceResearch(
    'reference_research',
    'Research design references with AI',
    false,
  );

  final String id, label;
  final bool includedInFree;
  const AppFeature(this.id, this.label, this.includedInFree);
}

enum AppTier { free, trial, standard, privateTest, unavailable }

/// Permanent Free limits are product policy, not an AI credit allowance. They
/// limit active workspaces; opening/exporting owned files never consumes a slot.
class FreeAccessPolicy {
  final int projects, rooms, originalPhotos;
  const FreeAccessPolicy({
    this.projects = 1,
    this.rooms = 1,
    this.originalPhotos = 1,
  });
  static const current = FreeAccessPolicy(
    projects: int.fromEnvironment('RENOVISION_FREE_PROJECTS', defaultValue: 1),
    rooms: int.fromEnvironment('RENOVISION_FREE_ROOMS', defaultValue: 1),
    originalPhotos: int.fromEnvironment(
      'RENOVISION_FREE_ORIGINAL_PHOTOS',
      defaultValue: 1,
    ),
  );
  int get projectLimit => projects.clamp(1, 100);
  int get roomLimit => rooms.clamp(1, 100);
  int get originalPhotoLimit => originalPhotos.clamp(1, 100);
}

bool validEntitlementId(Object? value) =>
    value is String && RegExp(r'^[a-z][a-z0-9_.-]{0,63}$').hasMatch(value);

Set<String> parseFeatureIds(Object? value) {
  if (value is! List ||
      value.length > 64 ||
      value.any((id) => !validEntitlementId(id)) ||
      value.toSet().length != value.length) {
    throw const FormatException('Invalid entitlement feature list');
  }
  return Set.unmodifiable(value.cast<String>());
}

class FeatureAddOn {
  final String id;
  final Set<String> features;
  final DateTime expires;
  const FeatureAddOn({
    required this.id,
    required this.features,
    required this.expires,
  });
}

/// Immutable permission snapshot. Signed extras may enable a future add-on,
/// while existing Standard features remain included in Standard by default.
class AppPermissions {
  final AppTier tier;
  final Set<String> features;
  final List<String> addOns;
  final int? projectLimit, roomLimit, originalPhotoLimit;
  const AppPermissions({
    required this.tier,
    required this.features,
    this.addOns = const [],
    this.projectLimit,
    this.roomLimit,
    this.originalPhotoLimit,
  });
  bool allows(AppFeature feature) => allowsId(feature.id);
  bool allowsId(String id) =>
      tier == AppTier.privateTest || features.contains(id);
  String get label => switch (tier) {
    AppTier.free => 'Free',
    AppTier.trial => 'Standard trial',
    AppTier.standard => 'Standard',
    AppTier.privateTest => 'Private test build',
    AppTier.unavailable => 'Access setup required',
  };
  String get workspaceSummary {
    final projects = projectLimit == null
        ? 'No plan limit on projects'
        : '$projectLimit active project${projectLimit == 1 ? '' : 's'}';
    final rooms = roomLimit == null
        ? 'no plan limit on rooms'
        : '$roomLimit active room${roomLimit == 1 ? '' : 's'}';
    return '$projects · $rooms';
  }
}

const freeFeatureIds = <String>{
  'saved_work',
  'workspace',
  'ai_analysis',
  'ai_design',
  'local_tools',
  'camera',
  'multiple_ideas',
};
