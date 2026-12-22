import 'dart:convert';
import 'dart:math';
import 'dart:ui' show PathMetric;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';

/// The fingerprint mark from the app logo, drawing itself line by line.
///
/// The ridge centerlines are traced from the logo artwork and stored in
/// `assets/fingerprint_paths.json` (outermost first, image pixel
/// coordinates). Every ridge draws along its own length with a staggered
/// start, so the print forms from the outside in and the cross emerges
/// last in the middle. Once complete, a soft halo keeps breathing for as
/// long as something is still loading.
class FingerprintLoader extends StatefulWidget {
  /// Height of the visible mark in logical pixels; the width follows the
  /// artwork's aspect ratio.
  final double height;

  const FingerprintLoader({super.key, this.height = 188});

  @override
  State<FingerprintLoader> createState() => _FingerprintLoaderState();
}

/// One traced ridge. The metrics are precomputed for the ridges still being
/// drawn; finished ridges reuse [path] instead of rebuilding it every frame.
class _Ridge {
  final Path path;
  final List<PathMetric> metrics;

  _Ridge(this.path) : metrics = path.computeMetrics().toList();
}

class _FingerprintLoaderState extends State<FingerprintLoader>
    with TickerProviderStateMixin {
  /// The print is drawn wider than it was traced, to match the app icon. Keep
  /// in step with WIDEN in `_generate_icons.py`.
  static const _widen = 1.3;

  /// How long the whole outside-in drawing takes.
  static const _drawDuration = Duration(milliseconds: 2300);

  late final AnimationController _draw = AnimationController(
    vsync: this,
    duration: _drawDuration,
  );

  /// The slow glow that continues once the print is complete.
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2200),
  );

  List<_Ridge>? _ridges;

  /// Artwork bounding box in image coordinates; the painter fits this box
  /// into the widget, so [FingerprintLoader.height] is the visible height.
  Rect? _bounds;

  /// Ridge thickness in image coordinates (scales with the canvas).
  double _strokeWidth = 12;

  @override
  void initState() {
    super.initState();
    _loadPaths();
  }

  /// Starts once the ridges are loaded, so the first ones are not skipped.
  void _start() {
    if (MediaQuery.disableAnimationsOf(context)) {
      _draw.value = 1;
      return;
    }
    _draw.forward().whenComplete(() {
      if (mounted) _breath.repeat(reverse: true);
    });
  }

  Future<void> _loadPaths() async {
    final raw = await rootBundle.loadString('assets/fingerprint_paths.json');
    final data = json.decode(raw) as Map<String, dynamic>;
    _strokeWidth = (data['strokeWidth'] as num).toDouble();

    var minX = double.infinity;
    var minY = double.infinity;
    var maxX = double.negativeInfinity;
    var maxY = double.negativeInfinity;
    final ridges = <_Ridge>[];

    for (final pts in (data['paths'] as List).cast<List>()) {
      final path = Path();
      for (var i = 0; i < pts.length; i++) {
        final p = (pts[i] as List).cast<num>();
        final x = p[0].toDouble() * _widen;
        final y = p[1].toDouble();
        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
        minX = min(minX, x);
        maxX = max(maxX, x);
        minY = min(minY, y);
        maxY = max(maxY, y);
      }
      ridges.add(_Ridge(path));
    }

    if (!mounted) return;
    setState(() {
      _ridges = ridges;
      _bounds = Rect.fromLTRB(minX, minY, maxX, maxY);
    });
    _start();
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
    final bounds = _bounds;
    // Fallback aspect of the artwork, so the layout does not jump while
    // the JSON is still loading.
    final aspect = bounds == null ? 0.88 : bounds.width / bounds.height;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_draw, _breath]),
        builder: (context, _) => CustomPaint(
          size: Size(widget.height * aspect, widget.height),
          painter: _FingerprintPainter(
            ridges: _ridges,
            bounds: bounds,
            strokeWidth: _strokeWidth,
            progress: _draw.value,
            breath: Curves.easeInOut.transform(_breath.value),
            color: colors.accent,
            isDark: Theme.of(context).brightness == Brightness.dark,
          ),
        ),
      ),
    );
  }
}

class _FingerprintPainter extends CustomPainter {
  final List<_Ridge>? ridges;
  final Rect? bounds;
  final double strokeWidth;
  final double progress; // 0..1 while the print is being drawn
  final double breath; // 0..1 glow pulse after drawing
  final Color color;
  final bool isDark;

  const _FingerprintPainter({
    required this.ridges,
    required this.bounds,
    required this.strokeWidth,
    required this.progress,
    required this.breath,
    required this.color,
    required this.isDark,
  });

  /// Each ridge draws over this share of the timeline; the staggered
  /// starts spread over the remaining share, outermost ridge first.
  static const _portion = 0.38;

  @override
  void paint(Canvas canvas, Size size) {
    final ridgeList = ridges;
    final b = bounds;
    if (ridgeList == null || b == null || ridgeList.isEmpty) return;

    // Soft halo behind the mark once the drawing is well under way. A radial
    // fade looks the same as a blurred disc and costs far less per frame.
    final haloT = ((progress - 0.55) / 0.45).clamp(0.0, 1.0);
    if (haloT > 0) {
      final haloAlpha = (isDark ? 0.30 : 0.07) * haloT * (0.6 + 0.4 * breath);
      final halo = Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: size.height * (0.78 + 0.03 * breath),
      );
      canvas.drawCircle(
        halo.center,
        halo.width / 2,
        Paint()
          ..shader = RadialGradient(
            colors: [
              for (final strength in const [0.93, 0.82, 0.45, 0.13, 0.0])
                color.withValues(alpha: haloAlpha * strength),
            ],
            stops: const [0, 0.27, 0.54, 0.78, 1],
          ).createShader(halo),
      );
    }

    // Fit the artwork bounds into the widget, keeping image coordinates
    // for the paths so the stroke width scales with the canvas.
    final scale = min(size.width / b.width, size.height / b.height);
    canvas.save();
    canvas.translate(
      (size.width - b.width * scale) / 2 - b.left * scale,
      (size.height - b.height * scale) / 2 - b.top * scale,
    );
    canvas.scale(scale);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final n = ridgeList.length;
    for (var i = 0; i < n; i++) {
      final start = n > 1 ? (i / (n - 1)) * (1 - _portion) : 0.0;
      final p = ((progress - start) / _portion).clamp(0.0, 1.0);
      if (p <= 0) continue;
      if (p >= 1) {
        canvas.drawPath(ridgeList[i].path, paint);
        continue;
      }
      final eased = Curves.easeInOut.transform(p);
      for (final metric in ridgeList[i].metrics) {
        canvas.drawPath(metric.extractPath(0, metric.length * eased), paint);
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_FingerprintPainter old) =>
      old.ridges != ridges ||
      old.bounds != bounds ||
      old.strokeWidth != strokeWidth ||
      old.progress != progress ||
      old.breath != breath ||
      old.color != color ||
      old.isDark != isDark;
}
