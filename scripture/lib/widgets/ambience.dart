import 'dart:math' as math;
import 'package:flutter/material.dart';

/// How the page around a drawing answers it: warm light spreads from [origin],
/// soft rings travel out through the page, and small motes drift away.
class Ambience {
  /// Where the light starts, in pixels from the middle of the drawing.
  final Offset origin;

  /// When the light appears, in seconds.
  final double start;

  /// Whether the motes rise like embers. Otherwise they float out all around.
  final bool rising;

  const Ambience({
    required this.origin,
    required this.start,
    this.rising = false,
  });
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

  static const _rings = 3;
  static const _ringGap = .5, _ringLife = 2.2;

  /// Fixed random numbers, so every mote keeps its own path between frames.
  static final List<List<double>> _motes = () {
    final random = math.Random(7);
    return [
      for (var i = 0; i < 32; i++)
        [for (var j = 0; j < 5; j++) random.nextDouble()],
    ];
  }();

  @override
  void paint(Canvas canvas, Size size) {
    final t = time.value - ambience.start;
    if (t <= 0) return;
    canvas.save();
    canvas.translate(size.width / 2 + ambience.origin.dx,
        size.height / 2 + ambience.origin.dy);
    _paintGlow(canvas, t);
    _paintRings(canvas, t);
    _paintMotes(canvas, t);
    canvas.restore();
  }

  void _paintGlow(Canvas canvas, double t) {
    final spread = Curves.easeOutCubic.transform(math.min(1, t / 1.8));
    // Once lit, the light breathes a little, like a real flame.
    final alpha = .2 * spread * (1 + .12 * math.sin(t * 3));
    final area = Rect.fromCircle(
        center: Offset.zero, radius: extent * (.12 + .58 * spread));
    canvas.drawCircle(
      Offset.zero,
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

  void _paintRings(Canvas canvas, double t) {
    for (var i = 0; i < _rings; i++) {
      final p = (t - i * _ringGap) / _ringLife;
      if (p <= 0 || p >= 1) continue;
      canvas.drawCircle(
        Offset.zero,
        30 + extent * .6 * Curves.easeOut.transform(p),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.2
          ..color = color.withValues(
              alpha: .3 * math.min(1, p * 6) * (1 - p)),
      );
    }
  }

  void _paintMotes(Canvas canvas, double t) {
    for (final [angle, reach, delay, life, sway] in _motes) {
      final p = (t - delay * 1.4) / (1.6 + life);
      if (p <= 0 || p >= 1) continue;
      final out = Curves.easeOut.transform(p);
      final wave = 7 * math.sin(p * 5 + sway * 2 * math.pi) * p;
      final Offset at;
      if (ambience.rising) {
        at = Offset(
          (angle - .5) * extent * .4 * out + wave,
          -extent * (.12 + .3 * reach) * out,
        );
      } else {
        final distance = 30 + extent * (.1 + .32 * reach) * out;
        final direction = angle * 2 * math.pi;
        at = Offset(
          distance * math.cos(direction) + wave,
          distance * math.sin(direction) - 24 * p,
        );
      }
      canvas.drawCircle(
        at,
        1 + 1.5 * sway,
        Paint()..color = color.withValues(alpha: .6 * math.sin(math.pi * p)),
      );
    }
  }

  @override
  bool shouldRepaint(AmbiencePainter old) =>
      old.ambience != ambience ||
      old.time != time ||
      old.color != color ||
      old.extent != extent;
}
