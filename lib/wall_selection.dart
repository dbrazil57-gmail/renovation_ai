import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

import 'local_paint.dart';

class WallSelectionInput {
  final Uint8List image;
  final PaintPoint seed;
  final double sensitivity;
  WallSelectionInput(this.image, this.seed, {this.sensitivity = 28});
}

class WallSelectionResult {
  final PaintRegion region;
  final int pixels;
  WallSelectionResult(this.region, this.pixels);
}

class WallOutlineInput {
  final int width, height;
  final List<PaintPoint> points;
  final double sensitivity;
  WallOutlineInput(
    this.width,
    this.height,
    Iterable<PaintPoint> points, {
    this.sensitivity = 28,
  }) : points = List.unmodifiable(points);
}

/// A manual contour is exact selection guidance, independent of colour flood.
PaintRegion outlineWallRegion(WallOutlineInput input) {
  if (input.width < 1 ||
      input.height < 1 ||
      input.width * input.height > 24000000 ||
      input.points.length < 3 ||
      input.points.length > 64 ||
      input.points.any(
        (p) =>
            !p.x.isFinite ||
            !p.y.isFinite ||
            p.x < 0 ||
            p.x > 1 ||
            p.y < 0 ||
            p.y > 1,
      )) {
    throw const FormatException(
      'Outline at least three points inside the image.',
    );
  }
  final scale = math.min(1.0, 1000 / math.max(input.width, input.height));
  final width = math.max(1, (input.width * scale).round()),
      height = math.max(1, (input.height * scale).round());
  final mask = img.Image(width: width, height: height, numChannels: 1);
  img.fillPolygon(
    mask,
    vertices: [
      for (final p in input.points)
        img.Point((p.x * (width - 1)).round(), (p.y * (height - 1)).round()),
    ],
    color: img.ColorRgb8(255, 255, 255),
    blend: img.BlendMode.direct,
  );
  final bits = Uint8List((width * height + 7) ~/ 8);
  for (final pixel in mask) {
    if (pixel.r == 0) continue;
    final index = pixel.y * width + pixel.x;
    bits[index >> 3] |= 1 << (index & 7);
  }
  return PaintRegion(
    width: width,
    height: height,
    bits: bits,
    sensitivity: input.sensitivity,
  );
}

class WallSelectionGrowthInput {
  final PaintRegion region;
  final int pixels;
  WallSelectionGrowthInput(this.region, {this.pixels = 1});
}

/// Circular dilation follows the current mask rather than a rectangular box.
/// This expands pixels, not semantic wall boundaries. Two squared-distance
/// passes keep it linear in mask size, including larger irregular selections.
PaintRegion growWallSelection(WallSelectionGrowthInput input) {
  final region = input.region, radius = input.pixels;
  if (radius < 0 || radius > 32) {
    throw ArgumentError('Use a selection growth from 0 to 32 pixels.');
  }
  if (radius == 0) return region;
  final width = region.width, height = region.height;
  final limit = radius * radius, outside = limit + 1;
  final horizontal = Uint16List(width * height);
  for (var y = 0; y < height; y++) {
    var distance = radius + 1;
    for (var x = 0; x < width; x++) {
      distance = region.contains(x, y) ? 0 : math.min(radius + 1, distance + 1);
      horizontal[y * width + x] = math.min(outside, distance * distance);
    }
    distance = radius + 1;
    for (var x = width - 1; x >= 0; x--) {
      distance = region.contains(x, y) ? 0 : math.min(radius + 1, distance + 1);
      final index = y * width + x;
      horizontal[index] = math.min(horizontal[index], distance * distance);
    }
  }
  final bits = Uint8List(region.bits.length);
  final vertices = Int32List(height), breaks = Float64List(height + 1);
  for (var x = 0; x < width; x++) {
    var last = -1;
    for (var y = 0; y < height; y++) {
      final value = horizontal[y * width + x];
      if (value > limit) continue;
      var crossing = double.negativeInfinity;
      while (last >= 0) {
        final previous = vertices[last];
        crossing =
            (value +
                y * y -
                horizontal[previous * width + x] -
                previous * previous) /
            (2 * (y - previous));
        if (crossing > breaks[last]) break;
        last--;
      }
      last++;
      vertices[last] = y;
      breaks[last] = last == 0 ? double.negativeInfinity : crossing;
      breaks[last + 1] = double.infinity;
    }
    if (last < 0) continue;
    var nearest = 0;
    for (var y = 0; y < height; y++) {
      while (nearest < last && breaks[nearest + 1] < y) {
        nearest++;
      }
      final dy = y - vertices[nearest];
      if (horizontal[vertices[nearest] * width + x] + dy * dy <= limit) {
        final index = y * width + x;
        bits[index >> 3] |= 1 << (index & 7);
      }
    }
  }
  return PaintRegion(
    width: width,
    height: height,
    bits: bits,
    sensitivity: region.sensitivity,
  );
}

/// Explicit directional expansion of a reviewed mask. The original is immutable;
/// the editor records this as an undoable draft change, not a source-image edit.
PaintRegion extendWallSelectionEdge(
  PaintRegion region, {
  int left = 1,
  int right = 1,
  int top = 1,
  int bottom = 1,
}) {
  if ([left, right, top, bottom].any((v) => v < 0 || v > 32)) {
    throw ArgumentError('Use an edge extension from 0 to 32 pixels.');
  }
  // Separable moving windows stay linear in mask size, even for wider edges.
  final horizontal = Uint8List(region.bits.length),
      bits = Uint8List(region.bits.length);
  void put(Uint8List bytes, int x, int y) {
    final index = y * region.width + x;
    bytes[index >> 3] |= 1 << (index & 7);
  }

  bool at(Uint8List bytes, int x, int y) {
    final index = y * region.width + x;
    return bytes[index >> 3] & (1 << (index & 7)) != 0;
  }

  for (var y = 0; y < region.height; y++) {
    var count = 0;
    for (var x = 0; x <= left && x < region.width; x++) {
      if (region.contains(x, y)) count++;
    }
    for (var x = 0; x < region.width; x++) {
      if (count > 0) put(horizontal, x, y);
      if (x - right >= 0 && region.contains(x - right, y)) count--;
      if (x + left + 1 < region.width && region.contains(x + left + 1, y)) {
        count++;
      }
    }
  }
  for (var x = 0; x < region.width; x++) {
    var count = 0;
    for (var y = 0; y <= top && y < region.height; y++) {
      if (at(horizontal, x, y)) count++;
    }
    for (var y = 0; y < region.height; y++) {
      if (count > 0) put(bits, x, y);
      if (y - bottom >= 0 && at(horizontal, x, y - bottom)) count--;
      if (y + top + 1 < region.height && at(horizontal, x, y + top + 1)) {
        count++;
      }
    }
  }
  return PaintRegion(
    width: region.width,
    height: region.height,
    bits: bits,
    sensitivity: region.sensitivity,
  );
}

/// Connected colour/edge selection, not semantic wall recognition. The user
/// checks the visible boundary; similar adjacent surfaces can need adjustment.
WallSelectionResult selectWallRegion(WallSelectionInput input) {
  if (!input.seed.x.isFinite ||
      !input.seed.y.isFinite ||
      input.seed.x < 0 ||
      input.seed.x > 1 ||
      input.seed.y < 0 ||
      input.seed.y > 1 ||
      !input.sensitivity.isFinite ||
      input.sensitivity < 8 ||
      input.sensitivity > 64) {
    throw const FormatException('Choose a point inside the image.');
  }
  final decoded = img.decodeImage(input.image);
  if (decoded == null) {
    throw const FormatException('The wall image could not be read.');
  }
  final oriented = img.bakeOrientation(decoded);
  if (oriented.width * oriented.height > 24000000) {
    throw const FormatException('Use an image under 24 megapixels.');
  }
  final image = math.max(oriented.width, oriented.height) <= 1000
      ? oriented
      : img.copyResize(
          oriented,
          width: oriented.width >= oriented.height ? 1000 : null,
          height: oriented.height > oriented.width ? 1000 : null,
        );
  final width = image.width, height = image.height, length = width * height;
  final luminance = Float32List(length),
      redChroma = Float32List(length),
      blueChroma = Float32List(length);
  for (final p in image) {
    final i = p.y * width + p.x;
    luminance[i] = .2126 * p.r + .7152 * p.g + .0722 * p.b;
    redChroma[i] = p.r - luminance[i];
    blueChroma[i] = p.b - luminance[i];
  }
  final sx = (input.seed.x * (width - 1)).round(),
      sy = (input.seed.y * (height - 1)).round();
  final seed = sy * width + sx;
  // Examine both fine and softer edges. Colour similarity alone cannot keep
  // pale doors/cupboards separate from a similarly coloured surrounding wall.
  final softened = img.gaussianBlur(image, radius: 1);
  final edgeLight = Float32List(length),
      edgeRed = Float32List(length),
      edgeBlue = Float32List(length);
  final noiseHistogram = Uint32List(64);
  for (final p in softened) {
    final i = p.y * width + p.x;
    edgeLight[i] = .2126 * p.r + .7152 * p.g + .0722 * p.b;
    edgeRed[i] = p.r - edgeLight[i];
    edgeBlue[i] = p.b - edgeLight[i];
    final residual =
        (luminance[i] - edgeLight[i]).abs() +
        .65 * (redChroma[i] - edgeRed[i]).abs() +
        .65 * (blueChroma[i] - edgeBlue[i]).abs();
    noiseHistogram[math.min(63, (residual * 2).round())]++;
  }
  final edges = Uint8List(length);
  double edge(int a, int b) =>
      (edgeLight[a] - edgeLight[b]).abs() +
      .65 * (edgeRed[a] - edgeRed[b]).abs() +
      .65 * (edgeBlue[a] - edgeBlue[b]).abs();
  var accumulatedNoise = 0, noiseLevel = 0;
  for (; noiseLevel < 63; noiseLevel++) {
    accumulatedNoise += noiseHistogram[noiseLevel];
    if (accumulatedNoise >= length * .75) break;
  }
  final edgeThreshold = math.max(
    math.max(2.0, input.sensitivity * .1),
    math.min(8.0, noiseLevel / 2 * 2.5),
  );
  for (var y = 1; y < height - 1; y++) {
    for (var x = 1; x < width - 1; x++) {
      final i = y * width + x;
      final fineX = edge(i - 1, i + 1), fineY = edge(i - width, i + width);
      var wideX = fineX, wideY = fineY;
      if (x >= 3 && x < width - 3) {
        wideX = edge(i - 3, i + 3);
      }
      if (y >= 3 && y < height - 3) {
        wideY = edge(i - 3 * width, i + 3 * width);
      }
      // Broad illumination gradients are not physical surface borders.
      if (fineX >= wideX * .42 && math.max(fineX, wideX) >= edgeThreshold) {
        edges[i] |= 1;
      }
      if (fineY >= wideY * .42 && math.max(fineY, wideY) >= edgeThreshold) {
        edges[i] |= 2;
      }
    }
  }
  // Keep sustained contours instead of trapping taps in JPEG grain.
  final contours = Uint8List(length);
  for (var y = 1; y < height - 1; y++) {
    for (var x = 1; x < width - 1; x++) {
      final i = y * width + x;
      if (edges[i] == 0) continue;
      var vertical = 0, horizontal = 0;
      for (var delta = -3; delta <= 3; delta++) {
        final yy = y + delta, xx = x + delta;
        if (yy >= 0 &&
            yy < height &&
            ((edges[yy * width + x - 1] |
                        edges[yy * width + x] |
                        edges[yy * width + x + 1]) &
                    1) !=
                0) {
          vertical++;
        }
        if (xx >= 0 &&
            xx < width &&
            ((edges[(y - 1) * width + xx] |
                        edges[y * width + xx] |
                        edges[(y + 1) * width + xx]) &
                    2) !=
                0) {
          horizontal++;
        }
      }
      if (((edges[i] & 1) != 0 && vertical >= 5) ||
          ((edges[i] & 2) != 0 && horizontal >= 5)) {
        contours[i] = 1;
      }
    }
  }
  edges.setAll(0, contours);
  // Bridge short interruptions only between established, collinear edge runs.
  // A handle/highlight or a tiny gap must not open a doorway into the whole wall.
  void closeGaps(int start, int step, int count) {
    var previousEnd = -1, previousRun = 0, position = 0;
    while (position < count) {
      if (edges[start + position * step] == 0) {
        position++;
        continue;
      }
      final begin = position;
      while (position < count && edges[start + position * step] != 0) {
        position++;
      }
      final run = position - begin, gap = begin - previousEnd;
      if (previousRun >= 2 && run >= 2 && gap > 0 && gap <= 6) {
        for (var p = previousEnd; p < begin; p++) {
          edges[start + p * step] = 1;
        }
      }
      previousEnd = position;
      previousRun = run;
    }
  }

  for (var y = 0; y < height; y++) {
    closeGaps(y * width, 1, width);
  }
  for (var x = 0; x < width; x++) {
    closeGaps(x, width, height);
  }
  final barrier = Uint8List(length);
  for (var y = 1; y < height - 1; y++) {
    for (var x = 1; x < width - 1; x++) {
      if (edges[y * width + x] == 0) continue;
      for (var dy = -1; dy <= 1; dy++) {
        for (var dx = -1; dx <= 1; dx++) {
          final ex = x + dx, ey = y + dy;
          if (ex >= 0 && ex < width && ey >= 0 && ey < height) {
            barrier[ey * width + ex] = 1;
          }
        }
      }
    }
  }
  if (barrier[seed] != 0) {
    throw const FormatException(
      'Tap a clear part of the wall, away from edges and objects.',
    );
  }
  final queue = Int32List(length),
      visited = Uint8List(length),
      bits = Uint8List((length + 7) ~/ 8);
  var head = 0, tail = 1, pixels = 0;
  queue[0] = seed;
  visited[seed] = 1;
  final tolerance = input.sensitivity;
  bool similar(int i, int from) =>
      (luminance[i] - luminance[seed]).abs() <= tolerance * 2.8 &&
      (redChroma[i] - redChroma[seed]).abs() <= tolerance &&
      (blueChroma[i] - blueChroma[seed]).abs() <= tolerance &&
      (luminance[i] - luminance[from]).abs() <= tolerance * .85 &&
      (redChroma[i] - redChroma[from]).abs() <= tolerance * .8 &&
      (blueChroma[i] - blueChroma[from]).abs() <= tolerance * .8;
  while (head < tail) {
    final i = queue[head++];
    bits[i >> 3] |= 1 << (i & 7);
    pixels++;
    final x = i % width, y = i ~/ width;
    for (final next in [
      if (x > 0) i - 1,
      if (x < width - 1) i + 1,
      if (y > 0) i - width,
      if (y < height - 1) i + width,
    ]) {
      if (visited[next] != 0 || barrier[next] != 0 || !similar(next, i)) {
        continue;
      }
      visited[next] = 1;
      queue[tail++] = next;
    }
  }
  if (pixels < math.min(12, length)) {
    throw const FormatException(
      'Tap a clearer part of the wall, or increase sensitivity.',
    );
  }
  return WallSelectionResult(
    PaintRegion(
      width: width,
      height: height,
      bits: bits,
      sensitivity: input.sensitivity,
    ),
    pixels,
  );
}
