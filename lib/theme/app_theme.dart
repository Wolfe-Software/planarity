import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'app_theme_tokens.dart';

/// Add a theme to [AppThemes.available] with its palette, tokens and bundled icons.
class AppThemeDefinition {
  const AppThemeDefinition({
    required this.id,
    required this.label,
    required this.mode,
    required this.buildPalette,
    required this.iconId,
    required this.lightPreview,
    required this.darkPreview,
  });
  final String id;
  final String Function(AppLocalizations) label;
  final ThemeMode mode;
  final ThemeData Function(Brightness) buildPalette;
  final String iconId;
  final String lightPreview;
  final String darkPreview;

  Brightness resolveBrightness(Brightness system) => switch (mode) {
    ThemeMode.light => Brightness.light,
    ThemeMode.dark => Brightness.dark,
    ThemeMode.system => system,
  };
  ThemeData resolve(Brightness system) =>
      buildPalette(resolveBrightness(system));
  String preview(Brightness system) =>
      resolveBrightness(system) == Brightness.dark ? darkPreview : lightPreview;
}

String _dynamicLabel(AppLocalizations l10n) => l10n.themeDynamic;
String _lightLabel(AppLocalizations l10n) => l10n.themeLight;
String _darkLabel(AppLocalizations l10n) => l10n.themeDark;

abstract final class AppThemes {
  static const available = <AppThemeDefinition>[
    AppThemeDefinition(
      id: 'dynamic',
      label: _dynamicLabel,
      mode: ThemeMode.system,
      buildPalette: buildMonochromeTheme,
      iconId: 'dynamic',
      lightPreview: 'assets/themes/icon_light.png',
      darkPreview: 'assets/themes/icon_dark.png',
    ),
    AppThemeDefinition(
      id: 'light',
      label: _lightLabel,
      mode: ThemeMode.light,
      buildPalette: buildMonochromeTheme,
      iconId: 'light',
      lightPreview: 'assets/themes/icon_light.png',
      darkPreview: 'assets/themes/icon_light.png',
    ),
    AppThemeDefinition(
      id: 'dark',
      label: _darkLabel,
      mode: ThemeMode.dark,
      buildPalette: buildMonochromeTheme,
      iconId: 'dark',
      lightPreview: 'assets/themes/icon_dark.png',
      darkPreview: 'assets/themes/icon_dark.png',
    ),
  ];

  static AppThemeDefinition byId(String? id) => available.firstWhere(
    (theme) => theme.id == id,
    orElse: () => available.first,
  );
}

/// Preserve the original light and dark palettes, including custom painter tones.
ThemeData buildMonochromeTheme(Brightness brightness) {
  final isDark = brightness == Brightness.dark;
  const black = Colors.black;
  const white = Colors.white;
  final base = ColorScheme.fromSeed(
    seedColor: isDark ? white : black,
    brightness: brightness,
  );
  return ThemeData(
    brightness: brightness,
    colorScheme: base.copyWith(
      primary: isDark ? white : black,
      onPrimary: isDark ? black : white,
      secondary: isDark ? white : black,
      onSecondary: isDark ? black : white,
      error: isDark ? white : black,
      onError: isDark ? black : white,
      surface: isDark ? black : white,
      onSurface: isDark ? white : black,
    ),
    scaffoldBackgroundColor: isDark ? black : white,
    fontFamily: 'GeistMono',
    textTheme: ThemeData(brightness: brightness).textTheme.apply(
      bodyColor: isDark ? white : black,
      displayColor: isDark ? white : black,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: isDark ? black : white,
      foregroundColor: isDark ? white : black,
      elevation: 0,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: isDark ? white : black,
        foregroundColor: isDark ? black : white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: isDark ? white : black,
        side: BorderSide(color: isDark ? white : black),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      ),
    ),
    dividerColor: isDark ? Colors.white24 : Colors.black26,
    extensions: [AppThemeTokens.monochrome(brightness)],
    useMaterial3: true,
  );
}
