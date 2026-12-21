import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import 'fingerprint_loader.dart';

/// A cross that draws itself stroke by stroke -- stem first, then the beam --
/// and afterwards keeps breathing softly for as long as something is loading.
class CrossLoader extends StatefulWidget {
  final double size;

  const CrossLoader({super.key, this.size = 96});

  @override
  State<CrossLoader> createState() => _CrossLoaderState();
}

class _CrossLoaderState extends State<CrossLoader>
    with TickerProviderStateMixin {
  // The one-off drawing of the cross.
  late final AnimationController _draw = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1500),
  );

  // The slow glow that continues once the cross is complete.
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );

  @override
  void initState() {
    super.initState();
    _draw.forward().whenComplete(() {
      if (mounted) _breath.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _draw.dispose();
    _breath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnimatedBuilder(
      animation: Listenable.merge([_draw, _breath]),
      builder: (context, _) => CustomPaint(
        size: Size(widget.size, widget.size * 1.25),
        painter: _CrossPainter(
          progress: _draw.value,
          breath: Curves.easeInOut.transform(_breath.value),
          color: colors.ink,
          isDark: Theme.of(context).brightness == Brightness.dark,
        ),
      ),
    );
  }
}

class _CrossPainter extends CustomPainter {
  final double progress; // 0..1 while the cross is being drawn
  final double breath; // 0..1 glow pulse after drawing
  final Color color;
  final bool isDark;

  _CrossPainter({
    required this.progress,
    required this.breath,
    required this.color,
    required this.isDark,
  });

  // Maps the overall progress onto a sub-range, eased.
  static double _phase(double t, double from, double to) =>
      Curves.easeInOutCubic.transform(((t - from) / (to - from)).clamp(0, 1));

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cx = w / 2;
    final top = h * 0.04;
    final bottom = h * 0.96;
    final beamY = h * 0.34;
    final beamHalf = w * 0.30;

    final stem = _phase(progress, 0.0, 0.55);
    final beam = _phase(progress, 0.40, 0.80);
    final glow = _phase(progress, 0.70, 1.0);

    // Soft halo behind the cross.
    final haloAlpha = (isDark ? 0.35 : 0.09) * glow * (0.65 + 0.35 * breath);
    if (haloAlpha > 0) {
      canvas.drawCircle(
        Offset(cx, beamY),
        w * (0.55 + 0.08 * breath),
        Paint()
          ..color = color.withValues(alpha: haloAlpha)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * 0.28),
      );
    }

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = max(2.5, w * 0.045);

    if (stem > 0) {
      canvas.drawLine(
        Offset(cx, top),
        Offset(cx, top + (bottom - top) * stem),
        paint,
      );
    }
    if (beam > 0) {
      // The beam grows outwards from the stem in both directions.
      canvas.drawLine(
        Offset(cx - beamHalf * beam, beamY),
        Offset(cx + beamHalf * beam, beamY),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_CrossPainter old) =>
      old.progress != progress ||
      old.breath != breath ||
      old.color != color ||
      old.isDark != isDark;
}

/// Full-screen start-up screen: the fingerprint drawing itself, with the
/// app name fading in below once the print is nearly complete.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Scaffold(
      backgroundColor: colors.bg,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const FingerprintLoader(height: 230),
            const SizedBox(height: 28),
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 2600),
              curve: const Interval(0.72, 1.0, curve: Curves.easeOutCubic),
              builder: (context, t, child) => Opacity(
                opacity: t,
                child: Transform.translate(
                  offset: Offset(0, (1 - t) * 8),
                  child: child,
                ),
              ),
              child: Text(
                'SCRIPTURE',
                style: GoogleFonts.crimsonPro(
                  color: colors.ink,
                  fontSize: 20,
                  letterSpacing: 6,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
