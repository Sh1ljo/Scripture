import 'dart:math' as math;
import 'package:flutter/material.dart';

/// How the page around a drawing answers it: warm light spreads from [origin]
/// and stays.
class Ambience {
  /// Where the light starts, in pixels from the middle of the drawing.
  final Offset origin;

  /// When the light appears, in seconds.
  final double start;

  const Ambience({required this.origin, required this.start});
}

class AmbiencePainter extends CustomPainter {
  final Ambience ambience;

  /// Seconds since the drawing began.
  final Animation<double> time;
  final Color color;

  /// The longest side of the screen. The painter draws far outside its own
  /// box, over the whole page.
  final double extent;

  AmbiencePainter({
    required this.ambience,
    required this.time,
    required this.color,
    required this.extent,
  }) : super(repaint: time);

  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value - ambience.start;
    if (t <= 0) return;
    final spread = Curves.easeOutCubic.transform(math.min(1, t / 1.8));
    final alpha = .2 * spread;
    final area = Rect.fromCircle(
        center: size.center(ambience.origin),
        radius: extent * (.12 + .58 * spread));
    canvas.drawCircle(
      area.center,
      area.width / 2,
      Paint()
        ..shader = RadialGradient(
          colors: [
            color.withValues(alpha: alpha),
            color.withValues(alpha: alpha * .4),
            color.withValues(alpha: 0),
          ],
          stops: const [0, .4, 1],
        ).createShader(area),
    );
  }

  @override
  bool shouldRepaint(AmbiencePainter old) =>
      old.ambience != ambience ||
      old.time != time ||
      old.color != color ||
      old.extent != extent;
}
