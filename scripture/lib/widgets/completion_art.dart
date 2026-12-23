import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show setEquals;
import '../theme/app_theme.dart';
import 'pen_drawing.dart';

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
          painter: _MotifPainter(
              motif, progress, colors, completed, dayCount, freshDay),
        ),
      ),
    );
  }
}

class _MotifPainter extends CustomPainter {
  final CompletionMotif motif;
  final double progress;
  final AppColors colors;
  final Set<int> completed;
  final int count;
  final int? fresh;
  _MotifPainter(this.motif, this.progress, this.colors, this.completed,
      this.count, this.fresh);

  late HandPen pen;

  /// Outlines that never change, read once.
  static final _paths = <String, List<List<Offset>>>{};
  static List<List<Offset>> path(String path) =>
      _paths.putIfAbsent(path, () => HandPen.path(path));

  double phase(double a, double b) =>
      Curves.easeInOut.transform(((progress - a) / (b - a)).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    pen = HandPen(canvas, colors, scale: size.width / 132);
    switch (motif) {
      case CompletionMotif.candle:
        drawCandle();
      case CompletionMotif.moon:
        drawMoon();
      case CompletionMotif.beads:
      case CompletionMotif.beadsEntrance:
        drawBeads();
      case CompletionMotif.cross:
        drawCross();
      case CompletionMotif.book:
        drawBook();
      case CompletionMotif.journal:
        drawJournal();
    }
    canvas.restore();
  }

  void drawCandle() {
    final light = phase(.42, .85);
    pen.glow(const Offset(0, -22), 58 * light, .26 * light);

    void draw(String outline, double from, double to, int seed,
        {double width = 1.25, bool single = false}) {
      for (final line in path(outline)) {
        pen.line(line,
            amount: phase(from, to), seed: seed, width: width, single: single);
      }
    }

    draw('M-10 -4C-11 10 -9 28 -10 40', 0, .25, 2);
    draw('M10 -3C11 12 9 26 10 40', .05, .3, 3);
    draw('M-10 -4C-7 -7 7 -7 10 -3C7 0 -7 0 -10 -4', .15, .35, 4, single: true);
    // A drop of wax, then the dish with its handle.
    draw('M-7 -1C-7 5 -7 9 -5 9C-3 9 -4 4 -3 -1', .25, .4, 6,
        width: 1, single: true);
    draw('M-27 38C-26 47 26 47 27 38C24 34 14 34 10 36', .1, .42, 7);
    draw('M-27 38C-24 34 -14 34 -10 36', .1, .3, 8);
    draw('M27 39C36 33 38 45 25 43', .3, .45, 9, width: 1.1);
    pen.hatch(path('M4 0L10 0L10 38L4 38Z').first, -52, 3,
        amount: phase(.3, .6), seed: 8);
    pen.hatch(path('M0 41L26 39C20 46 8 46 0 46Z').first, -30, 2.6,
        amount: phase(.35, .6), seed: 12);
    draw('M0 -5C1 -8 0 -9 0 -11', .3, .42, 13, single: true);
    if (light <= 0) return;

    // The flame leans a little to each side once, then stands still.
    final lean = .09 * math.sin(phase(.55, 1) * 2 * math.pi);
    List<Offset> burning(String outline) => [
          for (final point in path(outline).first)
            Offset(point.dx * (.3 + .7 * light) - point.dy * lean,
                -10 + point.dy * (.12 + .88 * light)),
        ];
    final flame = burning('M0 0C-13 -5 -4 -17 3 -25C1 -15 13 -5 0 0Z');
    pen.fill(flame, colors.accent.withValues(alpha: .2 * light));
    pen.line(flame, accent: true, alpha: light, seed: 14);
    pen.line(burning('M0 -2C-4 -5 -1 -9 1 -12'),
        accent: true, alpha: .7 * light, width: .9, single: true, seed: 15);
    pen.rays(
      const Offset(0, -22),
      9,
      (i) => (
        -180 + i * 22.5,
        i.isEven ? 27 : 29,
        i.isEven ? 36 : 34,
        phase(.62 + i * .015, .8 + i * .02),
      ),
      seed: 30,
    );
  }

  static final _crescent = _crescentOutline();
  static List<Offset> _crescentOutline() {
    // A disc of radius 26 with a disc of radius 22 taken out of it.
    const bite = Offset(12, -9), outer = 26.0, inner = 22.0;
    final apart = bite.distance, toward = bite.direction;
    final along = (apart * apart + outer * outer - inner * inner) / (2 * apart);
    final a = math.acos(along / outer);
    final b = math.acos((along - apart) / inner);
    return [
      for (var i = 0; i <= 44; i++)
        Offset.fromDirection(
            toward + a + i / 44 * (2 * math.pi - 2 * a), outer),
      for (var i = 0; i <= 34; i++)
        bite +
            Offset.fromDirection(
                toward - b - i / 34 * (2 * math.pi - 2 * b), inner),
    ];
  }

  static final _halo = HandPen.circle(Offset.zero, 43, 8);
  static const _stars = [
    (Offset(21, -13), 5.0),
    (Offset(31, 4), 3.0),
    (Offset(15, 2), 2.4),
    (Offset(-52, -26), 3.2),
    (Offset(53, -27), 3.6),
    (Offset(50, 25), 2.6),
  ];

  void drawMoon() {
    final light = phase(.45, 1);
    pen.glow(Offset.zero, 60 * light, .26 * light);
    pen.fill(_crescent, colors.accent.withValues(alpha: .14 * light));
    pen.line(_crescent, amount: phase(0, .55), width: 1.35, seed: 4);
    pen.hatch(_crescent, -52, 2.5,
        amount: phase(.4, .85), alpha: .6, width: .95, seed: 5);
    pen.hatch(_crescent.sublist(8, 30), 30, 3.4,
        amount: phase(.6, .95), alpha: .45, seed: 6);
    pen.line(_halo,
        amount: phase(.15, .8), alpha: .4, width: .9, single: true, seed: 9);

    for (final (i, (star, reach)) in _stars.indexed) {
      for (final arm in [Offset(reach, 0), Offset(0, reach * 1.3)]) {
        pen.line([star - arm, star + arm],
            amount: phase(.5 + i * .06, .68 + i * .06),
            alpha: .75,
            width: 1,
            accent: i == 0,
            single: true,
            seed: 50 + i);
      }
    }

    final cloud = path('M-56 34C-54 27 -45 27 -42 31C-39 23 -26 24 -24 31'
            'C-19 28 -12 30 -11 35C-24 37 -44 37 -56 34Z')
        .first;
    pen.fill(cloud, colors.bg.withValues(alpha: phase(.45, .7)));
    pen.line(cloud, amount: phase(.45, .8), alpha: .85, width: 1.1, seed: 60);
    pen.hatch(path('M-46 32L-16 32L-13 35L-50 35Z').first, -30, 2.8,
        amount: phase(.7, .95), alpha: .45, seed: 61);
  }

  static Offset onRing(double fraction) =>
      Offset.fromDirection((fraction - .25) * 2 * math.pi, 37);
  static final _ring = [for (var i = 0; i <= 96; i++) onRing(i / 96)];
  static final _bead = HandPen.circle(Offset.zero, 4.9, 3);

  /// One bead, [filled] with ink as far as that goes. It is always drawn the
  /// same size, so its shading holds still while it grows or shrinks.
  void bead(Offset center, int number, double size, double filled) {
    if (size <= 0) return;
    final canvas = pen.canvas;
    canvas.save();
    canvas.translate(center.dx * pen.scale, center.dy * pen.scale);
    canvas.rotate(number * 1.3);
    canvas.scale(size);
    pen.fill(_bead, colors.bg);
    if (filled > 0) {
      pen.fill(_bead, colors.ink.withValues(alpha: .2 * filled));
      pen.hatch(_bead, -48, 1.25,
          amount: filled, alpha: .95, width: 1.25, seed: 40 + number);
      pen.hatch(_bead, 40, 2,
          amount: filled, alpha: .6, width: 1, seed: 60 + number);
    }
    pen.line(_bead, width: 1.15, single: true, seed: 20 + number);
    canvas.restore();
  }

  void drawBeads() {
    final entrance = motif == CompletionMotif.beadsEntrance;
    pen.line(_ring,
        amount: entrance ? (progress / .8).clamp(0.0, 1.0).toDouble() : 1,
        width: 1.05,
        seed: 11);
    for (var i = 1; i <= count; i++) {
      final fraction = (i - 1) / count;
      final arrive = fraction * .78;
      bead(
        onRing(fraction),
        i,
        entrance ? phase(arrive, arrive + .19) : 1,
        !completed.contains(i)
            ? 0
            : i == fresh
                ? phase(0, .8)
                : 1,
      );
    }

    final cross = entrance ? phase(.55, 1) : 1.0;
    pen.line(const [Offset(0, -9), Offset(0, 11)],
        amount: cross, alpha: .8, width: 1.3, seed: 91);
    pen.line(const [Offset(-6, -2), Offset(6, -2)],
        amount: cross, alpha: .8, width: 1.3, seed: 92);

    // The new bead catches the light.
    if (fresh case final day? when completed.contains(day)) {
      final center = onRing((day - 1) / count);
      final light = phase(.5, .95);
      pen.glow(center, 20 * light, .3 * light);
      pen.rays(
        center,
        5,
        (i) => (
          center.direction * 180 / math.pi + (i - 2) * 24,
          9,
          i.isEven ? 15 : 13,
          phase(.6 + i * .03, .85 + i * .03),
        ),
        seed: 80,
      );
    }
  }

  // Pair positions at equal fractions along each outline. The thread and the
  // beads use the same positions throughout the transformation.
  static const corners = [
    Offset(0, -43),
    Offset(4, -43),
    Offset(4, -17),
    Offset(29, -17),
    Offset(29, -11),
    Offset(4, -11),
    Offset(4, 41),
    Offset(-4, 41),
    Offset(-4, -11),
    Offset(-29, -11),
    Offset(-29, -17),
    Offset(-4, -17),
    Offset(-4, -43),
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

  /// A point on the ring of beads, [fold] of the way to the cross.
  Offset point(double fraction, double fold) {
    final distance = fraction * distances.last;
    var i = 0;
    while (i < corners.length - 2 && distances[i + 1] < distance) {
      i++;
    }
    final end = Offset.lerp(corners[i], corners[i + 1],
        (distance - distances[i]) / (distances[i + 1] - distances[i]))!;
    return Offset.lerp(onRing(fraction), end, fold)!;
  }

  void drawCross() {
    const middle = Offset(0, -14);
    final fold = phase(.2, .68);
    final light = phase(.65, 1);
    pen.glow(middle, 62 * light, .24 * light);

    final outline = [for (final f in fractions) point(f, fold)];
    pen.fill(outline, colors.bg);
    pen.line(outline, width: 1.15, corners: fold == 1, seed: 11);
    pen.hatch(outline, -50, 1.7,
        amount: phase(.68, .88), alpha: .85, width: 1.05, seed: 21);
    pen.hatch(outline, 42, 3, amount: phase(.76, .95), alpha: .6, seed: 22);

    for (var i = 1; i <= count; i++) {
      bead(point((i - 1) / count, fold), i, 1 - phase(.45, .68),
          i == fresh ? phase(0, .2) : 1);
    }
    // Not straight down, where the cross stands.
    pen.rays(
      middle,
      11,
      (i) => (
        -218 + i * 25.6,
        i.isEven ? 33 : 36,
        i.isEven ? 44 : 42,
        phase(.72 + i * .008, .88 + i * .008),
      ),
      seed: 100,
    );
    pen.line(path('M-24 43C-12 39 10 39 25 43').first,
        amount: phase(.6, .85), seed: 31);
    for (final (i, blade)
        in path('M-15 42L-17 37M-13 42L-12 36M14 42L13 37M17 42L20 37')
            .indexed) {
      pen.line(blade,
          amount: phase(.75, .95),
          alpha: .7,
          width: .9,
          single: true,
          seed: 32 + i);
    }
  }

  void drawBook() {
    final light = phase(.55, 1);
    pen.glow(const Offset(0, -8), 66 * light, .16 * light);

    void leaf(double edge, double lift, double offset, int seed,
        {bool lines = false}) {
      Offset at(double across, double y, [double lifted = 1]) =>
          Offset(edge * across, y - lift * lifted + offset);
      final page = [
        ...HandPen.curve(at(0, -20, 0), at(.34, -32), at(.69, -29), at(1, -24)),
        ...HandPen.curve(at(1, 25), at(.66, 19), at(.23, 21), at(0, 31, 0)),
        at(0, -20, 0),
      ];
      pen.fill(page, colors.bg);
      pen.line(page, width: 1.15, single: !lines, seed: seed);
      if (!lines) return;
      for (var i = 0; i < 5; i++) {
        final y = -14.0 + i * 7;
        pen.line(
          HandPen.curve(at(.2, y - 2, .44), at(.4, y - 7, .7),
              at(.6, y - 7, .9), at(i == 4 ? .55 : .84, y - 4.5)),
          width: .85,
          alpha: .55,
          single: true,
          seed: seed + 50 + i,
        );
      }
      // The fold is in shadow.
      pen.hatch(
          [at(0, -19, 0), at(.13, -24, .2), at(.1, 24, .2), at(0, 30, 0)],
          edge > 0 ? -35 : 35,
          2.8,
          alpha: .45,
          seed: seed + 9);
    }

    for (final (i, side) in [-1.0, 1.0].indexed) {
      leaf(side * 55, 0, 5, 4 + i);
      leaf(side * 53, 0, 2.5, 7 + i);
      leaf(side * 51, 0, 0, 10 + i, lines: true);
    }
    final turn = phase(.04, .65);
    if (turn < 1) {
      leaf(51 * math.cos(math.pi * turn), 17 * math.sin(math.pi * turn), 0, 15,
          lines: true);
    }
    pen.line(path('M-60 37C-30 33 -12 37 0 38C14 37 32 33 60 37').first,
        width: 1.2, seed: 16);
    pen.hatch(path('M-50 38L50 38L38 43L-38 43Z').first, -14, 2.4,
        alpha: .45, seed: 17);

    final placed = phase(.52, .96);
    if (placed <= 0) return;
    final tip = -26 + 62 * placed;
    final ribbon = [
      const Offset(28, -27),
      const Offset(34, -27),
      Offset(34.5, tip),
      Offset(31, tip - 4 * placed),
      Offset(27.6, tip),
      const Offset(28, -27),
    ];
    pen.fill(ribbon, colors.bg);
    pen.fill(ribbon, colors.accent.withValues(alpha: .28));
    pen.line(ribbon, accent: true, width: 1.1, single: true, seed: 18);
    pen.hatch(ribbon, -50, 2.4, accent: true, alpha: .7, seed: 19);
  }

  /// A closed notebook that opens to its first page, where a quill writes.
  void drawJournal() {
    const width = 42.0, half = 31.0;
    final open = phase(.26, .66);
    // Closed, the notebook is centred; open, its spine is.
    final spine = -width / 2 * (1 - open);
    final light = phase(.4, 1);
    pen.glow(Offset.zero, 66 * light, .18 * light);

    if (open > 0) {
      for (final (i, offset) in [2.5 * math.min(1.0, open * 5), 0.0].indexed) {
        final page = [
          Offset(spine, -half + offset),
          Offset(spine + width + offset, -half + offset),
          Offset(spine + width + offset, half + offset),
          Offset(spine, half + offset),
          Offset(spine, -half + offset),
        ];
        pen.fill(page, colors.bg);
        pen.line(page, width: 1.15, single: true, seed: 3 + i);
      }
    }

    // The cover swings over on its spine; its free edge comes nearer midway.
    final turn = math.cos(math.pi * open);
    final near = 1 + .16 * math.sin(math.pi * open);
    Offset onCover(double across, double y) => Offset(
        spine + width * across * turn, y * (1 + (near - 1) * across));
    final cover = [
      onCover(0, -half),
      onCover(1, -half),
      onCover(1, half),
      onCover(0, half),
      onCover(0, -half),
    ];
    if (open > 0) pen.fill(cover, colors.bg);
    pen.line(cover, amount: phase(0, .28), width: 1.35, seed: 6);
    if (turn > 0) {
      final cross = phase(.1, .28);
      pen.line([onCover(.5, -13), onCover(.5, 13)],
          amount: cross, accent: true, width: 1.4, seed: 7);
      pen.line([onCover(.32, -5), onCover(.68, -5)],
          amount: cross, accent: true, width: 1.4, seed: 8);
      pen.hatch([
        onCover(.02, -half + 1),
        onCover(.13, -half + 1),
        onCover(.13, half - 1),
        onCover(.02, half - 1),
      ], -40, 2.8, amount: cross, seed: 9);
    } else {
      pen.hatch([
        onCover(.55, half - 1),
        onCover(.98, half - 20),
        onCover(.98, half - 1),
      ], -40, 3, alpha: .42, seed: 10);
      pen.hatch([
        onCover(.02, -half + 2),
        onCover(.12, -half + 2),
        onCover(.1, half - 2),
        onCover(.02, half - 2),
      ], 35, 3, alpha: .45, seed: 12);
    }
    pen.hatch([
      Offset(spine + .5, -half + 1),
      Offset(spine + width * .1, -half + 1),
      Offset(spine + width * .08, half - 1),
      Offset(spine + .5, half - 1),
    ], -35, 3, alpha: .42 * open, seed: 13);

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

    final canvas = pen.canvas;
    final at = phase(.56, 1) * rows;
    final row = math.min(at.floor(), rows - 1);
    final within = row == rows - 1 && at >= rows ? 1.0 : at - row;
    for (var i = 0; i <= row; i++) {
      final amount =
          i < row ? 1.0 : (within / writing).clamp(0.0, 1.0).toDouble();
      if (amount <= 0) continue;
      canvas.drawPath(
        Path()
          ..addPolygon([
            for (var j = 0; j <= 60; j++) script(i, amount * j / 60) * pen.scale
          ], false),
        Paint()
          ..color = colors.ink.withValues(alpha: .7)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.25
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round,
      );
    }

    final tip = within <= writing || row == rows - 1
        ? script(row, (within / writing).clamp(0.0, 1.0).toDouble())
        : Offset.lerp(script(row, 1), script(row + 1, 0),
            Curves.easeInOut.transform((within - writing) / (1 - writing)))!;
    canvas.save();
    canvas.translate(
        tip.dx * pen.scale, (tip.dy - 5 * (1 - quill)) * pen.scale);
    final feather = path('M4 -7C1 -18 8 -30 21 -37C23 -24 17 -12 4 -7Z').first;
    pen.fill(feather, colors.bg.withValues(alpha: quill));
    pen.line(feather, alpha: quill, width: 1.15, seed: 14);
    pen.line(path('M0 0L4 -7C8 -18 13 -25 19 -33').first,
        alpha: quill, width: 1.1, single: true, seed: 15);
    for (final (i, barb) in path('M6 -11L4 -17M8 -16L7 -23M11 -21L11 -28'
            'M7 -12L13 -14M10 -17L17 -20M13 -23L19 -26')
        .indexed) {
      pen.line(barb,
          alpha: .55 * quill, width: .8, single: true, seed: 16 + i);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MotifPainter old) =>
      old.progress != progress ||
      old.motif != motif ||
      old.colors != colors ||
      old.count != count ||
      old.fresh != fresh ||
      !setEquals(old.completed, completed);
}
