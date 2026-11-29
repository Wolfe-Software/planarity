import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/main.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/theme/app_theme.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/app_theme_tokens.dart';
import 'package:planarity/theme/app_icon_service.dart';
import 'package:planarity/theme/themes_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('wide profile fits four tiles without splitting words', (
    tester,
  ) async {
    final font = FontLoader(
      'GeistMono',
    )..addFont(rootBundle.load('assets/fonts/GeistMono-VariableFont_wght.ttf'));
    await font.load();
    await tester.binding.setSurfaceSize(const Size(1200, 850));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    // Use a loaded font instead of Flutter tests' deliberately wide Ahem font.
    final palette = buildMonochromeTheme(Brightness.light);
    await tester.pumpWidget(
      MaterialApp(
        theme: palette.copyWith(
          textTheme: palette.textTheme.apply(fontFamily: 'GeistMono'),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ProfileDialog(
            displayName: 'Ada',
            lifetimeScore: 0,
            onAchievements: () {},
            onFriends: () {},
            onAccountSettings: () {},
            onThemes: () {},
          ),
        ),
      ),
    );
    final tiles = find.byKey(const ValueKey('profile-action-tile'));
    expect(tiles, findsNWidgets(4));
    expect(
      tester.getTopLeft(tiles.at(3)).dy,
      tester.getTopLeft(tiles.at(0)).dy,
    );
  });

  testWidgets('profile modal renders a future theme surface texture', (
    tester,
  ) async {
    const texture = DecorationImage(
      image: AssetImage('assets/themes/icon_light.png'),
    );
    final theme = buildMonochromeTheme(Brightness.light);
    await tester.pumpWidget(
      MaterialApp(
        theme: theme.copyWith(
          extensions: [
            AppThemeTokens.fromTheme(theme).copyWith(surfaceTexture: texture),
          ],
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: ProfileDialog(
            displayName: 'Ada',
            lifetimeScore: 0,
            onAchievements: () {},
            onFriends: () {},
            onAccountSettings: () {},
            onThemes: () {},
          ),
        ),
      ),
    );
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is DecoratedBox &&
            widget.decoration is BoxDecoration &&
            (widget.decoration as BoxDecoration).image == texture,
      ),
      findsOneWidget,
    );
  });

  test('selection persists independently of guest progress', () async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': 'guest',
    });
    final controller = AppThemeController(
      iconService: AppIconService(apply: (_) async {}),
    );
    await controller.initialize();
    expect(controller.selected.id, 'dynamic');
    await controller.select('dark');
    final restored = AppThemeController(
      iconService: AppIconService(apply: (_) async {}),
    );
    await restored.initialize();
    expect(restored.selected.id, 'dark');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('local_guest_user_document'), 'guest');
    controller.dispose();
    restored.dispose();
  });

  test('unknown stored theme safely resolves to dynamic', () async {
    SharedPreferences.setMockInitialValues({
      AppThemeController.preferenceKey: 'removed-theme',
    });
    final controller = AppThemeController(
      iconService: AppIconService(apply: (_) async {}),
    );
    await controller.initialize();
    expect(controller.selected.id, 'dynamic');
    expect(
      controller.selected.resolveBrightness(Brightness.dark),
      Brightness.dark,
    );
    expect(
      AppThemes.byId('light').resolveBrightness(Brightness.dark),
      Brightness.light,
    );
    expect(
      AppThemes.byId('dark').resolveBrightness(Brightness.light),
      Brightness.dark,
    );
    controller.dispose();
  });

  test('icon changes serialize, deduplicate, and retry failures', () async {
    final calls = <String>[];
    final first = Completer<void>();
    var fail = true;
    final service = AppIconService(
      apply: (id) async {
        calls.add(id);
        if (calls.length == 1) await first.future;
        if (id == 'dark' && fail) throw StateError('unavailable');
      },
    );
    final light = service.synchronize('light');
    final dark = service.synchronize('dark');
    await Future<void>.delayed(Duration.zero);
    expect(calls, ['light']);
    first.complete();
    expect(await light, isTrue);
    expect(await dark, isFalse);
    fail = false;
    expect(await service.synchronize('dark'), isTrue);
    expect(await service.synchronize('dark'), isTrue);
    expect(calls, ['light', 'dark', 'dark']);
  });

  testWidgets(
    'explicit appearance ignores system changes and preserves routes',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        AppThemeController.preferenceKey: 'light',
      });
      final controller = AppThemeController(
        iconService: AppIconService(apply: (_) async {}),
      );
      await controller.initialize();
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.dark;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      await tester.pumpWidget(PlanarityApp(themeController: controller));
      await tester.pump(const Duration(milliseconds: 100));
      final homeContext = tester.element(find.byType(PlanarityHomePage));
      expect(Theme.of(homeContext).brightness, Brightness.light);
      Navigator.of(homeContext).push(
        MaterialPageRoute<void>(
          builder: (_) => const Scaffold(body: Text('retained route')),
        ),
      );
      await tester.pumpAndSettle();
      await controller.select('dark');
      await tester.pumpAndSettle();
      expect(find.text('retained route'), findsOneWidget);
      expect(
        Theme.of(tester.element(find.text('retained route'))).brightness,
        Brightness.dark,
      );
      await controller.select('dynamic');
      tester.platformDispatcher.platformBrightnessTestValue = Brightness.light;
      await tester.pumpAndSettle();
      expect(
        Theme.of(tester.element(find.text('retained route'))).brightness,
        Brightness.light,
      );
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    },
  );

  testWidgets('theme picker updates an open modal and selected semantics', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final controller = AppThemeController(
      iconService: AppIconService(apply: (_) async {}),
    );
    await controller.initialize();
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
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('theme-dark')));
    await tester.pumpAndSettle();
    expect(controller.selected.id, 'dark');
    expect(
      Theme.of(
        tester.element(find.byKey(const ValueKey('theme-dark'))),
      ).brightness,
      Brightness.dark,
    );
    expect(
      tester
          .widget<Semantics>(find.byKey(const ValueKey('theme-dark-semantics')))
          .properties
          .selected,
      isTrue,
    );
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });

  for (final locale in [
    const Locale('en'),
    const Locale('de'),
    const Locale('ar'),
  ]) {
    testWidgets(
      'profile uses two-by-two tiles on narrow scaled ${locale.languageCode}',
      (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 850));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        await tester.pumpWidget(
          MaterialApp(
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(1.5)),
              child: child!,
            ),
            home: Scaffold(
              body: ProfileDialog(
                displayName: 'Ada',
                lifetimeScore: 42,
                onAchievements: () {},
                onFriends: () {},
                onAccountSettings: () {},
                onThemes: () {},
              ),
            ),
          ),
        );
        final tiles = find.byKey(const ValueKey('profile-action-tile'));
        expect(tiles, findsNWidgets(4));
        expect(
          tester.getTopLeft(tiles.at(0)).dy,
          tester.getTopLeft(tiles.at(1)).dy,
        );
        expect(
          tester.getTopLeft(tiles.at(2)).dy,
          greaterThan(tester.getTopLeft(tiles.at(0)).dy),
        );
        expect(tester.takeException(), isNull);
      },
    );
  }
}
