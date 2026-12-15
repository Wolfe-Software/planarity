import 'dart:math' show cos, sin;

const knotSailclothRgb = 0x20282A;
const knotHempRgb = 0xD7B98B;
const knotCopperRgb = 0xE89770;
const knotNodeRgb = 0xF3DDB5;
const knotShadowRgb = 0x141A1B;

const knotWrapBaseRgb = 0xA2764A;
const knotWrapSeamRgb = 0x775031;
const knotWrapWidth = .25;
const knotWrapSeamWidth = .34;

// Layer bands in three directions to give the knot the look of a wrapped ball.
final knotWraps = List<(int, List<(double, double)>)>.unmodifiable([
  for (final offset in [-.66, -.37, -.08, .21, .50])
    (0xC99D66, _wrap(offset, -.16)),
  for (final offset in [-.49, -.20, .09]) (0xDCB47D, _wrap(offset, 1.38)),
  for (final offset in [0.0, .28, .56]) (knotNodeRgb, _wrap(offset, -.39)),
]);

List<(double, double)> _wrap(double offset, double angle) {
  final c = cos(angle);
  final s = sin(angle);
  return [
    for (var step = -8; step <= 8; step++) _rotate(step * .143, offset, c, s),
  ];
}

(double, double) _rotate(double x, double offset, double c, double s) {
  final y = offset + .18 * x * x;
  return (x * c - y * s, x * s + y * c);
}
