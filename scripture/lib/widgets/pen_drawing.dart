import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// A drawing made of pen strokes. Coordinates are in [size].
class PenDrawingData {
  final Size size;
  final Duration duration;

  /// The outline that [PenStroke.clipped] strokes and lights stay inside.
  final String? clip;
  final List<PenLight> lights;
  final List<PenStroke> strokes;

  const PenDrawingData({
    required this.size,
    required this.duration,
    required this.lights,
    required this.strokes,
    this.clip,
  });
}

/// A soft glow over the finished lines.
class PenLight {
  final Offset center;
  final double radius, alpha;

  /// When it lights up, as a part of the drawing time.
  final double from;
  final bool clipped;

  const PenLight(this.center, this.radius, this.alpha,
      {required this.from, this.clipped = false});
}

class PenStroke {
  /// SVG path commands M, L, C and Z in absolute coordinates, plus
  /// "O x y radius" for a circle.
  final String path;

  /// When it is drawn, as parts of the drawing time.
  final double from, to;
  final double width, alpha;

  /// Drawn in the accent colour instead of ink.
  final bool accent;

  /// Filled with paper, so it covers what is behind it.
  final bool paper;

  /// Filled with this much of the accent colour.
  final double tint;

  /// Filled with ink instead of outlined.
  final bool solid;
  final bool clipped;

  const PenStroke(
    this.path, {
    required this.from,
    required this.to,
    required this.width,
    required this.alpha,
    this.accent = false,
    this.paper = false,
    this.tint = 0,
    this.solid = false,
    this.clipped = false,
  });
}

/// Draws [data] once, stroke by stroke, as if by hand, and then rests. It waits
/// until its page is the one in front.
class PenDrawing extends StatefulWidget {
  final PenDrawingData data;

  const PenDrawing(this.data, {super.key});

  @override
  State<PenDrawing> createState() => _PenDrawingState();
}

class _PenDrawingState extends State<PenDrawing>
    with SingleTickerProviderStateMixin {
  late final AnimationController _draw;
  late final _Sketch _sketch;

  @override
  void initState() {
    super.initState();
    _draw = AnimationController(vsync: this, duration: widget.data.duration);
    _sketch = _Sketch(widget.data);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _draw.value = 1;
    } else if (_draw.value == 0 &&
        (ModalRoute.of(context)?.isCurrent ?? true)) {
      _draw.forward();
    }
  }

  @override
  void dispose() {
    _draw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: AspectRatio(
        aspectRatio: widget.data.size.aspectRatio,
        child: RepaintBoundary(
          child: CustomPaint(
              painter: _PenPainter(_sketch, _draw, context.colors)),
        ),
      ),
    );
  }
}

class _PenPainter extends CustomPainter {
  final _Sketch sketch;
  final Animation<double> draw;
  final AppColors colors;

  _PenPainter(this.sketch, this.draw, this.colors) : super(repaint: draw);

  double _phase(double from, double to) => Curves.easeInOut
      .transform(((draw.value - from) / (to - from)).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / sketch.data.size.width);
    for (final line in sketch.lines) {
      final stroke = line.stroke;
      final amount = _phase(stroke.from, stroke.to);
      if (amount > 0) {
        _clipped(canvas, stroke.clipped, () => _paintLine(canvas, line, amount));
      }
    }
    for (final light in sketch.data.lights) {
      final amount = _phase(light.from, math.min(1, light.from + .25));
      if (amount > 0) {
        _clipped(
            canvas, light.clipped, () => _paintLight(canvas, light, amount));
      }
    }
  }

  void _clipped(Canvas canvas, bool clipped, VoidCallback paint) {
    final clip = sketch.clip;
    if (!clipped || clip == null) return paint();
    canvas.save();
    canvas.clipPath(clip);
    paint();
    canvas.restore();
  }

  void _paintLine(Canvas canvas, _Line line, double amount) {
    final stroke = line.stroke;
    void fill(Path path, Color color, double alpha) => canvas.drawPath(
        path, Paint()..color = color.withValues(alpha: alpha));

    if (stroke.paper) fill(line.shape, colors.bg, amount);
    if (stroke.tint > 0) {
      fill(line.shape, colors.accent, stroke.tint * amount);
    }
    if (stroke.solid) {
      fill(line.shape, colors.ink, stroke.alpha * amount);
      return;
    }
    final color = stroke.accent ? colors.accent : colors.ink;
    fill(line.firm.upTo(amount), color, stroke.alpha);
    fill(line.faint.upTo(amount), color, stroke.alpha * .42);
  }

  void _paintLight(Canvas canvas, PenLight light, double amount) {
    final area = Rect.fromCircle(center: light.center, radius: light.radius);
    canvas.drawCircle(
      light.center,
      light.radius,
      Paint()
        ..shader = RadialGradient(colors: [
          colors.accent.withValues(alpha: light.alpha * amount),
          colors.accent.withValues(alpha: 0),
        ]).createShader(area),
    );
  }

  @override
  bool shouldRepaint(_PenPainter old) =>
      old.sketch != sketch || old.colors != colors;
}

/// [data] turned into uneven pen marks. A drawing always comes out the same.
class _Sketch {
  final PenDrawingData data;
  late final List<_Line> lines = [
    for (final stroke in data.strokes) _Line(stroke),
  ];
  late final Path? clip = switch (data.clip) {
    final clip? => _polygons(_flatten(clip, _Dice(1))),
    null => null,
  };

  _Sketch(this.data);
}

class _Line {
  final PenStroke stroke;
  late final Path shape;

  /// The stroke itself, and a second light one beside the longer lines, like
  /// the guide lines of a sketch.
  final firm = _Marks(), faint = _Marks();

  _Line(this.stroke) {
    final path = stroke.path;
    final dice = _Dice((path.length * 7919 +
                (stroke.width * 100).round() * 31 +
                path.codeUnitAt(1) * 104729 +
                path.codeUnitAt(3) * 1299) %
            2147483646 +
        1);
    final contours = _flatten(path, dice);
    shape = _polygons(contours);
    if (stroke.solid) return;
    for (final contour in contours) {
      final pieces =
          contour.circle ? [contour.points] : _splitAtCorners(contour.points);
      for (final piece in pieces) {
        firm.add(piece, stroke.width, 1, dice);
        if (_length(piece) > 34 && stroke.alpha > .6) {
          faint.add(piece, stroke.width * .62, 2.1, dice);
        }
      }
    }
  }
}

/// Pen marks of changing width, which can be drawn part of the way.
class _Marks {
  /// The two edges of each mark, point by point.
  final List<(List<Offset>, List<Offset>)> _marks = [];
  int _points = 0;
  late final Path _whole = _partial(_points);

  Path upTo(double amount) =>
      amount >= 1 ? _whole : _partial((_points * amount).round());

  Path _partial(int points) {
    final path = Path();
    var left = points;
    for (final (one, other) in _marks) {
      final count = math.min(left, one.length);
      if (count < 2) break;
      path.addPolygon([
        ...one.take(count),
        ...other.take(count).toList().reversed,
      ], true);
      left -= count;
    }
    return path;
  }

  /// Lets the line wander by up to about [wander], press harder and softer, and
  /// thin out at both ends.
  void add(List<Offset> line, double width, double wander, _Dice dice) {
    final length = _length(line);
    if (length < .3) return;

    var points = [...line];
    if (length > 22) {
      // Long lines run slightly past their corners.
      final reach = math.min(2.2, length * .03);
      final before = (dice.roll() * 1.3 - .25) * reach;
      if (before > 0) {
        points.insert(0, points[0] + _direction(points[1], points[0]) * before);
      }
      final after = (dice.roll() * 1.3 - .25) * reach;
      if (after > 0) {
        final end = points.length - 1;
        points.add(
            points[end] + _direction(points[end - 1], points[end]) * after);
      }
    }
    points = _evenly(points, math.min(1.6, length / 6));

    final shift = wander * math.min(1, length / 60);
    final phases = [for (var i = 0; i < 6; i++) dice.roll() * 2 * math.pi];
    final slow = 48 + 30 * dice.roll();
    final quick = 19 + 9 * dice.roll();
    final tremor = 7 + 3 * dice.roll();
    double wave(double at, double wavelength, int phase) =>
        math.sin(at / wavelength * 2 * math.pi + phases[phase]);

    final one = <Offset>[], other = <Offset>[];
    var at = 0.0;
    for (var i = 0; i < points.length; i++) {
      if (i > 0) at += (points[i] - points[i - 1]).distance;
      final along = _direction(points[math.max(0, i - 1)],
          points[math.min(points.length - 1, i + 1)]);
      final across = Offset(-along.dy, along.dx);
      final off = shift *
          (.75 * wave(at, slow, 0) +
              .2 * wave(at, quick, 1) +
              .05 * wave(at, tremor, 2));
      final pressure = .86 +
          .3 * math.sin(at / slow * 5 + phases[3]) +
          .16 * math.sin(at / quick * 7 + phases[4]);
      final taper = math.min(1, .3 + at / math.min(9, length * .35)) *
          math.min(1, .15 + (length - at) / math.min(14, length * .5));
      final half = math.max(.16, width * pressure * taper * .62);
      one.add(points[i] + across * (off + half));
      other.add(points[i] + across * (off - half));
    }
    _marks.add((one, other));
    _points += one.length;
  }
}

/// Repeatable random numbers from 0 to 1.
class _Dice {
  int _state;

  _Dice(this._state);

  double roll() {
    _state = _state * 16807 % 2147483647;
    return _state / 2147483647;
  }
}

typedef _Contour = ({List<Offset> points, bool circle});

final _command = RegExp(r'([MLCZO])([^MLCZO]*)');
final _number = RegExp(r'-?\d*\.?\d+');

/// The path as straight little steps. Circles come out slightly uneven, with
/// their ends overlapping.
List<_Contour> _flatten(String path, _Dice dice) {
  final contours = <_Contour>[];
  for (final match in _command.allMatches(path)) {
    final n = [
      for (final number in _number.allMatches(match[2]!))
        double.parse(number[0]!),
    ];
    switch (match[1]!) {
      case 'M':
        contours.add((points: [Offset(n[0], n[1])], circle: false));
      case 'L':
        contours.last.points.add(Offset(n[0], n[1]));
      case 'Z':
        contours.last.points.add(contours.last.points.first);
      case 'C':
        final points = contours.last.points;
        final a = points.last;
        final b = Offset(n[0], n[1]);
        final c = Offset(n[2], n[3]);
        final d = Offset(n[4], n[5]);
        for (var i = 1; i <= 14; i++) {
          final t = i / 14, u = 1 - t;
          points.add(a * (u * u * u) +
              b * (3 * u * u * t) +
              c * (3 * u * t * t) +
              d * (t * t * t));
        }
      case 'O':
        final start = dice.roll() * 2 * math.pi;
        final uneven = .12 * dice.roll(), turn = dice.roll() * 6;
        contours.add((
          points: [
            for (var i = 0; i <= 26; i++)
              () {
                final angle = start + i / 26 * 6.75;
                final radius = n[2] *
                    (1 +
                        uneven * math.sin(2 * angle + turn) +
                        .012 * i / 26 * (dice.roll() + 3));
                return Offset(n[0], n[1]) + Offset.fromDirection(angle, radius);
              }(),
          ],
          circle: true,
        ));
    }
  }
  return contours;
}

Path _polygons(List<_Contour> contours) {
  final path = Path();
  for (final contour in contours) {
    path.addPolygon(contour.points, false);
  }
  return path;
}

/// A hand lifts or turns the pen at a corner, so each side is its own mark.
List<List<Offset>> _splitAtCorners(List<Offset> line) {
  final points = [
    for (var i = 0; i < line.length; i++)
      if (i == 0 || (line[i] - line[i - 1]).distance > .05) line[i],
  ];
  final pieces = [
    [points.first],
  ];
  for (var i = 1; i < points.length; i++) {
    pieces.last.add(points[i]);
    if (i == points.length - 1) break;
    final turn = ((points[i + 1] - points[i]).direction -
            (points[i] - points[i - 1]).direction)
        .abs();
    if (math.min(turn, 2 * math.pi - turn) > .75) pieces.add([points[i]]);
  }
  return [
    for (final piece in pieces)
      if (piece.length > 1) piece,
  ];
}

/// The same line with a point every [step].
List<Offset> _evenly(List<Offset> line, double step) {
  final points = [line.first];
  var next = step;
  for (var i = 1; i < line.length; i++) {
    final from = line[i - 1], to = line[i];
    final length = (to - from).distance;
    var at = 0.0;
    while (length - at >= next) {
      at += next;
      points.add(Offset.lerp(from, to, at / length)!);
      next = step;
    }
    next -= length - at;
  }
  return points..add(line.last);
}

double _length(List<Offset> line) {
  var length = 0.0;
  for (var i = 1; i < line.length; i++) {
    length += (line[i] - line[i - 1]).distance;
  }
  return length;
}

Offset _direction(Offset from, Offset to) {
  final step = to - from;
  return step.distance == 0 ? const Offset(1, 0) : step / step.distance;
}
