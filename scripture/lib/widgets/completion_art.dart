import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show setEquals;
import '../theme/app_theme.dart';

enum CompletionMotif { candle, beads, beadsEntrance, cross, book, moon, journal }

class CompletionArt extends StatelessWidget {
  final CompletionMotif motif;
  final Duration duration;
  final bool animate;
  final Set<int> completed;
  final int dayCount;
  final int? freshDay;
  final double width;

  const CompletionArt({
    super.key,
    required this.motif,
    required this.duration,
    this.animate = true,
    this.completed = const {},
    this.dayCount = 9,
    this.freshDay,
    this.width = 148,
  });

  @override
  Widget build(BuildContext context) {
    final motion = animate && !MediaQuery.disableAnimationsOf(context);
    final colors = context.colors;
    return RepaintBoundary(
      child: TweenAnimationBuilder<double>(
        key: ValueKey((motif, freshDay, motion)),
        duration: motion ? duration : Duration.zero,
        tween: Tween(begin: motion ? 0.0 : 1.0, end: 1.0),
        builder: (context, progress, _) => CustomPaint(
          size: Size(width, width * .78),
          painter: _MotifPainter(motif, progress, colors.ink, colors.bg,
              completed, dayCount, freshDay),
        ),
      ),
    );
  }
}

class _MotifPainter extends CustomPainter {
  final CompletionMotif motif;
  final double progress;
  final Color ink, paper;
  final Set<int> completed;
  final int count;
  final int? fresh;
  _MotifPainter(this.motif, this.progress, this.ink, this.paper, this.completed,
      this.count, this.fresh);

  double phase(double a, double b) =>
      Curves.easeInOut.transform(((progress - a) / (b - a)).clamp(0.0, 1.0));
  Paint pen([double width = 1.3]) => Paint()
    ..color = ink
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeJoin = StrokeJoin.round
    ..strokeCap = StrokeCap.round;
  Paint fill(Color color) => Paint()..color = color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(size.width / 132);
    switch (motif) {
      case CompletionMotif.candle:
        drawCandle(canvas);
      case CompletionMotif.moon:
        drawMoon(canvas);
      case CompletionMotif.beads:
      case CompletionMotif.beadsEntrance:
      case CompletionMotif.cross:
        drawBeads(canvas);
      case CompletionMotif.book:
        drawBook(canvas);
      case CompletionMotif.journal:
        drawJournal(canvas);
    }
    canvas.restore();
  }

  /// Strokes [path] as far as [amount] of its length, as if drawn by hand.
  void trace(Canvas canvas, Path path, double amount, Paint paint) {
    if (amount <= 0) return;
    for (final metric in path.computeMetrics()) {
      canvas.drawPath(metric.extractPath(0, metric.length * amount), paint);
    }
  }

  void drawCandle(Canvas canvas) {
    final body = Path()
      ..addRRect(RRect.fromRectAndRadius(
          const Rect.fromLTWH(-10, -3, 20, 46), const Radius.circular(2)));
    trace(canvas, body, phase(0, .4), pen());
    trace(
        canvas,
        Path()
          ..moveTo(-24, 43)
          ..lineTo(24, 43),
        phase(.1, .45),
        pen());
    trace(
        canvas,
        Path()
          ..moveTo(0, -3)
          ..lineTo(0, -9),
        phase(.3, .45),
        pen());
    final light = phase(.38, .85);
    if (light <= 0) return;
    const heart = Offset(0, -21);
    canvas.drawCircle(
      heart,
      30 * light,
      Paint()
        ..shader = RadialGradient(colors: [
          ink.withValues(alpha: .16 * light),
          ink.withValues(alpha: 0),
        ]).createShader(Rect.fromCircle(center: heart, radius: 30)),
    );
    canvas.translate(0, -9);
    // The flame leans a little to each side once, then stands still.
    canvas.skew(.09 * math.sin(phase(.55, 1) * 2 * math.pi), 0);
    canvas.scale(.3 + .7 * light, .12 + .88 * light);
    final flame = Path()
      ..moveTo(0, 0)
      ..cubicTo(-13, -5, -4, -17, 3, -24)
      ..cubicTo(1, -15, 13, -5, 0, 0)
      ..close();
    canvas.drawPath(flame, fill(ink.withValues(alpha: light)));
  }

  void drawMoon(Canvas canvas) {
    final crescent = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: Offset.zero, radius: 25)),
      Path()
        ..addOval(Rect.fromCircle(center: const Offset(12, -9), radius: 22)),
    );
    canvas.drawPath(crescent, fill(ink.withValues(alpha: phase(.45, .85))));
    trace(canvas, crescent, phase(0, .6), pen());

    final ring = Path()
      ..addArc(Rect.fromCircle(center: Offset.zero, radius: 42), -math.pi / 2,
          2 * math.pi);
    trace(canvas, ring, phase(.15, .8),
        pen(.8)..color = ink.withValues(alpha: .35));

    // One ripple closing in on the ring: the noise settling.
    final ripple = phase(.5, 1);
    if (ripple > 0 && ripple < 1) {
      canvas.drawCircle(
        Offset.zero,
        51 - 9 * ripple,
        pen(.8)
          ..color = ink.withValues(alpha: .22 * math.sin(math.pi * ripple)),
      );
    }
  }

  // Pair positions at equal fractions along each outline. The thread and the
  // nine beads use the same positions throughout the transformation.
  static const corners = [
    Offset(0, -43),
    Offset(3, -43),
    Offset(3, -17),
    Offset(27, -17),
    Offset(27, -11),
    Offset(3, -11),
    Offset(3, 41),
    Offset(-3, 41),
    Offset(-3, -11),
    Offset(-27, -11),
    Offset(-27, -17),
    Offset(-3, -17),
    Offset(-3, -43),
    Offset(0, -43)
  ];
  static final distances = _outlineDistances();
  static List<double> _outlineDistances() {
    final lengths = [0.0];
    for (var i = 1; i < corners.length; i++) {
      lengths.add(lengths.last + (corners[i] - corners[i - 1]).distance);
    }
    return lengths;
  }

  static final fractions = (<double>{
    for (int i = 0; i <= 96; i++) i / 96,
    for (final d in distances) d / distances.last
  }.toList()
    ..sort());
  Offset point(double fraction, double fold) {
    final angle = fraction * 2 * math.pi;
    final circle = Offset(37 * math.sin(angle), -37 * math.cos(angle));
    if (fold == 0) return circle;
    final distance = fraction * distances.last;
    var i = 0;
    while (i < corners.length - 2 && distances[i + 1] < distance) {
      i++;
    }
    final end = Offset.lerp(corners[i], corners[i + 1],
        (distance - distances[i]) / (distances[i + 1] - distances[i]))!;
    return Offset.lerp(circle, end, fold)!;
  }

  void drawBeads(Canvas canvas) {
    const sweepEnd = .78;
    final finale = motif == CompletionMotif.cross;
    final entrance = motif == CompletionMotif.beadsEntrance;
    final fold = finale ? phase(.2, .89) : 0.0;
    if (entrance && progress < sweepEnd) {
      if (progress > 0) {
        canvas.drawArc(
          Rect.fromCircle(center: Offset.zero, radius: 37),
          -math.pi / 2,
          2 * math.pi * progress / sweepEnd,
          false,
          pen(),
        );
      }
    } else {
      final thread = Path()
        ..addPolygon([for (final f in fractions) point(f, fold)], true);
      if (finale) {
        canvas.drawPath(thread, fill(ink.withValues(alpha: phase(.70, .95))));
      }
      canvas.drawPath(thread, pen());
    }
    if (entrance) {
      final ripple = phase(.58, 1);
      if (ripple > 0 && ripple < 1) {
        canvas.drawCircle(
          Offset.zero,
          39 + 10 * ripple,
          pen(.85)
            ..color = ink.withValues(alpha: .24 * math.sin(math.pi * ripple)),
        );
      }
    }
    final radius = 4.3 * (finale ? 1 - phase(.58, .93) : 1);
    if (radius <= 0) return;
    for (var i = 1; i <= count; i++) {
      final fraction = (i - 1) / count;
      final center = point(fraction, fold);
      final arrive = fraction * sweepEnd;
      final beadRadius =
          entrance ? radius * phase(arrive, arrive + .19) : radius;
      if (beadRadius <= 0) continue;
      final amount = i == fresh ? phase(0, finale ? .2 : .85) : 1.0;
      canvas.drawCircle(center, beadRadius, fill(paper));
      if (finale || completed.contains(i)) {
        canvas.drawCircle(center, beadRadius * amount, fill(ink));
      }
      canvas.drawCircle(center, beadRadius, pen());
    }
  }

  void drawBook(Canvas canvas) {
    void leaf(double edge, double lift, double offset, {bool lines = false}) {
      canvas.save();
      canvas.translate(0, offset);
      final page = Path()
        ..moveTo(0, -20)
        ..cubicTo(
            edge * .34, -32 - lift, edge * .69, -29 - lift, edge, -24 - lift)
        ..lineTo(edge, 25 - lift)
        ..cubicTo(edge * .66, 19 - lift, edge * .23, 21 - lift, 0, 31)
        ..close();
      canvas.drawPath(page, fill(paper));
      canvas.drawPath(page, pen());
      if (lines) {
        final type = pen(.85)..color = ink.withValues(alpha: .53);
        for (var j = 0; j < 4; j++) {
          final y = -13.0 + j * 7;
          final line = Path()
            ..moveTo(edge * .18, y - 2 - lift * .44)
            ..quadraticBezierTo(edge * .46, y - 8 - lift * .8,
                edge * (j == 3 ? .57 : .8), y - 5 - lift);
          canvas.drawPath(line, type);
        }
      }
      canvas.restore();
    }

    for (final side in [-1.0, 1.0]) {
      leaf(side * 55, 0, 5);
      leaf(side * 53, 0, 2.5);
      leaf(side * 51, 0, 0, lines: true);
    }
    final turn = phase(.04, .65);
    leaf(51 * math.cos(math.pi * turn), 17 * math.sin(math.pi * turn), 0,
        lines: true);
    final placed = phase(.52, .96);
    if (placed > 0) {
      final tip = -25 + 63 * placed;
      final ribbon = Path()
        ..moveTo(27, -26)
        ..lineTo(34, -26)
        ..lineTo(34, tip)
        ..lineTo(30.5, tip - math.min(4, 63 * placed))
        ..lineTo(27, tip)
        ..close();
      canvas.drawPath(ribbon, fill(ink));
    }
  }

  /// A closed notebook that opens to its first page, where a quill writes.
  void drawJournal(Canvas canvas) {
    const width = 42.0, half = 31.0;
    final open = phase(.26, .66);
    // Closed, the notebook is centred; open, its spine is.
    final spine = -width / 2 * (1 - open);

    if (open > 0) {
      for (final offset in [2.5 * math.min(1.0, open * 5), 0.0]) {
        final page = Rect.fromLTRB(
            spine, -half + offset, spine + width + offset, half + offset);
        canvas.drawRect(page, fill(paper));
        canvas.drawRect(page, pen());
      }
    }

    // The cover swings over on its spine; its free edge comes nearer midway.
    final turn = math.cos(math.pi * open);
    final near = 1 + .16 * math.sin(math.pi * open);
    Offset onCover(double across, double y) => Offset(
        spine + width * across * turn, y * (1 + (near - 1) * across));
    final cover = Path()
      ..addPolygon([
        onCover(0, -half),
        onCover(1, -half),
        onCover(1, half),
        onCover(0, half),
      ], true);
    if (open > 0) canvas.drawPath(cover, fill(paper));
    trace(canvas, cover, phase(0, .28), pen());
    if (turn > 0) {
      final cross = phase(.1, .28);
      for (final (from, to) in [
        (onCover(.5, -13), onCover(.5, 13)),
        (onCover(.32, -5), onCover(.68, -5)),
      ]) {
        if (cross > 0) {
          canvas.drawLine(from, Offset.lerp(from, to, cross)!, pen());
        }
      }
    }

    final quill = phase(.5, .62);
    if (quill <= 0) return;
    const rows = 4;
    // The pen spends most of each row writing, the rest moving to the next.
    const writing = .8;
    Offset script(int row, double t) {
      final length = row == rows - 1 ? 17.0 : 29.0;
      final x = length * t;
      return Offset(
        spine + 6.5 + x,
        -17 +
            row * 10 +
            1.7 * math.sin(x * 1.7) * (.6 + .4 * math.sin(x * .45 + row * 2)),
      );
    }

    final at = phase(.56, 1) * rows;
    final row = math.min(at.floor(), rows - 1);
    final within = row == rows - 1 && at >= rows ? 1.0 : at - row;
    for (var i = 0; i <= row; i++) {
      final amount =
          i < row ? 1.0 : (within / writing).clamp(0.0, 1.0).toDouble();
      if (amount <= 0) continue;
      canvas.drawPath(
        Path()
          ..addPolygon(
              [for (var j = 0; j <= 60; j++) script(i, amount * j / 60)], false),
        pen(.85)..color = ink.withValues(alpha: .6),
      );
    }

    final tip = within <= writing || row == rows - 1
        ? script(row, (within / writing).clamp(0.0, 1.0).toDouble())
        : Offset.lerp(script(row, 1), script(row + 1, 0),
            Curves.easeInOut.transform((within - writing) / (1 - writing)))!;
    canvas.save();
    canvas.translate(tip.dx, tip.dy - 5 * (1 - quill));
    final feather = Path()
      ..moveTo(4, -7)
      ..cubicTo(2, -18, 9, -29, 20, -35)
      ..cubicTo(21, -23, 16, -12, 4, -7)
      ..close();
    final line = pen(1.1)..color = ink.withValues(alpha: quill);
    canvas.drawPath(feather, fill(paper.withValues(alpha: quill)));
    canvas.drawPath(feather, line);
    canvas.drawPath(
        Path()
          ..moveTo(0, 0)
          ..lineTo(4, -7)
          ..quadraticBezierTo(8, -18, 15, -27),
        line);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MotifPainter old) =>
      old.progress != progress ||
      old.motif != motif ||
      old.ink != ink ||
      old.paper != paper ||
      old.count != count ||
      old.fresh != fresh ||
      !setEquals(old.completed, completed);
}
