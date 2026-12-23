import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Jesus praying on a hill at night, in a few pen lines. The drawing makes
/// itself once; after that only the light and the stars keep moving, slowly.
class HillPrayerArt extends StatefulWidget {
  final double width;

  const HillPrayerArt({super.key, required this.width});

  static double heightFor(double width) =>
      width * _designHeight / _designWidth;

  static const _designWidth = 390.0, _designHeight = 290.0;

  @override
  State<HillPrayerArt> createState() => _HillPrayerArtState();
}

class _HillPrayerArtState extends State<HillPrayerArt>
    with TickerProviderStateMixin {
  late final AnimationController _draw;
  late final AnimationController _breathe;

  @override
  void initState() {
    super.initState();
    _draw = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 3600));
    _breathe =
        AnimationController(vsync: this, duration: const Duration(seconds: 9));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _breathe.stop();
      _draw.value = 1;
    } else if (!_breathe.isAnimating) {
      _draw.forward();
      _breathe.repeat();
    }
  }

  @override
  void dispose() {
    _draw.dispose();
    _breathe.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final size = Size(widget.width, HillPrayerArt.heightFor(widget.width));
    return ExcludeSemantics(
      child: Stack(children: [
        RepaintBoundary(
          child: CustomPaint(
              size: size, painter: _SkyPainter(_draw, _breathe, colors)),
        ),
        RepaintBoundary(
          child: CustomPaint(size: size, painter: _LinesPainter(_draw, colors)),
        ),
      ]),
    );
  }
}

/// The part of [draw] from [from] to [to], as 0..1.
double _phase(Animation<double> draw, double from, double to) =>
    Curves.easeInOut
        .transform(((draw.value - from) / (to - from)).clamp(0.0, 1.0));

class _SkyPainter extends CustomPainter {
  final Animation<double> draw, breathe;
  final AppColors colors;

  _SkyPainter(this.draw, this.breathe, this.colors)
      : super(repaint: Listenable.merge([draw, breathe]));

  static const _moon = Offset(292, 62);
  static const _stars = [
    (38.0, 58.0), (84.0, 24.0), (72.0, 112.0), (128.0, 70.0), //
    (176.0, 30.0), (214.0, 84.0), (238.0, 40.0), (262.0, 132.0), //
    (330.0, 118.0), (352.0, 30.0), (368.0, 84.0), (318.0, 168.0),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / HillPrayerArt._designWidth);
    final turn = breathe.value * 2 * math.pi;

    final light = _phase(draw, .45, 1);
    if (light > 0) {
      final area = Rect.fromCircle(
          center: _moon, radius: (150 + 70 * light) + 8 * math.sin(turn));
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

    final stars = _phase(draw, .3, .8);
    for (final (i, (x, y)) in _stars.indexed) {
      // Whole turns, so the loop has no seam.
      final twinkle = .5 + .5 * math.sin(turn * (1 + i % 3) + i * 1.7);
      canvas.drawCircle(
        Offset(x, y),
        .8 + .3 * (i % 3),
        Paint()
          ..color =
              colors.ink.withValues(alpha: stars * (.15 + .4 * twinkle)),
      );
    }
  }

  @override
  bool shouldRepaint(_SkyPainter old) => old.colors != colors;
}

class _LinesPainter extends CustomPainter {
  final Animation<double> draw;
  final AppColors colors;

  _LinesPainter(this.draw, this.colors) : super(repaint: draw);

  /// Each stroke is a starting point followed by curves of six numbers.
  static List<Path> _strokes(List<List<double>> strokes) => [
        for (final s in strokes)
          () {
            final path = Path()..moveTo(s[0], s[1]);
            for (var i = 2; i < s.length; i += 6) {
              path.cubicTo(
                  s[i], s[i + 1], s[i + 2], s[i + 3], s[i + 4], s[i + 5]);
            }
            return path;
          }(),
      ];

  static final _hill = _strokes([
    [
      0, 268, 50, 262, 85, 236, 140, 232, 200, 228, 240, 250, 290, 262, //
      330, 271, 360, 272, 390, 270,
    ],
  ]);
  static final _farHills = _strokes([
    [0, 236, 30, 222, 52, 220, 78, 232],
    [232, 240, 262, 218, 300, 206, 334, 214, 356, 219, 374, 226, 390, 224],
  ]);
  static final _trunk = _strokes([
    [60, 254, 62, 240, 54, 232, 58, 218, 60, 210, 54, 204, 48, 198],
    [72, 251, 69, 240, 70, 230, 70, 220, 71, 210, 80, 204, 86, 198],
    [62, 212, 64, 206, 66, 202, 67, 196],
  ]);
  static final _leaves = _strokes([
    [
      28, 200, 14, 196, 16, 180, 30, 180, 28, 166, 46, 158, 56, 166, //
      62, 152, 84, 154, 86, 168, 100, 164, 112, 178, 102, 188, //
      110, 198, 96, 206, 86, 199, 78, 206, 66, 204, 62, 198, //
      52, 206, 36, 208, 28, 200,
    ],
    [40, 190, 46, 184, 54, 184, 58, 188],
    [70, 180, 76, 174, 84, 176, 88, 182],
  ]);

  // The figure kneels on y = 0 and faces the light.
  static final _head = _strokes([
    [
      -.1, -99.6, -7.9, -99.2, -12, -92.4, -10.8, -84.8, //
      -11.8, -77.8, -15, -76, -16, -68, -12, -65, -7, -66, -3, -69,
    ],
    [1.4, -85, 2, -80.8, 1.2, -75.4, 0, -71.7],
    [
      -.1, -99.6, 4.8, -101.2, 9.6, -98.5, 10.7, -94.3, //
      11, -92.7, 14, -90.5, 14.2, -89.2, 13.9, -88.3, 12.6, -88.1, //
      12.8, -86.8, 14.5, -84.5, 17, -79.7, 15.3, -74.2, //
      11.1, -73.5, 7.1, -76.3, 3.9, -80.2,
    ],
  ]);
  static final _robe = _strokes([
    [
      -15, -68, -22, -60, -22, -46, -23, -36, -24, -24, -34, -20, //
      -44, -15, -54, -11, -62, -8, -66, -1,
    ],
    [8, -73, 9, -70, 11, -68, 13, -66],
    [15, -43, 22, -34, 29, -18, 28, -6, 28, -3, 26, -1, 24, 0],
  ]);
  static final _arms = _strokes([
    [-3, -64, -5, -53, -1, -43, 7, -41, 14, -41, 20, -48, 25, -55],
    [13, -66, 16, -65, 19, -65, 22, -66],
    [22, -66, 25, -63, 26, -59, 25, -55],
    [24, -65, 28, -70, 32, -76, 36, -80, 38, -75, 34, -64, 26, -58],
    [27, -63, 30, -67, 33, -72, 36, -80],
  ]);
  static final _folds = _strokes([
    [-10, -44, -11, -30, -24, -18, -40, -8],
    [2, -39, 6, -28, 2, -12, -10, -2],
    [12, -40, 18, -28, 20, -14, 16, -3],
    [-14, -56, -12, -50, -9, -46, -4, -43],
  ]);
  static final _moon = [
    Path()..addOval(Rect.fromCircle(center: const Offset(292, 62), radius: 17)),
  ];
  static final _halo = [
    Path()..addOval(Rect.fromCircle(center: const Offset(5, -88), radius: 19)),
  ];

  /// Strokes [paths] as if by hand while [draw] goes from [from] to [to].
  void _trace(Canvas canvas, List<Path> paths, double from, double to,
      Color color, double alpha, double width) {
    final amount = _phase(draw, from, to);
    if (amount <= 0) return;
    final pen = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color.withValues(alpha: alpha);
    for (final path in paths) {
      if (amount == 1) {
        canvas.drawPath(path, pen);
        continue;
      }
      for (final metric in path.computeMetrics()) {
        canvas.drawPath(metric.extractPath(0, metric.length * amount), pen);
      }
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    final ink = colors.ink, accent = colors.accent;
    canvas.scale(size.width / HillPrayerArt._designWidth);
    _trace(canvas, _farHills, .05, .4, ink, .25, 1);
    _trace(canvas, _hill, 0, .4, ink, .7, 1.3);
    _trace(canvas, _trunk, .2, .45, ink, .45, 1.1);
    _trace(canvas, _leaves, .3, .65, ink, .45, 1.1);
    _trace(canvas, _moon, .45, .8, accent, 1, 1.2);
    canvas.translate(165, 232);
    canvas.scale(1.12);
    _trace(canvas, _head, .35, .7, ink, .9, 1.2);
    _trace(canvas, _robe, .45, .85, ink, .9, 1.2);
    _trace(canvas, _arms, .6, .92, ink, .9, 1.2);
    _trace(canvas, _folds, .75, 1, ink, .45, .9);
    _trace(canvas, _halo, .75, 1, accent, .7, .9);
  }

  @override
  bool shouldRepaint(_LinesPainter old) => old.colors != colors;
}
