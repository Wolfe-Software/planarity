import 'dart:math';

import 'package:image/image.dart' as img;
import 'package:planarity/theme/tinsel_pattern.dart';

img.ColorRgb8 _rgb(int hex) =>
    img.ColorRgb8(hex >> 16, (hex >> 8) & 255, hex & 255);

/// Seeded, seamless fir sprays. The icon uses stronger contrast than the board.
img.Image pineNeedles(int size, {required bool icon}) {
  final random = Random(47261);
  final image = img.Image(width: size, height: size);
  img.fill(image, color: _rgb(0x0d251c));
  final palettes = icon
      ? [0x15372a, 0x1c4935, 0x295b42, 0x397951, 0x519062]
      : [0x112d22, 0x17392a, 0x1e4431, 0x26533a, 0x315e42];

  void line(Point<double> a, Point<double> b, int color, num thickness) {
    // Paint wrapped copies if a sprig crosses the tile boundary.
    for (final x in [-size, 0, size]) {
      for (final y in [-size, 0, size]) {
        final x1 = a.x.round() + x, y1 = a.y.round() + y;
        final x2 = b.x.round() + x, y2 = b.y.round() + y;
        if (max(x1, x2) < -4 ||
            min(x1, x2) >= size + 4 ||
            max(y1, y2) < -4 ||
            min(y1, y2) >= size + 4) {
          continue;
        }
        img.drawLine(
          image,
          x1: x1,
          y1: y1,
          x2: x2,
          y2: y2,
          color: _rgb(color),
          thickness: thickness,
          antialias: true,
        );
      }
    }
  }

  for (var layer = 0; layer < 4; layer++) {
    for (var i = 0; i < 13; i++) {
      final root = Point(
        random.nextDouble() * size,
        random.nextDouble() * size,
      );
      final angle = random.nextDouble() * pi * 2;
      final length = size * (.19 + random.nextDouble() * .19);
      final direction = Point(cos(angle), sin(angle));
      line(root, root + direction * length, palettes[layer], size / 320);
      for (var j = 0; j < 25; j++) {
        final t = (j + .5) / 25;
        final base = root + direction * (length * t);
        for (final side in [-1, 1]) {
          final tilt = angle + side * (.38 + random.nextDouble() * .55);
          final reach =
              length *
              (.10 + .33 * (1 - t)) *
              (.68 + random.nextDouble() * .48);
          final tip = base + Point(cos(tilt), sin(tilt)) * reach;
          line(base, tip, palettes[layer + random.nextInt(2)], size / 560);
        }
      }
    }
  }
  return image;
}

({img.Image foreground, img.Image monochrome}) christmasGraphArtwork(
  int size, {
  required double scale,
}) {
  final foreground = img.Image(width: size, height: size, numChannels: 4);
  final monochrome = img.Image(width: size, height: size, numChannels: 4);
  final points =
      [
            const Point(.49, .23),
            const Point(.77, .43),
            const Point(.66, .75),
            const Point(.32, .75),
            const Point(.23, .43),
          ]
          .map(
            (p) =>
                (p - const Point(.5, .5)) * (size * scale) +
                Point(size / 2, size / 2),
          )
          .toList();
  const edges = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 0), (0, 2), (1, 3)];
  // Only the two diagonals cross in this fixed miniature graph.
  const crossingEdges = {(0, 2), (1, 3)};
  final unit = size * scale;

  void line(
    img.Image image,
    Point<double> a,
    Point<double> b,
    int color,
    double width,
  ) {
    img.drawLine(
      image,
      x1: a.x.round(),
      y1: a.y.round(),
      x2: b.x.round(),
      y2: b.y.round(),
      color: _rgb(color),
      thickness: width,
      antialias: true,
    );
  }

  for (final (a, b) in edges) {
    final from = points[a], to = points[b], delta = to - from;
    final length = delta.magnitude;
    final along = delta * (1 / length);
    final across = Point(-along.y, along.x);
    final width = unit * .020;
    final finish = crossingEdges.contains((a, b))
        ? TinselFinish.red
        : TinselFinish.silver;
    final strand = width * finish.fullness;
    line(foreground, from, to, finish.shade, strand);
    line(foreground, from, to, finish.core, strand * .72);
    line(monochrome, from, to, 0xffffff, strand);
    // Dense hairlines blur together at launcher size. Keep a sparser set of
    // bolder foil facets so the continuous red and silver spines stay clear.
    for (final (index, fiber) in tinselFibers(length, width, a, b).indexed) {
      if (index % 5 > 1) continue;
      line(
        foreground,
        from + along * fiber.start,
        from +
            along * fiber.end +
            across * (fiber.offset * finish.fullness * .85),
        fiber.tone == 2 ? finish.flash : finish.foil,
        width * (fiber.tone == 2 ? .37 : .27),
      );
    }
  }

  const colors = [0xe6aa47, 0xca2542, 0xcddef0, 0xc96d42, 0xb53159];
  for (final (index, center) in points.indexed) {
    final radius = unit * (index == 0 ? .083 : .073);
    final color = _rgb(colors[index]);
    // Lambert shading, a tight reflection and a warm rim give the baubles depth.
    for (var y = (center.y - radius).floor(); y <= center.y + radius; y++) {
      for (var x = (center.x - radius).floor(); x <= center.x + radius; x++) {
        final dx = (x + .5 - center.x) / radius,
            dy = (y + .5 - center.y) / radius;
        final distance2 = dx * dx + dy * dy;
        if (distance2 > 1) continue;
        final z = sqrt(1 - distance2);
        final diffuse = .36 + .68 * max(0, -.46 * dx - .53 * dy + .71 * z);
        final specular = .83 * exp(-24 * (pow(dx + .36, 2) + pow(dy + .41, 2)));
        final rim = distance2 > .89 ? .27 : .0;
        int channel(num value, num reflection) =>
            (value * diffuse +
                    (reflection - value * diffuse) * (specular + rim))
                .round();
        foreground.setPixelRgba(
          x,
          y,
          channel(color.r, 255),
          channel(color.g, 248),
          channel(color.b, 221),
          255,
        );
        monochrome.setPixelRgba(x, y, 255, 255, 255, 255);
      }
    }
    _paintOrnamentHanger(foreground, monochrome, center, radius);
  }
  return (foreground: foreground, monochrome: monochrome);
}

void _paintOrnamentHanger(
  img.Image foreground,
  img.Image monochrome,
  Point<double> center,
  double radius,
) {
  for (
    var y = (center.y - radius * 1.6).floor();
    y < center.y - radius * .86;
    y++
  ) {
    for (
      var x = (center.x - radius * .50).floor();
      x < center.x + radius * .50;
      x++
    ) {
      final dx = (x + .5 - center.x) / radius;
      final dy = (y + .5 - center.y) / radius;
      final loopY = dy + 1.30;
      final outer = pow(dx / .27, 2) + pow(loopY / .27, 2);
      final inner = pow(dx / .135, 2) + pow(loopY / .12, 2);
      final cap = dy >= -1.12 && dy <= -.88 && dx.abs() < .50;
      if (!cap && (outer > 1 || inner < 1)) continue;

      // A polished rim and a shaded collar echo the in-game metal hardware.
      final color = !cap
          ? (dx < 0 ? 0xffffeac0 : 0xffd39a52)
          : dy < -1.02
          ? 0xffffeabb
          : dx < -.30 || dx > .32
          ? 0xffb87939
          : 0xffdca559;
      foreground.setPixel(x, y, _rgb(color));
      monochrome.setPixelRgba(x, y, 255, 255, 255, 255);
    }
  }
}
