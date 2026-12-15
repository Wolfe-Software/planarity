import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/main.dart';
import 'package:planarity/theme/app_icon_service.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/themes_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const key = AppThemeController.preferenceKey;
  const festive = 'christmas-tree';
  const festiveTile = ValueKey('theme-christmas-tree');
  const devAllThemes = bool.fromEnvironment('PLANARITY_DEV_ALL_THEMES');
  AppThemeController createController(DateTime Function() now) =>
      AppThemeController(
        now: now,
        iconService: AppIconService(apply: (_) async {}),
      );

  for (final (month, day, expected) in [
    (11, 30, 'dynamic'),
    (12, 1, 'dynamic'),
    (12, 24, 'dynamic'),
    (12, 25, festive),
    (12, 26, 'dynamic'),
    (1, 1, 'dynamic'),
  ]) {
    test('startup on $month/$day uses $expected without saving it', () async {
      SharedPreferences.setMockInitialValues({});
      final controller = createController(() => DateTime(2026, month, day));
      addTearDown(controller.dispose);
      await controller.initialize();
      expect(controller.selected.id, expected);
      expect((await SharedPreferences.getInstance()).containsKey(key), isFalse);
    });
  }

  for (final id in ['dynamic', 'light', 'dark', 'blueprint']) {
    test('Christmas Day respects an explicit $id choice', () async {
      SharedPreferences.setMockInitialValues({key: id});
      final controller = createController(() => DateTime(2026, 12, 25));
      if (id == 'blueprint') controller.setPaidThemeAccess({'blueprint'});
      addTearDown(controller.dispose);
      await controller.initialize();
      expect(controller.selected.id, id);
    });
  }

  test('choosing dynamic during the holiday override opts out', () async {
    SharedPreferences.setMockInitialValues({});
    var now = DateTime(2026, 12, 24);
    final controller = createController(() => now);
    addTearDown(controller.dispose);
    await controller.initialize();
    now = DateTime(2026, 12, 25);
    controller.didChangeAppLifecycleState(AppLifecycleState.resumed);
    expect(controller.selected.id, festive);

    await controller.select('dynamic');
    final restored = createController(() => now);
    addTearDown(restored.dispose);
    await restored.initialize();
    expect(restored.selected.id, 'dynamic');
    expect((await SharedPreferences.getInstance()).getString(key), 'dynamic');
  });

  test(
    'a seasonal choice is kept while unavailable and restored in December',
    () async {
      SharedPreferences.setMockInitialValues({key: festive});
      var now = DateTime(2027, 1, 1);
      final controller = createController(() => now);
      addTearDown(controller.dispose);
      await controller.initialize();
      expect(controller.selected.id, devAllThemes ? festive : 'dynamic');
      expect((await SharedPreferences.getInstance()).getString(key), festive);
      now = DateTime(2027, 12, 1);
      controller.didChangeAppLifecycleState(AppLifecycleState.resumed);
      expect(controller.selected.id, festive);
    },
  );

  test(
    'an out-of-season selection cannot overwrite an explicit choice',
    () async {
      SharedPreferences.setMockInitialValues({key: 'light'});
      final controller = createController(() => DateTime(2026, 11, 30));
      addTearDown(controller.dispose);
      await controller.select(festive);
      final expected = devAllThemes ? festive : 'light';
      expect(controller.selected.id, expected);
      expect((await SharedPreferences.getInstance()).getString(key), expected);
    },
  );

  testWidgets(
    'guest launch shows the Christmas theme and icon until midnight',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      var now = DateTime(2026, 12, 25, 23, 59, 59);
      final icons = <String>[];
      final controller = AppThemeController(
        now: () => now,
        iconService: AppIconService(apply: (id) async => icons.add(id)),
      );
      await tester.pumpWidget(PlanarityApp(themeController: controller));
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(PlanarityHomePage), findsOneWidget);
      expect(
        Theme.of(
          tester.element(find.byType(PlanarityHomePage)),
        ).scaffoldBackgroundColor,
        const Color(0xFF0D251C),
      );
      expect(icons, [festive]);

      now = DateTime(2026, 12, 26);
      await tester.pump(const Duration(seconds: 1));
      await tester.pump();
      expect(controller.selected.id, 'dynamic');
      expect(icons, [festive, 'dynamic']);
      expect((await SharedPreferences.getInstance()).containsKey(key), isFalse);
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    },
  );

  testWidgets('an open picker follows seasonal availability and the dev flag', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({key: 'dark'});
    var now = DateTime(2026, 11, 30);
    final controller = createController(() => now);
    await controller.initialize();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ThemesScreen(controller: controller),
      ),
    );
    expect(
      find.byKey(festiveTile),
      devAllThemes ? findsOneWidget : findsNothing,
    );
    now = DateTime(2026, 12, 1);
    controller.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.byKey(festiveTile), findsOneWidget);
    now = DateTime(2027, 1, 1);
    controller.didChangeAppLifecycleState(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(
      find.byKey(festiveTile),
      devAllThemes ? findsOneWidget : findsNothing,
    );
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });
}
