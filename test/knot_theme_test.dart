import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/main.dart';
import 'package:planarity/theme/app_icon_service.dart';
import 'package:planarity/theme/app_theme.dart';
import 'package:planarity/theme/app_theme_controller.dart';
import 'package:planarity/theme/app_theme_tokens.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../tool/knot_icon_artwork.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('Knot does not unlock from a saved preference alone', () async {
    const devAllThemes = bool.fromEnvironment('PLANARITY_DEV_ALL_THEMES');
    SharedPreferences.setMockInitialValues({
      AppThemeController.preferenceKey: 'knot',
    });
    final controller = AppThemeController(
      now: () => DateTime(2026, 7, 2),
      iconService: AppIconService(apply: (_) async {}),
    );
    addTearDown(controller.dispose);
    await controller.initialize();
    expect(controller.selected.id, devAllThemes ? 'knot' : 'dynamic');
    await controller.select('knot');
    expect(controller.selected.id, devAllThemes ? 'knot' : 'dynamic');
    controller.setPaidThemeAccess({'knot'});
    expect(controller.selected.id, 'knot');
    controller.setPaidThemeAccess({});
    expect(controller.selected.id, devAllThemes ? 'knot' : 'dynamic');
  });

  test('Knot fills the center of the original icon nodes with hemp', () {
    final icon = knotIconGraph(1024, scale: 1).foreground;
    expect(icon.getPixel(512, 194).r, greaterThan(170));
    expect(icon.getPixel(816, 414).r, greaterThan(170));
  });

  testWidgets('Knot uses a rope divider and dims one move knot per move', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppThemes.byId('knot').resolve(Brightness.dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const PlanarityGamePage(
          dayKey: '2026-03-18',
          startLevel: 2,
          startScore: 0,
          tutorialCompleted: false,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byType(Divider), findsNothing);
    expect(find.byKey(const ValueKey('knot-rope-divider')), findsOneWidget);
    Finder marker(int index) => find.descendant(
      of: find.byType(PlanarityGamePage),
      matching: find.byKey(ValueKey('knot-move-$index')),
    );
    final first = marker(0);
    final second = marker(1);
    CustomPainter painter(Finder marker) =>
        tester.widget<CustomPaint>(marker).painter!;
    final firstBefore = painter(first);
    final secondBefore = painter(second);
    final board = find.byWidgetPredicate(
      (widget) => widget is CustomPaint && widget.painter is GraphPainter,
    );
    final graph = tester.widget<CustomPaint>(board).painter! as GraphPainter;
    await tester.dragFrom(
      tester.getTopLeft(board) + graph.nodes.first,
      const Offset(0, 40),
    );
    await tester.pump();
    expect(painter(first).shouldRepaint(firstBefore), isFalse);
    expect(painter(second).shouldRepaint(secondBefore), isTrue);
    await tester.pumpAndSettle();
  });

  test(
    'knot is a selectable theme with sailcloth and a matching icon',
    () async {
      SharedPreferences.setMockInitialValues({});
      final calls = <String>[];
      AppThemeController createController() => AppThemeController(
        now: () => DateTime(2026, 7, 2),
        iconService: AppIconService(apply: (id) async => calls.add(id)),
      );
      final controller = createController()..setPaidThemeAccess({'knot'});
      addTearDown(controller.dispose);
      await controller.select('knot');
      final theme = controller.selected;
      expect(theme.id, 'knot');
      expect(
        theme.label(await AppLocalizations.delegate.load(const Locale('en'))),
        'knot',
      );
      expect(theme.preview(Brightness.light), 'assets/themes/icon_knot.png');
      final appearance = AppThemeTokens.fromTheme(
        theme.resolve(Brightness.light),
      );
      expect(
        appearance.surfaceTexture?.image,
        const AssetImage('assets/themes/knot_sailcloth.png'),
      );
      expect(appearance.boardTexture, isNull);
      final restored = createController()..setPaidThemeAccess({'knot'});
      addTearDown(restored.dispose);
      await restored.initialize();
      await restored.select('dynamic');
      expect(calls, ['dynamic', 'knot', 'knot', 'dynamic']);
    },
  );

  test('rope stays copper until its last crossing clears', () async {
    final appearance = AppThemeTokens.fromTheme(
      AppThemes.byId('knot').resolve(Brightness.dark),
    );
    const rope = Edge(0, 1);
    const firstCrossing = Edge(2, 3);
    const secondCrossing = Edge(4, 5);

    Future<List<int>> ropePixels(
      Set<Edge> crossings, {
      bool clearFirst = false,
      bool clearSecond = false,
    }) async {
      final recorder = ui.PictureRecorder();
      GraphPainter(
        nodes: [
          const Offset(4, 24.5),
          const Offset(92, 24.5),
          Offset(40, clearFirst ? 30 : 4),
          const Offset(40, 44),
          Offset(64, clearSecond ? 30 : 4),
          const Offset(64, 44),
        ],
        edges: const [rope, firstCrossing, secondCrossing],
        intersectingEdges: crossings,
        appearance: appearance,
      ).paint(Canvas(recorder), const Size(96, 48));
      final picture = recorder.endRecording();
      final image = picture.toImageSync(96, 48);
      final bytes = (await image.toByteData())!;
      image.dispose();
      picture.dispose();
      return [for (var x = 8; x < 35; x++) bytes.getUint32((24 * 96 + x) * 4)];
    }

    final crossed = await ropePixels({rope, firstCrossing, secondCrossing});
    final stillCrossed = await ropePixels({
      rope,
      secondCrossing,
    }, clearFirst: true);
    final clear = await ropePixels({}, clearFirst: true, clearSecond: true);
    expect(stillCrossed, crossed);
    expect(crossed, isNot(clear));
    expect(crossed.map((pixel) => pixel & 0xff), everyElement(255));
    expect(
      crossed.map((pixel) => pixel >> 8 & 0xff).reduce((a, b) => a + b),
      lessThan(clear.map((pixel) => pixel >> 8 & 0xff).reduce((a, b) => a + b)),
    );
  });
}
