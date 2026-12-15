import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;

import '../tool/christmas_artwork.dart';

void main() {
  test('the raised hanging loop survives in color and tinted artwork', () {
    final artwork = christmasGraphArtwork(512, scale: 1);
    for (final image in [artwork.foreground, artwork.monochrome]) {
      expect(image.getPixel(251, 55).a, greaterThan(200), reason: 'loop rim');
      expect(image.getPixel(251, 63).a, lessThan(20), reason: 'loop opening');
    }
  });

  test('the metallic cap has a readable rim at 48 pixels', () {
    final artwork = christmasGraphArtwork(512, scale: 1);
    final icon = img.copyResize(
      img.compositeImage(pineNeedles(512, icon: true), artwork.foreground),
      width: 48,
      height: 48,
      interpolation: img.Interpolation.average,
    );
    final rim = [for (var x = 21; x <= 25; x++) icon.getPixel(x, 7)];
    expect(
      rim.where((pixel) => pixel.r > 180 && pixel.g > 125).length,
      greaterThanOrEqualTo(3),
    );
  });

  test('adaptive foreground and tinted graph fit the circular safe zone', () {
    const size = 384;
    const scale = 66 / 108;
    final artwork = christmasGraphArtwork(size, scale: scale);
    final outside = [artwork.foreground, artwork.monochrome].expand(
      (image) => image.where(
        (pixel) =>
            pixel.a != 0 &&
            ((pixel.x + .5 - size / 2) * (pixel.x + .5 - size / 2) +
                    (pixel.y + .5 - size / 2) * (pixel.y + .5 - size / 2)) >
                (size * scale / 2) * (size * scale / 2),
      ),
    );
    expect(outside, isEmpty);
  });
}
