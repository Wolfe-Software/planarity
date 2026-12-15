import 'dart:math' show sqrt, Random;

import 'package:image/image.dart' as img;
import 'package:planarity/theme/knot_artwork.dart';

import 'planarity_icon_geometry.dart';

img.ColorRgb8 _rgb(int color) =>
    img.ColorRgb8(color >> 16, color >> 8 & 255, color & 255);

String get knotIconBackgroundHex => '#${knotSailclothRgb.toRadixString(16)}';

img.Image knotSailcloth(int size, {required int threadWidth}) {
  final cloth = img.Image(width: size, height: size);
  final base = _rgb(knotSailclothRgb);
  final random = Random(912);
  for (final pixel in cloth) {
    final warp = (pixel.x ~/ threadWidth + pixel.y ~/ threadWidth).isEven;
    final ridge = (warp ? pixel.x : pixel.y) % threadWidth;
    final fiber = ridge < threadWidth / 2 ? 3 : -3;
    final tone = fiber + random.nextInt(5) - 2;
    pixel.setRgb(base.r + tone, base.g + tone, base.b + tone);
  }
  return cloth;
}

({img.Image foreground, img.Image monochrome}) knotIconGraph(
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
  final white = _rgb(0xFFFFFF);
  final shadow = _rgb(knotShadowRgb);

  void line(
    img.Image image,
    img.Point a,
    img.Point b,
    double width,
    img.Color color,
  ) {
    img.drawLine(
      image,
      x1: a.x.round(),
      y1: a.y.round(),
      x2: b.x.round(),
      y2: b.y.round(),
      thickness: width,
      color: color,
    );
  }

  final ropeWidth = unit * .026;
  for (final (a, b, crosses) in planarityIconEdges) {
    final start = points[a];
    final end = points[b];
    final dx = end.x - start.x;
    final dy = end.y - start.y;
    final length = sqrt(dx * dx + dy * dy);
    final along = img.Point(dx / length, dy / length);
    final half = img.Point(-dy / length, dx / length) * (ropeWidth * .34);
    line(
      foreground,
      start,
      end,
      ropeWidth * 1.36,
      _rgb(crosses ? 0x4E2924 : 0x6F5438),
    );
    line(
      foreground,
      start,
      end,
      ropeWidth,
      _rgb(crosses ? knotCopperRgb : knotHempRgb),
    );
    line(monochrome, start, end, ropeWidth, white);
    for (
      var distance = ropeWidth;
      distance + ropeWidth < length;
      distance += ropeWidth * 1.12
    ) {
      final point = start + along * distance;
      line(
        foreground,
        point + half * -1,
        point + half + along * (ropeWidth * .5),
        ropeWidth * .18,
        _rgb(crosses ? 0x9D4C34 : 0x9E794F),
      );
    }
  }

  final radius = (unit * .079).round();
  final diameter = radius * 2 + 1;
  final node = img.Image(width: diameter, height: diameter, numChannels: 4);
  img.fill(node, color: _rgb(knotWrapBaseRgb));
  for (final (rgb, wrap) in knotWraps) {
    final strand = [
      for (final (x, y) in wrap)
        img.Point(radius + x * radius, radius + y * radius),
    ];
    for (final (width, color) in [
      (knotWrapSeamWidth, _rgb(knotWrapSeamRgb)),
      (knotWrapWidth, _rgb(rgb)),
    ]) {
      for (var step = 1; step < strand.length; step++) {
        line(node, strand[step - 1], strand[step], radius * width, color);
      }
    }
  }
  final faceRadius = radius * .94;
  for (final pixel in node) {
    final x = pixel.x - radius;
    final y = pixel.y - radius;
    final distanceSquared = x * x + y * y;
    if (distanceSquared > radius * radius) {
      pixel.setRgba(0, 0, 0, 0);
    } else if (distanceSquared > faceRadius * faceRadius) {
      pixel.setRgb(shadow.r, shadow.g, shadow.b);
    }
  }

  for (final center in points) {
    img.compositeImage(
      foreground,
      node,
      dstX: center.xi - radius,
      dstY: center.yi - radius,
    );
    img.fillCircle(
      monochrome,
      x: center.xi,
      y: center.yi,
      radius: radius,
      color: white,
    );
  }
  return (foreground: foreground, monochrome: monochrome);
}
