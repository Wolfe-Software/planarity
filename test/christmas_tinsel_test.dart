import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planarity/l10n/app_localizations.dart';
import 'package:planarity/main.dart';
import 'package:planarity/theme/app_theme.dart';
import 'package:planarity/theme/app_theme_tokens.dart';

void main() {
  testWidgets('dragging clears and restores crossing state during play', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppThemes.byId('christmas-tree').resolve(Brightness.dark),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const PlanarityGamePage(
          dayKey: '2026-11-29',
          startLevel: 16,
          startScore: 7,
          tutorialCompleted: true,
        ),
      ),
    );
    await tester.pumpAndSettle();
    final board = find.byWidgetPredicate(
      (w) => w is CustomPaint && w.painter is GraphPainter,
    );
    GraphPainter graph() =>
        tester.widget<CustomPaint>(board).painter! as GraphPainter;
    final origin = graph().nodes.first;
    final crossings = graph().intersectingEdges;
    final gesture = await tester.startGesture(
      tester.getTopLeft(board) + origin,
    );
    await gesture.moveBy(const Offset(25, 0));
    await tester.pump();

    final size = tester.getSize(board);
    Set<Edge> cleared = {};
    for (final target in [
      const Offset(35, 35),
      Offset(size.width - 35, 35),
      size.center(Offset.zero),
    ]) {
      await gesture.moveBy(target - graph().nodes.first);
      await tester.pump();
      cleared = crossings.difference(graph().intersectingEdges);
      if (cleared.isNotEmpty) break;
    }
    expect(cleared, isNotEmpty);
    await gesture.moveBy(origin - graph().nodes.first);
    await tester.pump();
    expect(graph().intersectingEdges, containsAll(cleared));
    await gesture.up();
    await tester.pumpAndSettle();
  });

  test(
    'crossing tinsel is continuous red and untangled tinsel is silver',
    () async {
      const edge = Edge(0, 1);
      final festive = AppThemeTokens.fromTheme(
        AppThemes.byId('christmas-tree').resolve(ui.Brightness.dark),
      );
      Future<({List<int> center, int fringe})> draw(bool crossing) async {
        const size = ui.Size(92, 36);
        final recorder = ui.PictureRecorder();
        final canvas = ui.Canvas(recorder);
        GraphPainter(
          nodes: const [ui.Offset(4, 18.5), ui.Offset(88, 18.5)],
          edges: const [edge],
          intersectingEdges: crossing ? {edge} : {},
          appearance: festive,
        ).paint(canvas, size);
        final picture = recorder.endRecording();
        final image = picture.toImageSync(
          size.width.toInt(),
          size.height.toInt(),
        );
        final bytes = (await image.toByteData())!;
        image.dispose();
        picture.dispose();
        int pixel(int x, int y) => (y * size.width.toInt() + x) * 4;
        final center = <int>[];
        var fringe = 0;
        for (var x = 6; x < 86; x++) {
          final offset = pixel(x, 18);
          expect(
            bytes.getUint8(offset + 3),
            greaterThan(200),
            reason: 'gap at $x',
          );
          center.add(bytes.getUint8(offset) - bytes.getUint8(offset + 1));
          for (final y in [15, 16, 20, 21]) {
            if (bytes.getUint8(pixel(x, y) + 3) > 64) fringe++;
          }
        }
        return (center: center, fringe: fringe);
      }

      final crossing = await draw(true);
      final cleared = await draw(false);
      final recrossed = await draw(true);
      expect(crossing.center, everyElement(greaterThan(25)));
      expect(cleared.center, everyElement(inInclusiveRange(-40, 5)));
      expect(crossing.fringe, greaterThan(cleared.fringe));
      expect(recrossed.center, crossing.center);
      expect(recrossed.fringe, crossing.fringe);
    },
  );
}
