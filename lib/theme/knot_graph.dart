import 'package:flutter/material.dart';

import 'knot_artwork.dart';

void drawKnotRope(
  Canvas canvas,
  Offset start,
  Offset end, {
  required bool crossing,
  required double width,
}) {
  final delta = end - start;
  final length = delta.distance;
  if (length == 0) return;
  final along = delta / length;
  final across = Offset(-along.dy, along.dx);
  final paint = Paint()..strokeCap = StrokeCap.round;
  canvas.drawLine(
    start,
    end,
    paint
      ..strokeWidth = width + width * .36
      ..color = crossing ? const Color(0xFF4E2924) : const Color(0xFF6F5438),
  );
  canvas.drawLine(
    start,
    end,
    paint
      ..strokeWidth = width
      ..color = crossing
          ? const Color(0xFF000000 | knotCopperRgb)
          : const Color(0xFF000000 | knotHempRgb),
  );

  paint
    ..strokeWidth = width * .18
    ..color = crossing ? const Color(0xFF9D4C34) : const Color(0xFF9E794F);
  final half = across * (width * .34);
  for (
    var distance = width;
    distance + width < length;
    distance += width * 1.12
  ) {
    final point = start + along * distance;
    canvas.drawLine(point - half, point + half + along * (width * .5), paint);
  }
}

void drawRoundKnot(
  Canvas canvas,
  Offset center,
  double radius, {
  bool spent = false,
}) {
  const shadow = Color(0xFF000000 | knotShadowRgb);
  const cloth = Color(0xFF000000 | knotSailclothRgb);
  Color ink(int rgb) {
    final color = Color(0xFF000000 | rgb);
    return spent ? Color.lerp(cloth, color, .33)! : color;
  }

  canvas.drawCircle(center, radius, Paint()..color = shadow);
  final face = Rect.fromCircle(center: center, radius: radius * .94);
  canvas.save();
  canvas.clipPath(Path()..addOval(face));
  canvas.drawRect(face, Paint()..color = ink(knotWrapBaseRgb));

  final paint = Paint()
    ..style = PaintingStyle.stroke
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
  for (final (rgb, wrap) in knotWraps) {
    final path = Path()
      ..addPolygon([
        for (final (x, y) in wrap) center + Offset(x * radius, y * radius),
      ], false);
    canvas.drawPath(
      path,
      paint
        ..strokeWidth = radius * knotWrapSeamWidth
        ..color = ink(knotWrapSeamRgb),
    );
    canvas.drawPath(
      path,
      paint
        ..strokeWidth = radius * knotWrapWidth
        ..color = ink(rgb),
    );
  }
  canvas.restore();
}

class KnotMovePainter extends CustomPainter {
  const KnotMovePainter({required this.spent});
  final bool spent;

  @override
  void paint(Canvas canvas, Size size) {
    drawRoundKnot(
      canvas,
      size.center(Offset.zero),
      size.shortestSide / 2,
      spent: spent,
    );
  }

  @override
  bool shouldRepaint(KnotMovePainter oldDelegate) => oldDelegate.spent != spent;
}

class KnotDividerPainter extends CustomPainter {
  const KnotDividerPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final inset = size.height / 2;
    if (size.width <= inset * 2) return;
    drawKnotRope(
      canvas,
      Offset(inset, inset),
      Offset(size.width - inset, inset),
      crossing: false,
      width: 3,
    );
  }

  @override
  bool shouldRepaint(KnotDividerPainter oldDelegate) => false;
}
