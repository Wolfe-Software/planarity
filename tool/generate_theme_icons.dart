// Run after flutter_launcher_icons: dart run tool/generate_theme_icons.dart
// Source artwork stays in assets/app_icon*.png; all theme variants are generated.
import 'dart:convert';
import 'dart:io';

import 'package:image/image.dart' as img;

import 'christmas_artwork.dart';
import 'constellation_icon_artwork.dart';
import 'knot_icon_artwork.dart';

void write(String path, List<int> bytes) {
  final file = File(path);
  file.parent.createSync(recursive: true);
  file.writeAsBytesSync(bytes);
}

void text(String path, String value) => write(path, utf8.encode(value));
void png(String path, img.Image image, int size) => write(
  path,
  img.encodePng(
    img.copyResize(
      image,
      width: size,
      height: size,
      interpolation: img.Interpolation.average,
    ),
  ),
);

img.Image invert(img.Image source) {
  final result = img.Image.from(source);
  for (final pixel in result) {
    pixel.setRgba(255 - pixel.r, 255 - pixel.g, 255 - pixel.b, pixel.a);
  }
  return result;
}

void main() {
  final artwork = img.decodePng(File('assets/app_icon.png').readAsBytesSync())!;
  final foreground = img.decodePng(
    File('assets/app_icon_adaptive_foreground.png').readAsBytesSync(),
  )!;
  final monochrome = img.decodePng(
    File('assets/app_icon_adaptive_monochrome.png').readAsBytesSync(),
  )!;
  final dark = img.Image(
    width: artwork.width,
    height: artwork.height,
    numChannels: 4,
  );
  img.fill(dark, color: img.ColorRgba8(15, 19, 25, 255));
  img.compositeImage(dark, artwork);
  final light = invert(dark);
  // The monochrome artwork is the solid graph silhouette on transparency.
  final blueprintForeground = img.Image.from(monochrome);
  for (final pixel in blueprintForeground) {
    pixel.setRgba(248, 248, 249, pixel.a);
  }
  final blueprint = img.Image(
    width: monochrome.width,
    height: monochrome.height,
    numChannels: 4,
  );
  img.fill(blueprint, color: img.ColorRgba8(0, 65, 186, 255));
  img.compositeImage(blueprint, blueprintForeground);
  png('assets/themes/icon_dark.png', dark, 256);
  png('assets/themes/icon_light.png', light, 256);
  png('assets/themes/icon_blueprint.png', blueprint, 256);
  png('assets/themes/christmas_pine.png', pineNeedles(560, icon: false), 560);
  final pine = pineNeedles(1024, icon: true);
  final christmasGraph = christmasGraphArtwork(1024, scale: 1);
  final christmas = img.compositeImage(
    img.Image.from(pine),
    christmasGraph.foreground,
  );
  png('assets/themes/icon_christmas_tree.png', christmas, 256);
  final constellationGraph = constellationIconGraph(1024, scale: 1);
  final constellation = img.compositeImage(
    constellationIconBackground(1024),
    constellationGraph.foreground,
  );
  png('assets/themes/icon_constellation.png', constellation, 256);
  png(
    'assets/themes/knot_sailcloth.png',
    knotSailcloth(128, threadWidth: 4),
    128,
  );
  final knotGraph = knotIconGraph(1024, scale: 1);
  final knot = img.compositeImage(
    knotSailcloth(1024, threadWidth: 8),
    knotGraph.foreground,
  );
  png('assets/themes/icon_knot.png', knot, 256);

  for (final (name, image, tinted) in [
    ('AppIcon', light, monochrome),
    ('AppIconLight', light, monochrome),
    ('AppIconDark', dark, monochrome),
    ('AppIconBlueprint', blueprint, monochrome),
    ('AppIconChristmasTree', christmas, christmasGraph.monochrome),
    ('AppIconConstellation', constellation, constellationGraph.monochrome),
    ('AppIconKnot', knot, knotGraph.monochrome),
  ]) {
    final root = 'ios/Runner/Assets.xcassets/$name.appiconset';
    png('$root/icon.png', image, 1024);
    final images = <Map<String, Object>>[
      {
        'filename': 'icon.png',
        'idiom': 'universal',
        'platform': 'ios',
        'size': '1024x1024',
      },
    ];
    final darkAppearance = name == 'AppIcon' ? foreground : image;
    png('$root/icon-dark.png', darkAppearance, 1024);
    png('$root/icon-tinted.png', tinted, 1024);
    images.addAll([
      {
        'filename': 'icon-dark.png',
        'idiom': 'universal',
        'platform': 'ios',
        'size': '1024x1024',
        'appearances': [
          {'appearance': 'luminosity', 'value': 'dark'},
        ],
      },
      {
        'filename': 'icon-tinted.png',
        'idiom': 'universal',
        'platform': 'ios',
        'size': '1024x1024',
        'appearances': [
          {'appearance': 'luminosity', 'value': 'tinted'},
        ],
      },
    ]);
    text(
      '$root/Contents.json',
      '${const JsonEncoder.withIndent('  ').convert({
        'images': images,
        'info': {'author': 'xcode', 'version': 1},
      })}\n',
    );
  }

  const res = 'android/app/src/main/res';
  text(
    '$res/values/theme_icon_colors.xml',
    '<resources><color name="theme_icon_background">#f0ece6</color><color name="theme_icon_light_background">#f0ece6</color><color name="theme_icon_dark_background">#0f1319</color><color name="theme_icon_blueprint_background">#0041ba</color><color name="theme_icon_constellation_background">$constellationIconBackgroundHex</color><color name="theme_icon_knot_background">$knotIconBackgroundHex</color></resources>\n',
  );
  text(
    '$res/values-night/theme_icon_colors.xml',
    '<resources><color name="theme_icon_background">#0f1319</color></resources>\n',
  );
  // Fit the graph within the central 66dp safe zone of the 108dp layer.
  final adaptiveChristmas = christmasGraphArtwork(1024, scale: 66 / 108);
  final adaptiveConstellation = constellationIconGraph(1024, scale: 66 / 108);
  final adaptiveKnot = knotIconGraph(1024, scale: 66 / 108);
  for (final (density, iconSize, foregroundSize) in [
    ('mdpi', 48, 108),
    ('hdpi', 72, 162),
    ('xhdpi', 96, 216),
    ('xxhdpi', 144, 324),
    ('xxxhdpi', 192, 432),
  ]) {
    png('$res/mipmap-$density/ic_launcher.png', light, iconSize);
    png('$res/mipmap-night-$density/ic_launcher.png', dark, iconSize);
    png('$res/mipmap-$density/ic_launcher_light.png', light, iconSize);
    png('$res/mipmap-$density/ic_launcher_dark.png', dark, iconSize);
    png('$res/mipmap-$density/ic_launcher_blueprint.png', blueprint, iconSize);
    png(
      '$res/mipmap-$density/ic_launcher_christmas_tree.png',
      christmas,
      iconSize,
    );
    png(
      '$res/drawable-$density/theme_icon_christmas_tree_background.png',
      pine,
      foregroundSize,
    );
    png(
      '$res/drawable-$density/theme_icon_christmas_tree_foreground.png',
      adaptiveChristmas.foreground,
      foregroundSize,
    );
    png(
      '$res/drawable-$density/theme_icon_christmas_tree_monochrome.png',
      adaptiveChristmas.monochrome,
      foregroundSize,
    );
    png(
      '$res/mipmap-$density/ic_launcher_constellation.png',
      constellation,
      iconSize,
    );
    png(
      '$res/drawable-$density/theme_icon_constellation_foreground.png',
      adaptiveConstellation.foreground,
      foregroundSize,
    );
    png(
      '$res/drawable-$density/theme_icon_constellation_monochrome.png',
      adaptiveConstellation.monochrome,
      foregroundSize,
    );
    png('$res/mipmap-$density/ic_launcher_knot.png', knot, iconSize);
    png(
      '$res/drawable-$density/theme_icon_knot_foreground.png',
      adaptiveKnot.foreground,
      foregroundSize,
    );
    png(
      '$res/drawable-$density/theme_icon_knot_monochrome.png',
      adaptiveKnot.monochrome,
      foregroundSize,
    );
    png(
      '$res/drawable-$density/ic_launcher_foreground.png',
      invert(foreground),
      foregroundSize,
    );
    png(
      '$res/drawable-night-$density/ic_launcher_foreground.png',
      foreground,
      foregroundSize,
    );
    png(
      '$res/drawable-$density/theme_icon_light_foreground.png',
      invert(foreground),
      foregroundSize,
    );
    png(
      '$res/drawable-$density/theme_icon_dark_foreground.png',
      foreground,
      foregroundSize,
    );
    png(
      '$res/drawable-$density/theme_icon_blueprint_foreground.png',
      blueprintForeground,
      foregroundSize,
    );
  }
  for (final (suffix, background, front) in [
    ('', 'theme_icon_background', 'ic_launcher_foreground'),
    ('_light', 'theme_icon_light_background', 'theme_icon_light_foreground'),
    ('_dark', 'theme_icon_dark_background', 'theme_icon_dark_foreground'),
    (
      '_blueprint',
      'theme_icon_blueprint_background',
      'theme_icon_blueprint_foreground',
    ),
  ]) {
    text(
      '$res/mipmap-anydpi-v26/ic_launcher$suffix.xml',
      '''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
  <background android:drawable="@color/$background"/>
  <foreground><inset android:drawable="@drawable/$front" android:inset="16%"/></foreground>
  <monochrome><inset android:drawable="@drawable/ic_launcher_monochrome" android:inset="16%"/></monochrome>
</adaptive-icon>
''',
    );
  }
  text(
    '$res/mipmap-anydpi-v26/ic_launcher_christmas_tree.xml',
    '''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
  <background android:drawable="@drawable/theme_icon_christmas_tree_background"/>
  <foreground android:drawable="@drawable/theme_icon_christmas_tree_foreground"/>
  <monochrome android:drawable="@drawable/theme_icon_christmas_tree_monochrome"/>
</adaptive-icon>
''',
  );
  for (final theme in ['constellation', 'knot']) {
    text(
      '$res/mipmap-anydpi-v26/ic_launcher_$theme.xml',
      '''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
  <background android:drawable="@color/theme_icon_${theme}_background"/>
  <foreground android:drawable="@drawable/theme_icon_${theme}_foreground"/>
  <monochrome android:drawable="@drawable/theme_icon_${theme}_monochrome"/>
</adaptive-icon>
''',
    );
  }
}
