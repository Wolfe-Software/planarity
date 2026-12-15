import 'package:flutter/material.dart';

import 'constellation_artwork.dart';

class ConstellationStarPainter extends CustomPainter {
  const ConstellationStarPainter(this.color);

  final Color color;

  static Color moveColor(Color color, {required bool spent}) =>
      spent ? color.withValues(alpha: .34) : color;

  static void draw(Canvas canvas, Offset center, double radius, Color color) {
    final path = Path()
      ..addPolygon([
        for (final (x, y) in constellationStarPoints)
          center + Offset(x * radius, y * radius),
      ], true);
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  void paint(Canvas canvas, Size size) =>
      draw(canvas, size.center(Offset.zero), size.shortestSide / 2, color);

  @override
  bool shouldRepaint(ConstellationStarPainter oldDelegate) =>
      color != oldDelegate.color;
}
