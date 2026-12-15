import 'dart:math' as math;

/// Shared by the live canvas and the launcher artwork generator.
enum TinselFinish {
  silver(0xff9eacbc, 0xff75889c, 0xffd0dce8, 0xfff1f7ff, 1),
  red(0xffcd3b52, 0xff9a203b, 0xfff56d83, 0xffffadbb, 1.5);

  const TinselFinish(
    this.core,
    this.shade,
    this.foil,
    this.flash,
    this.fullness,
  );

  final int core;
  final int shade;
  final int foil;
  final int flash;
  final double fullness;
}

typedef TinselFiber = ({double start, double end, double offset, int tone});

/// Fiber coordinates are measured along and across the straight strand.
Iterable<TinselFiber> tinselFibers(
  double length,
  double width,
  int a,
  int b,
) sync* {
  final pitch = math.max(width * .51, length / 240);
  var seed = (a * 197 + b * 593 + 17) & 0xffff;
  double next() {
    seed = (seed * 25173 + 13849) & 0xffff;
    return seed / 65536;
  }

  // Anchor the pattern at the first endpoint; stretching an edge does not
  // reroll its highlights. Short strands still get a compact tuft.
  final inset = math.min(pitch * .45, length * .24);
  for (var distance = inset; distance < length; distance += pitch) {
    final start = math.min(distance + next() * pitch * .45, length);
    for (final side in [-1, 1]) {
      final sweep = (next() - .5) * width * 2.9;
      final extent = math.min(width * (.40 + next() * .87), length * .60);
      final shade = next();
      yield (
        start: start,
        end: (start + sweep).clamp(0.0, length),
        offset: extent * side,
        tone: shade < .32 ? 0 : (shade < .88 ? 1 : 2),
      );
    }
  }
}
