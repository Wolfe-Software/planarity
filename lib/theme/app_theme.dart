import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import 'app_theme_tokens.dart';
import 'constellation_artwork.dart';
import 'knot_artwork.dart';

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
String _blueprintLabel(AppLocalizations l10n) => l10n.themeBlueprint;
String _christmasTreeLabel(AppLocalizations l10n) => l10n.themeChristmasTree;
String _constellationLabel(AppLocalizations l10n) => l10n.themeConstellation;
String _knotLabel(AppLocalizations l10n) => l10n.themeKnot;

abstract final class AppThemes {
  static const blueprintId = 'blueprint';
  static const christmasTreeId = 'christmas-tree';
  static const constellationId = 'constellation';
  static const knotId = 'knot';
  static const paidEntitlements = {
    blueprintId: 'theme_blueprint',
    constellationId: 'theme_constellation',
    knotId: 'theme_knot',
  };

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
    AppThemeDefinition(
      id: blueprintId,
      label: _blueprintLabel,
      mode: ThemeMode.dark,
      buildPalette: buildBlueprintTheme,
      iconId: 'blueprint',
      lightPreview: 'assets/themes/icon_blueprint.png',
      darkPreview: 'assets/themes/icon_blueprint.png',
    ),
    AppThemeDefinition(
      id: christmasTreeId,
      label: _christmasTreeLabel,
      mode: ThemeMode.dark,
      buildPalette: buildChristmasTreeTheme,
      iconId: christmasTreeId,
      lightPreview: 'assets/themes/icon_christmas_tree.png',
      darkPreview: 'assets/themes/icon_christmas_tree.png',
    ),
    AppThemeDefinition(
      id: constellationId,
      label: _constellationLabel,
      mode: ThemeMode.dark,
      buildPalette: buildConstellationTheme,
      iconId: constellationId,
      lightPreview: 'assets/themes/icon_constellation.png',
      darkPreview: 'assets/themes/icon_constellation.png',
    ),
    AppThemeDefinition(
      id: knotId,
      label: _knotLabel,
      mode: ThemeMode.dark,
      buildPalette: buildKnotTheme,
      iconId: knotId,
      lightPreview: 'assets/themes/icon_knot.png',
      darkPreview: 'assets/themes/icon_knot.png',
    ),
  ];

  static AppThemeDefinition byId(String? id) => available.firstWhere(
    (theme) => theme.id == id,
    orElse: () => available.first,
  );
}

ThemeData buildBlueprintTheme(Brightness _) {
  const blue = Color(0xFF0041BA);
  const white = Color(0xFFF8F8F9);
  final base = buildMonochromeTheme(Brightness.dark);
  final colors =
      ColorScheme.fromSeed(
        seedColor: blue,
        brightness: Brightness.dark,
      ).copyWith(
        primary: white,
        onPrimary: blue,
        secondary: white,
        onSecondary: blue,
        surface: blue,
        onSurface: white,
        onSurfaceVariant: const Color(0xFFD6E4FF),
        outline: const Color(0xFFAAC8FF),
        surfaceContainerLowest: const Color(0xFF003497),
        surfaceContainerLow: const Color(0xFF003CAC),
        surfaceContainer: const Color(0xFF0046C2),
        surfaceContainerHigh: const Color(0xFF0A4FCA),
        surfaceContainerHighest: const Color(0xFF1659D3),
      );
  return base.copyWith(
    colorScheme: colors,
    scaffoldBackgroundColor: blue,
    textTheme: base.textTheme.apply(bodyColor: white, displayColor: white),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: blue,
      foregroundColor: white,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: base.filledButtonTheme.style?.copyWith(
        backgroundColor: const WidgetStatePropertyAll(white),
        foregroundColor: const WidgetStatePropertyAll(blue),
      ),
    ),
    dividerColor: white.withValues(alpha: .35),
    extensions: [
      AppThemeTokens(
        edge: white,
        crossingEdge: const Color(0xFFB4D0FF),
        node: white,
        heroEdge: white,
        heroNode: white,
        glow: Colors.transparent,
        hatchedNodeBackground: blue,
        checkboxMoves: true,
        blueprintGrid: true,
      ),
    ],
  );
}

ThemeData buildChristmasTreeTheme(Brightness _) {
  const pine = Color(0xFF0D251C);
  const ivory = Color(0xFFFFF4DF);
  const gold = Color(0xFFEFC879);
  const silver = Color(0xFF9EACBC);
  final base = buildMonochromeTheme(Brightness.dark);
  final colors =
      ColorScheme.fromSeed(
        seedColor: pine,
        brightness: Brightness.dark,
      ).copyWith(
        primary: gold,
        onPrimary: pine,
        secondary: ivory,
        onSecondary: pine,
        surface: pine,
        onSurface: ivory,
        onSurfaceVariant: const Color(0xFFD0DECE),
        outline: const Color(0xFF8FA694),
        surfaceContainer: const Color(0xFF173528),
        surfaceContainerHigh: const Color(0xFF204131),
      );
  return base.copyWith(
    colorScheme: colors,
    scaffoldBackgroundColor: pine,
    textTheme: base.textTheme.apply(bodyColor: ivory, displayColor: ivory),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: pine,
      foregroundColor: ivory,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: base.filledButtonTheme.style?.copyWith(
        backgroundColor: const WidgetStatePropertyAll(gold),
        foregroundColor: const WidgetStatePropertyAll(pine),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: base.outlinedButtonTheme.style?.copyWith(
        foregroundColor: const WidgetStatePropertyAll(ivory),
        side: WidgetStatePropertyAll(BorderSide(color: colors.outline)),
      ),
    ),
    dividerColor: ivory.withValues(alpha: .35),
    extensions: const [
      AppThemeTokens(
        edge: silver,
        crossingEdge: Color(0xFFCD3B52),
        node: ivory,
        heroEdge: silver,
        heroNode: ivory,
        glow: Colors.transparent,
        ornamentsAndTinsel: true,
        boardTexture: DecorationImage(
          image: AssetImage('assets/themes/christmas_pine.png'),
          repeat: ImageRepeat.repeat,
          scale: 2,
        ),
        surfaceTexture: DecorationImage(
          image: AssetImage('assets/themes/christmas_pine.png'),
          repeat: ImageRepeat.repeat,
          scale: 2,
          opacity: .38,
        ),
      ),
    ],
  );
}

ThemeData buildConstellationTheme(Brightness _) {
  const sky = Color(0xFF000000 | constellationSkyRgb);
  const star = Color(0xFF000000 | constellationStarRgb);
  const edge = Color(0xFF000000 | constellationEdgeRgb);
  final base = buildMonochromeTheme(Brightness.dark);
  final colors =
      ColorScheme.fromSeed(
        seedColor: sky,
        brightness: Brightness.dark,
      ).copyWith(
        primary: star,
        onPrimary: sky,
        secondary: edge,
        onSecondary: sky,
        surface: sky,
        onSurface: star,
        onSurfaceVariant: edge,
        outline: const Color(0xFF7D96C1),
        surfaceContainerLowest: const Color(0xFF060F23),
        surfaceContainerLow: const Color(0xFF0E1D3C),
        surfaceContainer: const Color(0xFF132448),
        surfaceContainerHigh: const Color(0xFF192C54),
        surfaceContainerHighest: const Color(0xFF21365F),
      );
  return base.copyWith(
    colorScheme: colors,
    scaffoldBackgroundColor: sky,
    textTheme: base.textTheme.apply(bodyColor: star, displayColor: star),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: sky,
      foregroundColor: star,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: base.filledButtonTheme.style?.copyWith(
        backgroundColor: const WidgetStatePropertyAll(star),
        foregroundColor: const WidgetStatePropertyAll(sky),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: base.outlinedButtonTheme.style?.copyWith(
        foregroundColor: const WidgetStatePropertyAll(star),
        side: WidgetStatePropertyAll(BorderSide(color: colors.outline)),
      ),
    ),
    dividerColor: edge.withValues(alpha: .35),
    extensions: [
      AppThemeTokens(
        edge: edge,
        crossingEdge: edge.withValues(alpha: constellationCrossingOpacity),
        node: star,
        heroEdge: edge,
        heroNode: star,
        glow: Colors.transparent,
        constellation: true,
      ),
    ],
  );
}

ThemeData buildKnotTheme(Brightness _) {
  const cloth = Color(0xFF000000 | knotSailclothRgb);
  const hemp = Color(0xFF000000 | knotHempRgb);
  const copper = Color(0xFF000000 | knotCopperRgb);
  const ivory = Color(0xFF000000 | knotNodeRgb);
  final base = buildMonochromeTheme(Brightness.dark);
  final colors =
      ColorScheme.fromSeed(
        seedColor: cloth,
        brightness: Brightness.dark,
      ).copyWith(
        primary: hemp,
        onPrimary: cloth,
        secondary: copper,
        onSecondary: cloth,
        surface: cloth,
        onSurface: ivory,
        onSurfaceVariant: const Color(0xFFD2C9B8),
        outline: const Color(0xFF8F8B7C),
        surfaceContainerLow: const Color(0xFF252F30),
        surfaceContainer: const Color(0xFF293435),
        surfaceContainerHigh: const Color(0xFF344041),
      );
  return base.copyWith(
    colorScheme: colors,
    scaffoldBackgroundColor: cloth,
    textTheme: base.textTheme.apply(bodyColor: ivory, displayColor: ivory),
    appBarTheme: base.appBarTheme.copyWith(
      backgroundColor: cloth,
      foregroundColor: ivory,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: base.filledButtonTheme.style?.copyWith(
        backgroundColor: const WidgetStatePropertyAll(hemp),
        foregroundColor: const WidgetStatePropertyAll(cloth),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: base.outlinedButtonTheme.style?.copyWith(
        foregroundColor: const WidgetStatePropertyAll(ivory),
        side: WidgetStatePropertyAll(BorderSide(color: colors.outline)),
      ),
    ),
    dividerColor: hemp.withValues(alpha: .35),
    extensions: const [
      AppThemeTokens(
        edge: hemp,
        crossingEdge: copper,
        node: ivory,
        heroEdge: hemp,
        heroNode: ivory,
        glow: Colors.transparent,
        knottedRopes: true,
        surfaceTexture: DecorationImage(
          image: AssetImage('assets/themes/knot_sailcloth.png'),
          repeat: ImageRepeat.repeat,
          scale: 2,
        ),
      ),
    ],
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
