import 'dart:math';

import 'package:flutter/material.dart';

class TileAction {
  const TileAction({
    this.id,
    required this.label,
    required Widget this.icon,
    required this.onPressed,
    this.detail,
    this.selected,
    this.expanded,
    this.muted = false,
    this.informational = false,
  }) : assert(!informational || onPressed == null),
       artwork = null;

  const TileAction.artwork({
    this.id,
    required this.label,
    required AssetImage image,
    required Brightness brightness,
    required this.onPressed,
    this.detail,
    this.selected,
    this.informational = false,
  }) : assert(!informational || onPressed == null),
       artwork = (image: image, brightness: brightness),
       icon = null,
       expanded = null,
       muted = false;

  final String? id;
  final String label;
  final Widget? icon;
  final ({AssetImage image, Brightness brightness})? artwork;
  final VoidCallback? onPressed;
  final String? detail;
  final bool? selected;
  final bool? expanded;
  final bool muted;
  final bool informational;
}

class ActionTileGrid extends StatelessWidget {
  const ActionTileGrid({
    super.key,
    required this.tiles,
    this.columnOptions = const [5, 3, 2],
    this.expandedDescription,
  });

  final List<TileAction> tiles;
  final List<int> columnOptions;
  final String? expandedDescription;

  @override
  Widget build(BuildContext context) {
    const gap = 8.0;
    final theme = Theme.of(context);
    final style = theme.textTheme.labelMedium?.copyWith(
      fontWeight: FontWeight.w700,
    );
    final scaler = MediaQuery.textScalerOf(context);
    final direction = Directionality.of(context);
    var longestWord = 0.0;
    for (final tile in tiles) {
      for (final text in [tile.label, ?tile.detail]) {
        for (final word in text.split(RegExp(r'\s+'))) {
          final painter = TextPainter(
            text: TextSpan(text: word, style: style),
            textDirection: direction,
            textScaler: scaler,
          )..layout();
          longestWord = max(longestWord, painter.width);
          painter.dispose();
        }
      }
    }
    return LayoutBuilder(
      builder: (context, constraints) {
        double widthFor(int columns) =>
            (constraints.maxWidth - (columns - 1) * gap) / columns;
        final columns = columnOptions.firstWhere(
          (count) => widthFor(count) >= max(96, longestWord + 20),
          orElse: () => 1,
        );
        final width = widthFor(columns);
        return Column(
          spacing: gap,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var start = 0; start < tiles.length; start += columns)
              _row(tiles.skip(start).take(columns).toList(), width, theme, gap),
          ],
        );
      },
    );
  }

  Widget _row(List<TileAction> row, double width, ThemeData theme, double gap) {
    return Column(
      spacing: gap,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          spacing: gap,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final tile in row) _ActionTile(tile: tile, width: width),
          ],
        ),
        if (expandedDescription case final description?
            when row.any((tile) => tile.expanded == true))
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: theme.colorScheme.outlineVariant),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(description, style: theme.textTheme.bodyMedium),
            ),
          ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.tile, required this.width});

  final TileAction tile;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final id = tile.id;
    final iconSize = (width / 3).clamp(32.0, 56.0);
    final mutedColor = tile.muted ? theme.colorScheme.onSurfaceVariant : null;
    final artwork = tile.artwork;
    final artworkForeground = artwork == null
        ? null
        : artwork.brightness == Brightness.light
        ? Colors.black
        : Colors.white;
    final clip = artwork == null ? Clip.none : Clip.antiAlias;
    final padding = artwork == null
        ? const EdgeInsets.all(10)
        : EdgeInsets.zero;
    final content = artwork != null
        ? _ArtworkTile(
            tile: tile,
            width: width,
            image: artwork.image,
            foreground: artworkForeground!,
          )
        : Stack(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(minHeight: max(0, width - 20)),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Center(
                            child: Opacity(
                              opacity: tile.muted ? 0.55 : 1,
                              child: IconTheme.merge(
                                data: IconThemeData(size: iconSize),
                                child: tile.icon!,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Text(
                        tile.label,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: mutedColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (tile.detail case final detail?)
                        Text(detail, style: theme.textTheme.labelSmall),
                    ],
                  ),
                ),
              ),
              if (tile.selected == true)
                const PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: Icon(Icons.check, size: 18),
                ),
            ],
          );
    return SizedBox(
      key: id == null ? null : ValueKey(id),
      width: width,
      child: Semantics(
        key: id == null ? null : ValueKey('$id-semantics'),
        selected: tile.selected,
        expanded: tile.expanded,
        child: tile.informational
            ? MergeSemantics(
                child: Material(
                  color: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: theme.colorScheme.outline),
                  ),
                  clipBehavior: clip,
                  child: Padding(padding: padding, child: content),
                ),
              )
            : OutlinedButton(
                clipBehavior: clip,
                style:
                    OutlinedButton.styleFrom(
                      padding: padding,
                      shape: const RoundedRectangleBorder(),
                      foregroundColor: artworkForeground ?? mutedColor,
                      side: tile.muted
                          ? BorderSide(color: theme.colorScheme.outlineVariant)
                          : null,
                    ).copyWith(
                      side: artworkForeground == null
                          ? null
                          : WidgetStateBorderSide.resolveWith(
                              (states) => states.contains(WidgetState.focused)
                                  ? BorderSide(
                                      color: artworkForeground,
                                      width: 2,
                                    )
                                  : BorderSide(
                                      color: theme.colorScheme.outline,
                                    ),
                            ),
                    ),
                onPressed: tile.onPressed,
                child: content,
              ),
      ),
    );
  }
}

class _ArtworkTile extends StatelessWidget {
  const _ArtworkTile({
    required this.tile,
    required this.width,
    required this.image,
    required this.foreground,
  });

  final TileAction tile;
  final double width;
  final AssetImage image;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final backdrop = foreground == Colors.black ? Colors.white : Colors.black;
    // 56% of the opposite color keeps even the brightest or darkest pixel
    // behind the text above 4.5:1 contrast.
    final scrim = backdrop.withValues(alpha: .56);
    return Stack(
      children: [
        Positioned.fill(
          child: Ink(
            decoration: BoxDecoration(
              color: backdrop,
              image: DecorationImage(image: image, fit: BoxFit.cover),
            ),
          ),
        ),
        ConstrainedBox(
          constraints: BoxConstraints(minHeight: width),
          child: IntrinsicHeight(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Expanded(child: SizedBox(height: 34)),
                Ink(
                  height: 14,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [backdrop.withValues(alpha: 0), scrim],
                    ),
                  ),
                ),
                Ink(
                  color: scrim,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          tile.label,
                          style: textTheme.labelMedium?.copyWith(
                            color: foreground,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        if (tile.detail case final detail?)
                          Text(
                            detail,
                            style: textTheme.labelSmall?.copyWith(
                              color: foreground,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (tile.selected == true)
          PositionedDirectional(
            top: 8,
            end: 8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: backdrop,
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(2),
                child: Icon(Icons.check, color: foreground, size: 18),
              ),
            ),
          ),
      ],
    );
  }
}
