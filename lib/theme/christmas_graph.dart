import 'dart:ui' as ui;

import 'package:flutter/painting.dart';

import 'tinsel_pattern.dart';

const _ornaments = [
  [Color(0xFFFFE8AF), Color(0xFFD59535), Color(0xFF623514)],
  [Color(0xFFFFB2B8), Color(0xFFCA3048), Color(0xFF641729)],
  [Color(0xFFF0FAFF), Color(0xFF9EADB9), Color(0xFF3B4B5D)],
  [Color(0xFFFFD7B2), Color(0xFFD88054), Color(0xFF67311C)],
];

void drawOrnament(Canvas canvas, Offset center, double radius, int index) {
  final colors = _ornaments[index % _ornaments.length];
  final sphereRadius = radius * .81;
  final glassCenter = center.translate(0, radius * .08);
  final bounds = Rect.fromCircle(center: glassCenter, radius: sphereRadius);
  final paint = Paint();
  // Separate the metal hardware from the glass, within the existing hit area.
  if (radius >= 7) {
    canvas.drawCircle(
      center.translate(0, -radius * .88),
      radius * .09,
      paint
        ..color = const Color(0xFFFFE8AF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * .06,
    );
  }
  final cap = Rect.fromCenter(
    center: center.translate(0, -radius * .71),
    width: radius * .72,
    height: radius * .36,
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(cap, Radius.circular(radius * .07)),
    paint
      ..style = PaintingStyle.fill
      ..shader = const LinearGradient(
        colors: [Color(0xFFB87D3B), Color(0xFFFFEDB5), Color(0xFFC08C4D)],
        stops: [0, .38, 1],
      ).createShader(cap),
  );
  canvas.drawLine(
    cap.topLeft.translate(radius * .08, radius * .04),
    cap.topRight.translate(-radius * .08, radius * .04),
    paint
      ..shader = null
      ..color = const Color(0xFFFFF4C9)
      ..strokeWidth = radius * .085
      ..strokeCap = StrokeCap.round,
  );
  paint.shader = RadialGradient(
    center: const Alignment(-.44, -.48),
    radius: .82,
    colors: [const Color(0xFFFFFCF3), colors[0], colors[1], colors[2]],
    stops: const [0, .20, .54, .94],
  ).createShader(bounds);
  canvas.drawCircle(glassCenter, sphereRadius, paint);
  paint
    ..shader = null
    ..style = PaintingStyle.stroke
    ..strokeWidth = .65
    ..color = colors[0].withValues(alpha: .72);
  canvas.drawCircle(glassCenter, sphereRadius - .33, paint);
}

void drawTinsel(
  Canvas canvas,
  Offset from,
  Offset to,
  int a,
  int b, {
  bool crossing = false,
  double width = 1.6,
}) {
  // Orient by endpoint ID, not position, for stable foil placement.
  if (a > b) (a, b, from, to) = (b, a, to, from);
  final finish = crossing ? TinselFinish.red : TinselFinish.silver;
  final delta = to - from;
  final length = delta.distance;
  if (length == 0) return;
  final along = delta / length;
  final across = Offset(-along.dy, along.dx);
  final tufts = [<Offset>[], <Offset>[], <Offset>[]];
  for (final fiber in tinselFibers(length, width, a, b)) {
    tufts[fiber.tone].add(from + along * fiber.start);
    tufts[fiber.tone].add(
      from + along * fiber.end + across * (fiber.offset * finish.fullness),
    );
  }
  final paint = Paint()..strokeCap = StrokeCap.round;
  canvas.drawLine(
    from,
    to,
    paint
      ..color = Color(finish.core)
      ..strokeWidth = width * finish.fullness,
  );
  final tones = [finish.shade, finish.foil, finish.flash];
  for (var i = 0; i < tones.length; i++) {
    if (tufts[i].isEmpty) continue;
    canvas.drawPoints(
      ui.PointMode.lines,
      tufts[i],
      paint
        ..color = Color(tones[i])
        ..strokeWidth = width * (.43 - i * .09),
    );
  }
}
