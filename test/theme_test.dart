import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/main.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/theme/app_theme.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/app_theme_tokens.dart';
import 'package:planarity/theme/app_icon_service.dart';
import 'package:planarity/theme/constellation_star.dart';
import 'package:planarity/theme/themes_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const devAllThemes = bool.fromEnvironment('PLANARITY_DEV_ALL_THEMES');

  testWidgets('Blueprint alone paints a subtle grid behind its surfaces', (
    tester,
  ) async {
    const contentKey = ValueKey('grid-content');
    Future<void> showTheme(String id) => tester.pumpWidget(
      MaterialApp(
        theme: AppThemes.byId(id).resolve(Brightness.dark),
        themeAnimationDuration: Duration.zero,
        home: const Scaffold(
          body: AppThemeSurface(child: SizedBox(key: contentKey)),
        ),
      ),
    );
    final background = find.ancestor(
      of: find.byKey(contentKey),
      matching: find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter != null,
      ),
    );

    await showTheme('blueprint');
    expect(background, findsOneWidget);
    final painter = tester.widget<CustomPaint>(background).painter!;
    await tester.runAsync(() async {
      final recorder = ui.PictureRecorder();
      painter.paint(Canvas(recorder), const Size.square(64));
      final picture = recorder.endRecording();
      final image = picture.toImageSync(64, 64);
      final pixels = (await image.toByteData())!;
      image.dispose();
      picture.dispose();

      int alpha(int x, int y) => pixels.getUint8((y * 64 + x) * 4 + 3);
      expect(alpha(24, 5), closeTo(255 * .15, 1));
      expect(alpha(48, 5), alpha(24, 5));
      expect(alpha(5, 24), alpha(24, 5));
      expect(alpha(24, 24), alpha(24, 5));
      expect(alpha(23, 5), 0);
      expect(alpha(25, 5), 0);
    });

    await showTheme('dark');
    expect(background, findsNothing);
  });

  for (final level in [1, 2]) {
    testWidgets('constellation dims only the spent move at level $level', (
      tester,
    ) async {
      final palette = AppThemes.byId('constellation').resolve(Brightness.dark);
      await tester.pumpWidget(
        MaterialApp(
          theme: palette,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PlanarityGamePage(
            dayKey: '2026-03-18',
            startLevel: level,
            startScore: 0,
            tutorialCompleted: false,
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));

      final moveStars = find.descendant(
        of: find.byType(PlanarityGamePage),
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is CustomPaint &&
              widget.painter is ConstellationStarPainter,
        ),
      );
      List<double> moveOpacities() => [
        for (final widget in tester.widgetList<CustomPaint>(moveStars))
          (widget.painter! as ConstellationStarPainter).color.a,
      ];
      expect(moveOpacities(), List.filled(level, 1.0));

      final board = find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is GraphPainter,
      );
      final graph = tester.widget<CustomPaint>(board).painter! as GraphPainter;
      await tester.dragFrom(
        tester.getTopLeft(board) + graph.nodes.first,
        const Offset(0, 40),
      );
      await tester.pump();
      expect(moveOpacities(), [...List.filled(level - 1, 1.0), .34]);
      await tester.pumpAndSettle();
    });
  }

  testWidgets('constellation paints one night sky behind a dense board', (
    tester,
  ) async {
    for (final size in [const Size(390, 844), const Size(1440, 900)]) {
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          theme: AppThemes.byId('constellation').resolve(Brightness.dark),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const PlanarityGamePage(
            dayKey: '2026-11-29',
            startLevel: 16,
            startScore: 0,
            tutorialCompleted: true,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final graph = find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is GraphPainter,
      );
      expect(
        find.ancestor(
          of: graph,
          matching: find.byWidgetPredicate(
            (widget) => widget is CustomPaint && widget.painter != null,
          ),
        ),
        findsOneWidget,
      );
      expect(
        (tester.widget<CustomPaint>(graph).painter! as GraphPainter)
            .intersectingEdges,
        isNotEmpty,
      );
    }
  });

  test(
    'constellation paints crossed edges solid and dim until cleared',
    () async {
      final theme = AppThemes.byId('constellation');
      expect(theme.id, 'constellation');
      final english = await AppLocalizations.delegate.load(const Locale('en'));
      expect(theme.label(english), 'constellation');
      final palette = theme.resolve(Brightness.light);
      expect(palette.scaffoldBackgroundColor, const Color(0xFF08152F));
      final appearance = AppThemeTokens.fromTheme(palette);
      const horizontal = Edge(0, 1);
      const vertical = Edge(2, 3);

      Future<List<int>> edgeAlphas(Set<Edge> crossings) async {
        final recorder = ui.PictureRecorder();
        GraphPainter(
          nodes: const [
            Offset(4, 24.5),
            Offset(60, 24.5),
            Offset(45.5, 4),
            Offset(45.5, 44),
          ],
          edges: const [horizontal, vertical],
          intersectingEdges: crossings,
          appearance: appearance,
        ).paint(Canvas(recorder), const Size(64, 48));
        final picture = recorder.endRecording();
        final image = await picture.toImage(64, 48);
        final bytes = (await image.toByteData())!;
        image.dispose();
        picture.dispose();
        return [
          for (var x = 7; x < 40; x++) bytes.getUint8((24 * 64 + x) * 4 + 3),
        ];
      }

      final crossed = await edgeAlphas({horizontal, vertical});
      final cleared = await edgeAlphas({});
      expect(cleared, everyElement(255));
      expect(crossed, everyElement(closeTo(255 * .45, 2)));
    },
  );

  test(
    'constellation access gates selection and restores the matching icon',
    () async {
      const enabled = devAllThemes;
      SharedPreferences.setMockInitialValues({
        AppThemeController.preferenceKey: 'constellation',
      });
      final calls = <String>[];
      final controller = AppThemeController(
        now: () => DateTime(2026, 7, 1),
        iconService: AppIconService(apply: (id) async => calls.add(id)),
      );
      addTearDown(controller.dispose);
      await controller.initialize();
      expect(controller.canUse('constellation'), enabled);
      expect(controller.selected.id, enabled ? 'constellation' : 'dynamic');
      await controller.select('dark');
      await controller.select('constellation');
      expect(controller.selected.id, enabled ? 'constellation' : 'dark');
      await controller.select('dynamic');
      expect(
        calls,
        enabled
            ? ['constellation', 'dark', 'constellation', 'dynamic']
            : ['dynamic', 'dark', 'dynamic'],
      );
    },
  );

  for (final id in ['blueprint', 'christmas-tree']) {
    test(
      'development flag allows selecting and restoring $id in July',
      () async {
        SharedPreferences.setMockInitialValues({});
        AppThemeController createController() => AppThemeController(
          now: () => DateTime(2026, 7, 1),
          iconService: AppIconService(apply: (_) async {}),
        );
        final controller = createController();
        addTearDown(controller.dispose);
        await controller.select(id);
        expect(controller.selected.id, devAllThemes ? id : 'dynamic');
        final restored = createController();
        addTearDown(restored.dispose);
        await restored.initialize();
        expect(restored.selected.id, devAllThemes ? id : 'dynamic');
        if (devAllThemes) {
          expect(
            restored.availableThemes.map((theme) => theme.id),
            contains(id),
          );
        }
      },
    );
  }

  test(
    'christmas tree uses pine textures in both system appearances',
    () async {
      final festive = AppThemes.byId('christmas-tree');
      expect(festive.id, 'christmas-tree');
      final english = await AppLocalizations.delegate.load(const Locale('en'));
      expect(festive.label(english), 'christmas tree');
      for (final brightness in Brightness.values) {
        final tokens = AppThemeTokens.fromTheme(festive.resolve(brightness));
        expect(tokens.boardTexture, isNotNull);
        expect(tokens.surfaceTexture, isNotNull);
        expect(
          festive.preview(brightness),
          'assets/themes/icon_christmas_tree.png',
        );
      }
    },
  );

  test(
    'christmas tree persists and switching away restores the dynamic icon',
    () async {
      SharedPreferences.setMockInitialValues({});
      final calls = <String>[];
      AppThemeController createController() => AppThemeController(
        now: () => DateTime(2026, 12, 10),
        iconService: AppIconService(apply: (id) async => calls.add(id)),
      );
      final controller = createController();
      addTearDown(controller.dispose);
      await controller.initialize();
      await controller.select('christmas-tree');
      final restored = createController();
      addTearDown(restored.dispose);
      await restored.initialize();
      expect(restored.selected.id, 'christmas-tree');
      await restored.select('dynamic');
      expect(calls, ['dynamic', 'christmas-tree', 'christmas-tree', 'dynamic']);
    },
  );

  test('blueprint labels are lowercase across supported locales', () async {
    final blueprint = AppThemes.byId('blueprint');
    for (final locale in AppLocalizations.supportedLocales) {
      final l10n = await AppLocalizations.delegate.load(locale);
      final label = blueprint.label(l10n);
      expect(label, label.toLowerCase(), reason: locale.toLanguageTag());
    }
  });

  test('Blueprint keeps its blue and white palette in both OS modes', () {
    final blueprint = AppThemes.byId('blueprint');
    expect(blueprint.id, 'blueprint');
    for (final system in Brightness.values) {
      final theme = blueprint.resolve(system);
      final tokens = AppThemeTokens.fromTheme(theme);
      expect(theme.scaffoldBackgroundColor, const Color(0xFF0041BA));
      expect(tokens.edge, const Color(0xFFF8F8F9));
      expect(tokens.node, const Color(0xFFF8F8F9));
      expect(tokens.crossingEdge, isNot(tokens.edge));
      expect(blueprint.preview(system), 'assets/themes/icon_blueprint.png');
    }
  });

  testWidgets('wide profile fits five tiles with large icons', (tester) async {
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
        home: ProfileScreen(
          displayName: 'Ada',
          lifetimeScore: 0,
          onAchievements: () {},
          onFriends: () {},
          onAccountSettings: () {},
          onThemes: () {},
        ),
      ),
    );
    final tiles = _profileTiles();
    expect(tiles, findsNWidgets(5));
    expect(
      tester.getTopLeft(tiles.at(4)).dy,
      tester.getTopLeft(tiles.at(0)).dy,
    );
    final plusIcon = find.descendant(
      of: find.byKey(const ValueKey('profile-action-plus')),
      matching: find.byIcon(Icons.add),
    );
    expect(
      tester.getSize(plusIcon).width,
      closeTo(tester.getSize(tiles.at(4)).width / 3, 1),
    );
  });

  testWidgets('profile page renders a theme surface texture', (tester) async {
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
        home: ProfileScreen(
          displayName: 'Ada',
          lifetimeScore: 0,
          onAchievements: () {},
          onFriends: () {},
          onAccountSettings: () {},
          onThemes: () {},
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

  testWidgets('an open About page follows app theme changes', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final controller = AppThemeController(
      now: () => DateTime(2026, 12, 10),
      iconService: AppIconService(apply: (_) async {}),
    );
    await tester.pumpWidget(PlanarityApp(themeController: controller));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    await tester.tap(find.byTooltip('about'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    final context = tester.element(find.text('what is planarity'));
    final route = ModalRoute.of(context);
    final initialSurface = Theme.of(context).colorScheme.surface;
    expect(AppThemeTokens.of(context).surfaceTexture, isNull);
    final graphs = find.byWidgetPredicate(
      (widget) => widget is CustomPaint && widget.painter is GraphPainter,
    );
    final initialGraphTheme =
        (tester.widget<CustomPaint>(graphs.first).painter! as GraphPainter)
            .appearance;

    await controller.select('christmas-tree');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final updatedContext = tester.element(find.text('what is planarity'));
    final updatedSurface = Theme.of(updatedContext).colorScheme.surface;
    final texture = AppThemeTokens.of(updatedContext).surfaceTexture;
    expect(ModalRoute.of(updatedContext), same(route));
    expect(updatedSurface, isNot(initialSurface));
    for (final graph in tester.widgetList<CustomPaint>(graphs)) {
      final painter = graph.painter! as GraphPainter;
      expect(painter.appearance, AppThemeTokens.of(updatedContext));
      expect(painter.appearance, isNot(initialGraphTheme));
    }
    expect(
      find.ancestor(
        of: graphs,
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Material &&
              widget.color ==
                  Theme.of(updatedContext).colorScheme.surfaceContainerLow,
        ),
      ),
      findsNothing,
    );
    expect(
      tester.widget<Scaffold>(find.byType(Scaffold)).backgroundColor,
      updatedSurface,
    );
    expect(texture, isNotNull);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is DecoratedBox &&
            widget.decoration is BoxDecoration &&
            (widget.decoration as BoxDecoration).image == texture,
      ),
      findsOneWidget,
    );
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });

  test(
    'blueprint follows entitlement unless the development flag is enabled',
    () async {
      SharedPreferences.setMockInitialValues({
        AppThemeController.preferenceKey: 'blueprint',
      });
      final controller = AppThemeController(
        iconService: AppIconService(apply: (_) async {}),
      );
      addTearDown(controller.dispose);
      await controller.initialize();
      expect(controller.selected.id, devAllThemes ? 'blueprint' : 'dynamic');
      await controller.select('blueprint');
      expect(controller.selected.id, devAllThemes ? 'blueprint' : 'dynamic');
      controller.setPaidThemeAccess({'blueprint'});
      expect(controller.selected.id, 'blueprint');
      controller.setPaidThemeAccess({});
      expect(controller.selected.id, devAllThemes ? 'blueprint' : 'dynamic');
    },
  );

  test('selection persists independently of guest progress', () async {
    SharedPreferences.setMockInitialValues({
      'local_guest_user_document': 'guest',
    });
    final controller = AppThemeController(
      iconService: AppIconService(apply: (_) async {}),
    )..setPaidThemeAccess({'blueprint'});
    await controller.initialize();
    expect(controller.selected.id, 'dynamic');
    await controller.select('blueprint');
    final restored = AppThemeController(
      iconService: AppIconService(apply: (_) async {}),
    )..setPaidThemeAccess({'blueprint'});
    await restored.initialize();
    expect(restored.selected.id, 'blueprint');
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

  testWidgets('theme picker updates an open page and selected semantics', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final controller = AppThemeController(
      iconService: AppIconService(apply: (_) async {}),
    )..setPaidThemeAccess({'blueprint'});
    await controller.initialize();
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
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    final blueprintTile = find.byKey(const ValueKey('theme-blueprint'));
    expect(
      find.descendant(of: blueprintTile, matching: find.text('blueprint')),
      findsOneWidget,
    );
    await tester.ensureVisible(blueprintTile);
    await tester.tap(blueprintTile);
    await tester.pumpAndSettle();
    expect(controller.selected.id, 'blueprint');
    final l10n = AppLocalizations.of(tester.element(blueprintTile));
    expect(find.text(l10n.currentTheme('blueprint')), findsNothing);
    expect(
      find.descendant(of: blueprintTile, matching: find.byIcon(Icons.check)),
      findsOneWidget,
    );
    expect(
      Theme.of(tester.element(blueprintTile)).scaffoldBackgroundColor,
      const Color(0xFF0041BA),
    );
    expect(
      tester
          .widget<Semantics>(
            find.byKey(const ValueKey('theme-blueprint-semantics')),
          )
          .properties
          .selected,
      isTrue,
    );
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('open'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });

  testWidgets('Dynamic artwork fills its tile and flips label contrast', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final controller = AppThemeController(
      now: () => DateTime(2026, 7, 1),
      iconService: AppIconService(apply: (_) async {}),
    );
    addTearDown(
      tester.binding.platformDispatcher.clearPlatformBrightnessTestValue,
    );
    tester.binding.platformDispatcher.platformBrightnessTestValue =
        Brightness.light;
    await controller.initialize();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: ThemesScreen(controller: controller),
      ),
    );
    await tester.pumpAndSettle();
    final tile = find.byKey(const ValueKey('theme-dynamic'));
    final button = find.descendant(
      of: tile,
      matching: find.byType(OutlinedButton),
    );
    final label = find.descendant(of: tile, matching: find.text('dynamic'));
    void expectPreview(String asset, Color foreground) {
      final artwork = find.descendant(
        of: tile,
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Ink &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).image?.image ==
                  AssetImage(asset),
        ),
      );
      expect(tester.getRect(artwork), tester.getRect(button));
      expect(tester.widget<Text>(label).style?.color, foreground);
      expect(tester.getTopLeft(label).dx, tester.getTopLeft(button).dx + 10);
      expect(
        tester.getBottomLeft(label).dy,
        tester.getBottomLeft(button).dy - 10,
      );
      final caption = find.ancestor(
        of: label,
        matching: find.byWidgetPredicate(
          (widget) =>
              widget is Ink &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).color?.a != 1,
        ),
      );
      final scrim =
          (tester.widget<Ink>(caption).decoration! as BoxDecoration).color!;
      final worstBackground = Color.alphaBlend(scrim, foreground);
      final luminances = [
        foreground.computeLuminance(),
        worstBackground.computeLuminance(),
      ]..sort();
      expect(
        (luminances.last + .05) / (luminances.first + .05),
        greaterThanOrEqualTo(4.5),
      );
    }

    expectPreview('assets/themes/icon_light.png', Colors.black);
    tester.binding.platformDispatcher.platformBrightnessTestValue =
        Brightness.dark;
    await tester.pumpAndSettle();
    expectPreview('assets/themes/icon_dark.png', Colors.white);
    await tester.pumpWidget(const SizedBox());
    controller.dispose();
  });

  testWidgets(
    'artwork tiles keep RTL labels and keyboard selection at large text',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final controller = AppThemeController(
        now: () => DateTime(2026, 12, 1),
        iconService: AppIconService(apply: (_) async {}),
      )..setPaidThemeAccess({'blueprint'});
      await controller.initialize();
      await tester.binding.setSurfaceSize(const Size(360, 760));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final semantics = tester.ensureSemantics();
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: TextScaler.linear(2)),
            child: child!,
          ),
          home: ThemesScreen(controller: controller),
        ),
      );
      await tester.pumpAndSettle();
      final dynamicTile = find.byKey(const ValueKey('theme-dynamic'));
      final l10n = AppLocalizations.of(tester.element(dynamicTile));
      final label = find.descendant(
        of: dynamicTile,
        matching: find.text(l10n.themeDynamic),
      );
      expect(Directionality.of(tester.element(label)), TextDirection.rtl);
      expect(
        tester.getTopRight(label).dx,
        tester.getTopRight(dynamicTile).dx - 10,
      );
      expect(find.bySemanticsLabel(l10n.themeDynamic), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(controller.selected.id, 'light');
      expect(tester.takeException(), isNull);
      semantics.dispose();
      await tester.pumpWidget(const SizedBox());
      controller.dispose();
    },
  );

  testWidgets(
    'decorative themes restyle a running board without resetting progress',
    (tester) async {
      final selection = ValueNotifier(AppThemes.byId('light'));
      addTearDown(selection.dispose);
      final reported = <SolvedLevelProgress>[];
      await tester.pumpWidget(
        ValueListenableBuilder(
          valueListenable: selection,
          child: PlanarityGamePage(
            dayKey: '2026-03-18',
            startLevel: 1,
            startScore: 7,
            tutorialCompleted: false,
            onLevelProgressed: (progress) async => reported.add(progress),
          ),
          builder: (context, definition, game) => MaterialApp(
            theme: definition.resolve(Brightness.light),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: game,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final board = find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is GraphPainter,
      );
      GraphPainter graph() =>
          tester.widget<CustomPaint>(board).painter! as GraphPainter;
      final before = graph();
      final boardBounds = tester.getRect(board);
      expect(before.appearance.hatchedNodeBackground, isNull);
      expect(find.byIcon(Icons.check), findsNothing);
      expect(find.byType(Divider), findsOneWidget);

      selection.value = AppThemes.byId('blueprint');
      await tester.pumpAndSettle();
      final after = graph();
      expect(after.nodes, orderedEquals(before.nodes));
      expect(after.edges, orderedEquals(before.edges));
      expect(after.appearance.hatchedNodeBackground, const Color(0xFF0041BA));
      expect(find.byIcon(Icons.check), findsOneWidget);
      expect(find.byType(Divider), findsOneWidget);

      selection.value = AppThemes.byId('christmas-tree');
      await tester.pumpAndSettle();
      expect(graph().appearance.boardTexture, isNotNull);
      expect(graph().nodes, orderedEquals(before.nodes));
      expect(graph().edges, orderedEquals(before.edges));
      expect(tester.getRect(board), boardBounds);
      expect(find.byType(Divider), findsNothing);
      expect(find.byKey(const ValueKey('christmas-lights')), findsOneWidget);
      final background = tester.widget<AppThemeSurface>(
        find.byType(AppThemeSurface),
      );
      expect(background.board, isTrue);

      await tester.drag(find.byType(GestureDetector).last, const Offset(24, 0));
      await tester.pumpAndSettle();
      expect(reported.single.score, 7);
      expect(reported.single.movesUsed, 1);
    },
  );

  testWidgets(
    'christmas presents open only when moves count and reset on restart',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(320, 710));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          theme: AppThemes.byId('christmas-tree').resolve(Brightness.dark),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: PlanarityGamePage(
            dayKey: '2026-03-18',
            startLevel: 32,
            startScore: 7,
            tutorialCompleted: true,
          ),
        ),
      );
      await tester.pumpAndSettle();
      final board = find.byWidgetPredicate(
        (widget) => widget is CustomPaint && widget.painter is GraphPainter,
      );
      final counter = find.byKey(const ValueKey('christmas-move-counter'));
      String? count() => tester.widget<Semantics>(counter).properties.label;
      final graph = tester.widget<CustomPaint>(board).painter! as GraphPainter;
      final origin = tester.getTopLeft(board);
      // Use a short drag on the rightmost node of a crowded, unsolved graph.
      final node = graph.nodes.reduce((a, b) => a.dx > b.dx ? a : b);
      expect(count(), '32 moves remaining');
      await tester.tapAt(origin + node);
      await tester.pump();
      expect(count(), '32 moves remaining');
      await tester.dragFrom(origin + node, const Offset(-20, 0));
      await tester.pump();
      expect(tester.hasRunningAnimations, isTrue);
      await tester.pumpAndSettle();
      expect(count(), '31 moves remaining');
      expect(
        find.byKey(
          const ValueKey('christmas-open-present-31'),
          skipOffstage: false,
        ),
        findsOneWidget,
      );
      await tester.tap(find.byIcon(Icons.restart_alt));
      await tester.pumpAndSettle();
      expect(count(), '32 moves remaining');
      expect(
        find.byKey(
          const ValueKey('christmas-open-present-31'),
          skipOffstage: false,
        ),
        findsNothing,
      );
      expect(tester.takeException(), isNull);
    },
  );

  for (final locale in [
    const Locale('en'),
    const Locale('de'),
    const Locale('ar'),
  ]) {
    testWidgets(
      'profile tiles reflow on narrow scaled ${locale.languageCode}',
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
            home: ProfileScreen(
              displayName: 'Ada',
              lifetimeScore: 42,
              onAchievements: () {},
              onFriends: () {},
              onAccountSettings: () {},
              onThemes: () {},
            ),
          ),
        );
        final tiles = _profileTiles();
        expect(tiles, findsNWidgets(5));
        expect(
          tester.getTopLeft(tiles.at(2)).dy,
          greaterThan(tester.getTopLeft(tiles.at(0)).dy),
        );
        expect(tester.takeException(), isNull);
      },
    );
  }
}

Finder _profileTiles() => find.byWidgetPredicate(
  (widget) =>
      widget is SizedBox &&
      widget.key is ValueKey<String> &&
      (widget.key! as ValueKey<String>).value.startsWith('profile-action-'),
);
