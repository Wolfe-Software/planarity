import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/theme/app_icon_service.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/themes_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  const devAllThemes = bool.fromEnvironment('PLANARITY_DEV_ALL_THEMES');

  testWidgets(
    'native launcher accepts alternate icons and restores the adaptive icon',
    (tester) async {
      final icons = AppIconService();
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      try {
        expect(await icons.synchronize('light', force: true), isTrue);
        expect(await icons.synchronize('dark', force: true), isTrue);
        expect(await icons.synchronize('blueprint', force: true), isTrue);
        expect(await icons.synchronize('christmas-tree', force: true), isTrue);
        expect(await icons.synchronize('constellation', force: true), isTrue);
        expect(await icons.synchronize('knot', force: true), isTrue);
        expect(await icons.synchronize('dynamic', force: true), isTrue);
      } finally {
        await icons.synchronize('dynamic', force: true);
      }
    },
    skip:
        defaultTargetPlatform == TargetPlatform.iOS &&
        !const bool.fromEnvironment('RUN_NATIVE_ICON_TESTS'),
  );

  testWidgets('native theme picker applies and persists appearance', (
    tester,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final previous = prefs.getString(AppThemeController.preferenceKey);
    // UIKit's confirmation is outside Flutter's widget tree. Exercise actual
    // persistence/picker UI unattended, and opt into launcher tests separately.
    final controller = AppThemeController(
      now: () => DateTime(2026, devAllThemes ? 7 : 12, 10),
      iconService: defaultTargetPlatform == TargetPlatform.iOS
          ? AppIconService(apply: (_) async {})
          : null,
    );
    if (!devAllThemes) controller.setPaidThemeAccess({'blueprint', 'knot'});
    await controller.initialize();
    try {
      await tester.pumpWidget(
        ListenableBuilder(
          listenable: controller,
          builder: (context, _) => MaterialApp(
            themeMode: controller.selected.mode,
            theme: controller.selected.buildPalette(Brightness.light),
            darkTheme: controller.selected.buildPalette(Brightness.dark),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) => ThemesScreen(controller: controller),
                  ),
                ),
                child: const Text('open themes'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open themes'));
      await tester.pumpAndSettle();
      final blueprintTile = find.byKey(const ValueKey('theme-blueprint'));
      await tester.ensureVisible(blueprintTile);
      await tester.tap(blueprintTile);
      await tester.pumpAndSettle();
      expect(controller.selected.id, 'blueprint');
      expect(prefs.getString(AppThemeController.preferenceKey), 'blueprint');
      expect(
        Theme.of(tester.element(blueprintTile)).scaffoldBackgroundColor,
        const Color(0xFF0041BA),
      );
      final festiveTile = find.byKey(const ValueKey('theme-christmas-tree'));
      await tester.ensureVisible(festiveTile);
      await tester.tap(festiveTile);
      await tester.pumpAndSettle();
      expect(controller.selected.id, 'christmas-tree');
      expect(
        prefs.getString(AppThemeController.preferenceKey),
        'christmas-tree',
      );
      final constellationTile = find.byKey(
        const ValueKey('theme-constellation'),
      );
      if (devAllThemes) {
        await tester.ensureVisible(constellationTile);
        await tester.tap(constellationTile);
        await tester.pumpAndSettle();
        expect(controller.selected.id, 'constellation');
        expect(
          prefs.getString(AppThemeController.preferenceKey),
          'constellation',
        );
      } else {
        expect(constellationTile, findsNothing);
      }
      final knotTile = find.byKey(const ValueKey('theme-knot'));
      await tester.ensureVisible(knotTile);
      await tester.tap(knotTile);
      await tester.pumpAndSettle();
      expect(controller.selected.id, 'knot');
      expect(prefs.getString(AppThemeController.preferenceKey), 'knot');
    } finally {
      await controller.select(previous ?? 'dynamic');
      if (previous == null) {
        await prefs.remove(AppThemeController.preferenceKey);
      }
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    }
  });
}
