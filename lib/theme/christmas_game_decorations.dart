import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class ChristmasMoveCounter extends StatelessWidget {
  const ChristmasMoveCounter({
    super.key,
    required this.totalMoves,
    required this.remaining,
    required this.animate,
  });

  final int totalMoves;
  final int remaining;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final animateLids = animate && !MediaQuery.disableAnimationsOf(context);
    return Semantics(
      key: const ValueKey('christmas-move-counter'),
      label: context.l10n.remainingMovesSemantics(remaining),
      liveRegion: animate,
      child: ExcludeSemantics(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          // Start at the end where gifts open, even on a crowded counter.
          reverse: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(totalMoves, (index) {
              final open = index >= remaining;
              final position = open ? 1.0 : 0.0;
              return TweenAnimationBuilder<double>(
                tween: Tween(begin: position, end: position),
                duration: animateLids && open
                    ? const Duration(milliseconds: 230)
                    : Duration.zero,
                curve: Curves.easeOutCubic,
                builder: (context, lift, _) => CustomPaint(
                  key: open ? ValueKey('christmas-open-present-$index') : null,
                  size: const Size(21, 22),
                  painter: _PresentPainter(index, lift),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _PresentPainter extends CustomPainter {
  const _PresentPainter(this.index, this.lift);

  final int index;
  final double lift;

  static const _wrappings = [
    (Color(0xFFB92F4C), Color(0xFFFF7A83), Color(0xFFFFDC8F)),
    (Color(0xFF267F5D), Color(0xFF73CEA3), Color(0xFFFFE5B5)),
    (Color(0xFFB77832), Color(0xFFF9BD65), Color(0xFFFFF2CC)),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final (body, trim, ribbon) = _wrappings[index % _wrappings.length];
    final paint = Paint();
    void fill(Rect bounds, Color color) => canvas.drawRRect(
      RRect.fromRectAndRadius(bounds, const Radius.circular(1)),
      paint..color = color,
    );

    fill(const Rect.fromLTWH(4, 12, 13, 8), body);
    fill(const Rect.fromLTWH(9.5, 12, 2, 8), ribbon);
    // A dark opening remains visible under the detached lid.
    fill(const Rect.fromLTWH(3, 10.8, 15, 2.5), trim);
    fill(const Rect.fromLTWH(4.2, 11.2, 12.6, 1.4), const Color(0xFF172A22));

    canvas.save();
    canvas.translate(10.5 - 1.9 * lift, 10 - 4.7 * lift);
    canvas.rotate(-.24 * lift);
    fill(const Rect.fromLTWH(-7.5, -1, 15, 4), trim);
    fill(const Rect.fromLTWH(-1.2, -1, 2.4, 4), ribbon);
    final bow = Path()
      ..moveTo(0, -.7)
      ..cubicTo(-5, -.1, -5, -5.1, 0, -1)
      ..cubicTo(5, -5.1, 5, -.1, 0, -.7);
    canvas.drawPath(
      bow,
      paint
        ..color = ribbon
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.05,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(_PresentPainter oldDelegate) =>
      oldDelegate.index != index || oldDelegate.lift != lift;
}

class ChristmasLights extends StatelessWidget {
  const ChristmasLights({super.key});

  @override
  Widget build(BuildContext context) => const SizedBox(
    height: 25,
    width: double.infinity,
    child: CustomPaint(painter: _ChristmasLightsPainter()),
  );
}

class _ChristmasLightsPainter extends CustomPainter {
  const _ChristmasLightsPainter();

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width < 20) return;
    final width = size.width;
    double wire(double t) => 8 + 18 * t * (1 - t);
    final cord = Path()
      ..moveTo(0, wire(0))
      ..quadraticBezierTo(width / 2, 17, width, wire(1));
    canvas.drawPath(
      cord,
      Paint()
        ..color = const Color(0xFF79907C)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );

    const colors = [Color(0xFFFF8288), Color(0xFFFFE5AA), Color(0xFF85E7AE)];
    final count = math.max(1, (width / 22).round());
    for (var index = 0; index < count; index++) {
      final t = (index + .5) / count;
      final x = width * t;
      final y = wire(t);
      final color = colors[index % colors.length];
      final center = Offset(x, y + 4.5);
      final glow = Rect.fromCircle(center: center, radius: 6);
      canvas.drawCircle(
        center,
        6,
        Paint()
          ..shader = RadialGradient(
            colors: [color.withValues(alpha: .38), color.withValues(alpha: 0)],
          ).createShader(glow),
      );
      canvas.drawRect(
        Rect.fromCenter(center: Offset(x, y + 1), width: 3.4, height: 2),
        Paint()..color = const Color(0xFF5A705D),
      );
      canvas.drawOval(
        Rect.fromCenter(center: center, width: 4.4, height: 6.2),
        Paint()..color = color,
      );
      canvas.drawCircle(
        center.translate(-.65, -1.2),
        .8,
        Paint()..color = const Color(0xFFFFF9E6),
      );
    }
  }

  @override
  bool shouldRepaint(_ChristmasLightsPainter oldDelegate) => false;
}
