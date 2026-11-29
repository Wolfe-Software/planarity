import 'package:flutter/material.dart';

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
    DecorationImage? surfaceTexture,
    DecorationImage? boardTexture,
  }) => AppThemeTokens(
    edge: edge ?? this.edge,
    crossingEdge: crossingEdge ?? this.crossingEdge,
    node: node ?? this.node,
    heroEdge: heroEdge ?? this.heroEdge,
    heroNode: heroNode ?? this.heroNode,
    glow: glow ?? this.glow,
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
    final image = board ? tokens.boardTexture : tokens.surfaceTexture;
    return image == null
        ? child
        : DecoratedBox(
            decoration: BoxDecoration(image: image),
            child: child,
          );
  }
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
