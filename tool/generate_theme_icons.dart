// Run after flutter_launcher_icons: dart run tool/generate_theme_icons.dart
// Source artwork stays in assets/app_icon*.png; all theme variants are generated.
import 'dart:convert';
import 'dart:io';

import 'package:image/image.dart' as img;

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
  png('assets/themes/icon_dark.png', dark, 256);
  png('assets/themes/icon_light.png', light, 256);

  for (final (name, image) in [
    ('AppIcon', light),
    ('AppIconLight', light),
    ('AppIconDark', dark),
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
    png('$root/icon-tinted.png', monochrome, 1024);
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
    '<resources><color name="theme_icon_background">#f0ece6</color><color name="theme_icon_light_background">#f0ece6</color><color name="theme_icon_dark_background">#0f1319</color></resources>\n',
  );
  text(
    '$res/values-night/theme_icon_colors.xml',
    '<resources><color name="theme_icon_background">#0f1319</color></resources>\n',
  );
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
  }
  for (final (suffix, background, front) in [
    ('', 'theme_icon_background', 'ic_launcher_foreground'),
    ('_light', 'theme_icon_light_background', 'theme_icon_light_foreground'),
    ('_dark', 'theme_icon_dark_background', 'theme_icon_dark_foreground'),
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
}
