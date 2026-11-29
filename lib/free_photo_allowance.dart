import 'dart:math';

import 'package:crypto/crypto.dart';

import 'app_access.dart';

/// Local installation policy only. Not a physical-room detector, account ledger
/// or reinstall-proof licence. Excluded from portable project files.
class FreePhotoAllowance {
  final String installationCode;
  final Set<String> originals, foreignPhotos;
  final Map<String, String> derivatives;
  FreePhotoAllowance({
    String? installationCode,
    Set<String> originals = const {},
    Map<String, String> derivatives = const {},
    Set<String> foreignPhotos = const {},
  }) : installationCode =
           installationCode ??
           List.generate(
             16,
             (_) =>
                 Random.secure().nextInt(256).toRadixString(16).padLeft(2, '0'),
           ).join(),
       originals = {...originals},
       derivatives = {...derivatives},
       foreignPhotos = {...foreignPhotos};

  factory FreePhotoAllowance.restore(Object? value) {
    if (value == null) return FreePhotoAllowance();
    if (value is! Map ||
        value['v'] != 1 ||
        value['installationCode'] is! String ||
        !RegExp(r'^[0-9a-f]{32}$')
            .hasMatch(value['installationCode'] as String)) {
      throw const AccessFailure(
        'The local Free photo allowance could not be read. Your projects have been kept.',
      );
    }
    Set<String> hashes(Object? items) {
      if (items is! List ||
          items.any(
            (item) =>
                item is! String || !RegExp(r'^[0-9a-f]{64}$').hasMatch(item),
          )) {
        throw const AccessFailure(
          'The local Free photo allowance could not be read. Your projects have been kept.',
        );
      }
      return items.cast<String>().toSet();
    }

    final derived = value['derivatives'];
    if (derived is! Map ||
        derived.entries.any(
          (entry) =>
              entry.key is! String ||
              entry.value is! String ||
              !RegExp(r'^[0-9a-f]{64}$').hasMatch(entry.key as String) ||
              !RegExp(r'^[0-9a-f]{64}$').hasMatch(entry.value as String),
        )) {
      throw const AccessFailure(
        'The local Free photo history could not be read. Your projects have been kept.',
      );
    }
    return FreePhotoAllowance(
      installationCode: value['installationCode'] as String,
      originals: hashes(value['originals']),
      derivatives: derived.cast<String, String>(),
      foreignPhotos: hashes(value['foreignPhotos']),
    );
  }

  static String fingerprint(List<int> image) =>
      sha256.convert(image).toString();
  bool contains(String hash) =>
      originals.contains(hash) || derivatives.containsKey(hash);

  void claim(Iterable<List<int>> images, int limit) {
    final next = {...originals};
    for (final image in images) {
      final hash = fingerprint(image);
      if (foreignPhotos.contains(hash) && !contains(hash)) {
        throw const AccessFailure(
          'This Free project was saved by another installation. You can view it and export images. Standard is needed to resume editing or AI work here.',
        );
      }
      if (!contains(hash)) next.add(hash);
    }
    if (next.length > limit) {
      throw AccessFailure(
        'Free includes $limit chosen original photo${limit == 1 ? '' : 's'} on this installation. '
        'Try different AI models, new ideas and refinements from your chosen photo. '
        'Additional original photos need Standard. Deleting, archiving or renaming a room does not reset this allowance.',
      );
    }
    originals.addAll(next);
  }

  Map<String, Object> toMap() => {
    'v': 1,
    'installationCode': installationCode,
    'originals': originals.toList(),
    'derivatives': derivatives,
    'foreignPhotos': foreignPhotos.toList(),
  };
}
