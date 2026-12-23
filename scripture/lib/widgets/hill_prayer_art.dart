import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'pen_drawing.dart';
import 'pen_drawings.dart';

/// Jesus praying on a hill at night. The pen drawing makes itself once; after
/// that only the light and the stars keep moving, slowly.
class HillPrayerArt extends StatefulWidget {
  final double width;

  const HillPrayerArt({super.key, required this.width});

  static double heightFor(double width) => width / hillPrayer.size.aspectRatio;

  @override
  State<HillPrayerArt> createState() => _HillPrayerArtState();
}

class _HillPrayerArtState extends State<HillPrayerArt>
    with TickerProviderStateMixin {
  late final AnimationController _appear;
  late final AnimationController _breathe;

  @override
  void initState() {
    super.initState();
    _appear = AnimationController(vsync: this, duration: hillPrayer.duration);
    _breathe =
        AnimationController(vsync: this, duration: const Duration(seconds: 9));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _breathe.stop();
      _appear.value = 1;
    } else if (!_breathe.isAnimating) {
      _appear.forward();
      _breathe.repeat();
    }
  }

  @override
  void dispose() {
    _appear.dispose();
    _breathe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: HillPrayerArt.heightFor(widget.width),
      child: Stack(
        fit: StackFit.expand,
        children: [
          RepaintBoundary(
            child: CustomPaint(
                painter: _SkyPainter(_appear, _breathe, context.colors)),
          ),
          const PenDrawing(hillPrayer),
        ],
      ),
    );
  }
}

class _SkyPainter extends CustomPainter {
  final Animation<double> appear, breathe;
  final AppColors colors;

  _SkyPainter(this.appear, this.breathe, this.colors)
      : super(repaint: Listenable.merge([appear, breathe]));

  static const _moon = Offset(292, 62);
  static const _stars = [
    Offset(38, 58), Offset(84, 24), Offset(72, 112), Offset(128, 70), //
    Offset(214, 84), Offset(238, 40), Offset(262, 132), Offset(330, 118),
    Offset(352, 30), Offset(318, 168),
  ];

  double _phase(double from, double to) => Curves.easeInOut
      .transform(((appear.value - from) / (to - from)).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / hillPrayer.size.width);
    final turn = breathe.value * 2 * math.pi;

    final light = _phase(.45, 1);
    if (light > 0) {
      final area = Rect.fromCircle(
          center: _moon, radius: 150 + 70 * light + 8 * math.sin(turn));
      final alpha = .22 * light * (1 + .15 * math.sin(turn));
      canvas.drawCircle(
        _moon,
        area.width / 2,
        Paint()
          ..shader = RadialGradient(colors: [
            colors.accent.withValues(alpha: alpha),
            colors.accent.withValues(alpha: 0),
          ]).createShader(area),
      );
    }

    final stars = _phase(.3, .8);
    for (final (i, star) in _stars.indexed) {
      // Whole turns, so the loop has no seam.
      final twinkle = .5 + .5 * math.sin(turn * (1 + i % 3) + i * 1.7);
      final paint = Paint()
        ..strokeWidth = .8
        ..strokeCap = StrokeCap.round
        ..color = colors.ink.withValues(alpha: stars * (.2 + .45 * twinkle));
      if (i % 4 == 1) {
        canvas.drawLine(star - const Offset(3, 0), star + const Offset(3, 0),
            paint);
        canvas.drawLine(star - const Offset(0, 3.6),
            star + const Offset(0, 3.6), paint);
      } else {
        canvas.drawCircle(star, .8 + .3 * (i % 3), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_SkyPainter old) => old.colors != colors;
}
