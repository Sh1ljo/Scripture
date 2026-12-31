import 'dart:ui';
import '../pen_drawing.dart';

/// A body without its head, and where the head goes.
class PenBody {
  final List<PenStroke> strokes;

  /// The middle of the head.
  final Offset neck;

  /// How far the head leans forward with this body, in degrees.
  final double nod;

  const PenBody(this.strokes, this.neck, {this.nod = 0});
}

/// [body] with [head] on it. [turn] leans the whole person clockwise; [nod]
/// only the head, and always forward.
List<PenFigure> person(
  PenBody body,
  List<PenStroke> head,
  double x,
  double y, {
  double scale = 1,
  bool flip = false,
  double turn = 0,
  double nod = 0,
  PenMotion? motion,
}) {
  final figure = PenFigure(
    body.strokes,
    x: x,
    y: y,
    scale: scale,
    flip: flip,
    turn: turn,
    motion: motion,
  );
  final neck = figure.place(body.neck);
  final forward = body.nod + nod;
  return [
    figure,
    PenFigure(
      head,
      x: neck.dx,
      y: neck.dy,
      scale: scale,
      flip: flip,
      turn: turn + (flip ? -forward : forward),
      motion: motion,
    ),
  ];
}

/// Strokes that belong to one picture only.
PenFigure sketch(List<PenStroke> strokes, {PenMotion? motion}) =>
    PenFigure(strokes, motion: motion);

/// A light that breathes calmly.
PenLight glow(
  double x,
  double y,
  double radius,
  double alpha, {
  double from = .4,
  int turns = 3,
  double phase = 0,
  double fade = .18,
}) =>
    PenLight(
      Offset(x, y),
      radius,
      alpha,
      from: from,
      motion: PenMotion(turns: turns, phase: phase, fade: fade),
    );

/// A picture of the usual size.
PenDrawingData scene(List<PenLight> lights, List<PenFigure> figures) =>
    PenDrawingData(
      size: const Size(360, 344),
      duration: const Duration(milliseconds: 5600),
      lights: lights,
      figures: figures,
    );

const twinkle = PenMotion(turns: 3, fade: .6);
const twinkle2 = PenMotion(turns: 2, phase: .4, fade: .6);
const pulse = PenMotion(turns: 3, fade: .45);

/// Leans a little to each side around ([x], [y]), like leaves in the wind.
PenMotion sways(double x, double y, [double degrees = 1.2]) =>
    PenMotion(turns: 2, sway: degrees, x: x, y: y);

/// The same, but quick, like a flame.
PenMotion flickers(double x, double y) =>
    PenMotion(turns: 7, sway: 2.4, x: x, y: y);
