import 'dart:math' show Random;

import 'package:flutter/material.dart';

import 'constellation_artwork.dart';

/// Non-Material appearance. Themes can decorate surfaces without changing layout.
@immutable
class AppThemeTokens extends ThemeExtension<AppThemeTokens> {
  const AppThemeTokens({
    required this.edge,
    required this.crossingEdge,
    required this.node,
    required this.heroEdge,
    required this.heroNode,
    required this.glow,
    this.hatchedNodeBackground,
    this.checkboxMoves = false,
    this.blueprintGrid = false,
    this.ornamentsAndTinsel = false,
    this.constellation = false,
    this.knottedRopes = false,
    this.surfaceTexture,
    this.boardTexture,
  });

  factory AppThemeTokens.monochrome(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return AppThemeTokens(
      edge: dark ? Colors.white70 : Colors.black87,
      crossingEdge: dark ? Colors.white24 : Colors.black26,
      node: dark ? Colors.white : Colors.black,
      heroEdge: dark
          ? const Color(0xFFF4F4F5).withValues(alpha: .26)
          : Colors.black.withValues(alpha: .28),
      heroNode: dark
          ? const Color(0xFFF4F4F5).withValues(alpha: .94)
          : Colors.black.withValues(alpha: .92),
      glow: (dark ? const Color(0xFFF4F4F5) : Colors.black).withValues(
        alpha: .08,
      ),
    );
  }

  final Color edge;
  final Color crossingEdge;
  final Color node;
  final Color heroEdge;
  final Color heroNode;
  final Color glow;
  final Color? hatchedNodeBackground;
  final bool checkboxMoves;
  final bool blueprintGrid;
  final bool ornamentsAndTinsel;
  final bool constellation;
  final bool knottedRopes;
  final DecorationImage? surfaceTexture;
  final DecorationImage? boardTexture;

  static AppThemeTokens of(BuildContext context) =>
      fromTheme(Theme.of(context));
  static AppThemeTokens fromTheme(ThemeData theme) =>
      theme.extension<AppThemeTokens>() ??
      AppThemeTokens.monochrome(theme.brightness);

  @override
  AppThemeTokens copyWith({
    Color? edge,
    Color? crossingEdge,
    Color? node,
    Color? heroEdge,
    Color? heroNode,
    Color? glow,
    Color? hatchedNodeBackground,
    bool? checkboxMoves,
    bool? blueprintGrid,
    bool? ornamentsAndTinsel,
    bool? constellation,
    bool? knottedRopes,
    DecorationImage? surfaceTexture,
    DecorationImage? boardTexture,
  }) => AppThemeTokens(
    edge: edge ?? this.edge,
    crossingEdge: crossingEdge ?? this.crossingEdge,
    node: node ?? this.node,
    heroEdge: heroEdge ?? this.heroEdge,
    heroNode: heroNode ?? this.heroNode,
    glow: glow ?? this.glow,
    hatchedNodeBackground: hatchedNodeBackground ?? this.hatchedNodeBackground,
    checkboxMoves: checkboxMoves ?? this.checkboxMoves,
    blueprintGrid: blueprintGrid ?? this.blueprintGrid,
    ornamentsAndTinsel: ornamentsAndTinsel ?? this.ornamentsAndTinsel,
    constellation: constellation ?? this.constellation,
    knottedRopes: knottedRopes ?? this.knottedRopes,
    surfaceTexture: surfaceTexture ?? this.surfaceTexture,
    boardTexture: boardTexture ?? this.boardTexture,
  );

  @override
  AppThemeTokens lerp(covariant AppThemeTokens? other, double t) {
    if (other == null) return this;
    return AppThemeTokens(
      edge: Color.lerp(edge, other.edge, t)!,
      crossingEdge: Color.lerp(crossingEdge, other.crossingEdge, t)!,
      node: Color.lerp(node, other.node, t)!,
      heroEdge: Color.lerp(heroEdge, other.heroEdge, t)!,
      heroNode: Color.lerp(heroNode, other.heroNode, t)!,
      glow: Color.lerp(glow, other.glow, t)!,
      hatchedNodeBackground: t < .5
          ? hatchedNodeBackground
          : other.hatchedNodeBackground,
      checkboxMoves: t < .5 ? checkboxMoves : other.checkboxMoves,
      blueprintGrid: t < .5 ? blueprintGrid : other.blueprintGrid,
      ornamentsAndTinsel: t < .5
          ? ornamentsAndTinsel
          : other.ornamentsAndTinsel,
      constellation: t < .5 ? constellation : other.constellation,
      knottedRopes: t < .5 ? knottedRopes : other.knottedRopes,
      surfaceTexture: t < .5 ? surfaceTexture : other.surfaceTexture,
      boardTexture: t < .5 ? boardTexture : other.boardTexture,
    );
  }
}

class AppThemeSurface extends StatelessWidget {
  const AppThemeSurface({super.key, required this.child, this.board = false});
  final Widget child;
  final bool board;

  @override
  Widget build(BuildContext context) {
    final tokens = AppThemeTokens.of(context);
    // Gameplay already has an outer surface behind the HUD and board.
    if (!board) {
      if (tokens.blueprintGrid) {
        return CustomPaint(
          painter: const _BlueprintGridPainter(),
          child: child,
        );
      }
      if (tokens.constellation) {
        return CustomPaint(
          painter: const _ConstellationSkyPainter(),
          child: child,
        );
      }
    }
    final image = board ? tokens.boardTexture : tokens.surfaceTexture;
    return image == null
        ? child
        : DecoratedBox(
            decoration: BoxDecoration(image: image),
            child: child,
          );
  }
}

class _BlueprintGridPainter extends CustomPainter {
  const _BlueprintGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 24.0;
    const thickness = 1.0;
    final grid = Path();
    for (var x = spacing; x + thickness <= size.width; x += spacing) {
      grid.addRect(Rect.fromLTWH(x, 0, thickness, size.height));
    }
    for (var y = spacing; y + thickness <= size.height; y += spacing) {
      grid.addRect(Rect.fromLTWH(0, y, size.width, thickness));
    }
    // Paint once so intersections are the same opacity as the rest of the grid.
    canvas.drawPath(grid, Paint()..color = const Color(0x26FFFFFF));
  }

  @override
  bool hitTest(Offset position) => false;

  @override
  bool shouldRepaint(_BlueprintGridPainter oldDelegate) => false;
}

class _ConstellationSkyPainter extends CustomPainter {
  const _ConstellationSkyPainter();

  static const _gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF060E22),
      Color(0xFF12254A),
      Color(0xFF000000 | constellationSkyRgb),
    ],
    stops: [0, .58, 1],
  );

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(bounds, Paint()..shader = _gradient.createShader(bounds));

    const spacing = 52.0;
    const ink = Color(0xFF000000 | constellationEdgeRgb);
    final paint = Paint();
    for (var row = 0; row * spacing < size.height; row++) {
      // Seed each row so resizing does not move points in the shared area.
      final random = Random(6189 + row);
      for (var col = 0; col * spacing < size.width; col++) {
        final center = Offset(
          (col + random.nextDouble()) * spacing,
          (row + random.nextDouble()) * spacing,
        );
        final radius = .50 + random.nextDouble() * .45;
        paint.color = ink.withValues(alpha: .13 + random.nextDouble() * .14);
        if (bounds.deflate(radius).contains(center)) {
          canvas.drawCircle(center, radius, paint);
        }
      }
    }
  }

  @override
  bool hitTest(Offset position) => false;

  @override
  bool shouldRepaint(_ConstellationSkyPainter oldDelegate) => false;
}

/// All app modals share the same decoration boundary. Material styling remains
/// in ThemeData; textures are painted behind content and never intercept input.
class AppThemeDialog extends StatelessWidget {
  const AppThemeDialog({
    super.key,
    this.backgroundColor,
    this.surfaceTintColor,
    this.shape,
    required this.child,
  });
  final Color? backgroundColor;
  final Color? surfaceTintColor;
  final ShapeBorder? shape;
  final Widget child;

  @override
  Widget build(BuildContext context) => Dialog(
    backgroundColor: backgroundColor,
    surfaceTintColor: surfaceTintColor,
    shape: shape,
    child: AppThemeSurface(child: child),
  );
}
