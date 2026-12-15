import 'dart:math' show sqrt;

import 'package:image/image.dart' as img;
import 'package:planarity/theme/constellation_artwork.dart';

import 'planarity_icon_geometry.dart';

img.ColorRgba8 _rgba(int value, [int alpha = 255]) =>
    img.ColorRgba8(value >> 16, (value >> 8) & 255, value & 255, alpha);

String get constellationIconBackgroundHex =>
    '#${constellationSkyRgb.toRadixString(16).padLeft(6, '0')}';

img.Image constellationIconBackground(int size) => img.fill(
  img.Image(width: size, height: size),
  color: _rgba(constellationSkyRgb),
);

({img.Image foreground, img.Image monochrome}) constellationIconGraph(
  int size, {
  required double scale,
}) {
  final foreground = img.Image(width: size, height: size, numChannels: 4);
  final monochrome = img.Image(width: size, height: size, numChannels: 4);
  final unit = size * scale;
  final points = [
    for (final (x, y) in planarityIconPoints)
      img.Point(
        size / 2 + (x / 1024 - .5) * unit,
        size / 2 + (y / 1024 - .5) * unit,
      ),
  ];

  for (final (a, b, crosses) in planarityIconEdges) {
    final start = points[a];
    final end = points[b];
    final dx = end.x - start.x;
    final dy = end.y - start.y;
    final normal = img.Point(-dy, dx) * (unit * .008 / sqrt(dx * dx + dy * dy));
    final outline = [
      start + normal,
      end + normal,
      end + normal * -1,
      start + normal * -1,
    ];
    final alpha = crosses ? (255 * constellationCrossingOpacity).round() : 255;
    img.fillPolygon(
      foreground,
      vertices: outline,
      color: _rgba(constellationEdgeRgb, alpha),
      blend: img.BlendMode.direct,
    );
    img.fillPolygon(
      monochrome,
      vertices: outline,
      color: _rgba(0xFFFFFF, alpha),
      blend: img.BlendMode.direct,
    );
  }

  for (final center in points) {
    final radius = unit * .085;
    final polygon = [
      for (final (x, y) in constellationStarPoints)
        img.Point(center.x + x * radius, center.y + y * radius),
    ];
    img.fillPolygon(
      foreground,
      vertices: polygon,
      color: _rgba(constellationStarRgb),
    );
    img.fillPolygon(monochrome, vertices: polygon, color: _rgba(0xFFFFFF));
  }
  return (foreground: foreground, monochrome: monochrome);
}
