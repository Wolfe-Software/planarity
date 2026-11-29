import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/theme/app_icon_service.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/themes_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'native launcher accepts light, dark, and adaptive icons',
    (tester) async {
      final icons = AppIconService();
      await tester.pumpWidget(const MaterialApp(home: Scaffold()));
      try {
        expect(await icons.synchronize('light', force: true), isTrue);
        expect(await icons.synchronize('dark', force: true), isTrue);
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
      iconService: defaultTargetPlatform == TargetPlatform.iOS
          ? AppIconService(apply: (_) async {})
          : null,
    );
    await controller.initialize();
    try {
      await tester.pumpWidget(
        AppThemeScope(
          controller: controller,
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Builder(
              builder: (context) => TextButton(
                onPressed: () => showThemedDialog<void>(
                  context: context,
                  builder: (_) => ThemesDialog(controller: controller),
                ),
                child: const Text('open themes'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open themes'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('theme-dark')));
      await tester.pumpAndSettle();
      expect(controller.selected.id, 'dark');
      expect(prefs.getString(AppThemeController.preferenceKey), 'dark');
      expect(
        Theme.of(
          tester.element(find.byKey(const ValueKey('theme-dark'))),
        ).brightness,
        Brightness.dark,
      );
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
