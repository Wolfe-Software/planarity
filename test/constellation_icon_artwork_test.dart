import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/theme/constellation_artwork.dart';

import '../tool/constellation_icon_artwork.dart';

void main() {
  test('constellation icon traces the original nodes and all seven edges', () {
    final svg = File('assets/icon-source.svg').readAsStringSync();
    final icon = constellationIconGraph(1024, scale: 1).foreground;
    final nodes = RegExp(
      r'<circle cx="(\d+)" cy="(\d+)" r="52"',
    ).allMatches(svg);
    final edges = RegExp(
      r'<line x1="(\d+)" y1="(\d+)" x2="(\d+)" y2="(\d+)"',
    ).allMatches(svg).toList();
    expect(nodes, hasLength(5));
    expect(edges, hasLength(7));
    for (final node in nodes) {
      final pixel = icon.getPixel(int.parse(node[1]!), int.parse(node[2]!));
      expect(pixel.a, 255);
      expect(
        (pixel.r.toInt() << 16) | (pixel.g.toInt() << 8) | pixel.b.toInt(),
        constellationStarRgb,
      );
    }
    for (final (index, edge) in edges.indexed) {
      final x = (int.parse(edge[1]!) * .7 + int.parse(edge[3]!) * .3).round();
      final y = (int.parse(edge[2]!) * .7 + int.parse(edge[4]!) * .3).round();
      expect(icon.getPixel(x, y).a, index < 5 ? 255 : closeTo(255 * .45, 1));
    }
  });
}
