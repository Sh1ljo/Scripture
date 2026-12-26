import 'package:flutter/material.dart';
import 'pen_drawing.dart';

/// A box outlined with the pen that makes the app's drawings. The colour and
/// width come from [side].
class SketchBorder extends OutlinedBorder {
  /// Boxes with another seed are uneven in another way.
  final int seed;

  /// Adds a hatched shadow below and to the right.
  final bool shadow;

  const SketchBorder({super.side, this.seed = 1, this.shadow = false});

  @override
  SketchBorder copyWith({BorderSide? side}) =>
      SketchBorder(side: side ?? this.side, seed: seed, shadow: shadow);

  @override
  SketchBorder scale(double t) => copyWith(side: side.scale(t));

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      PenBox(rect.size, side.width, seed).area.shift(rect.topLeft);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none || rect.isEmpty) return;
    final box = PenBox(rect.size, side.width, seed);
    void draw(Path path, double alpha) => canvas.drawPath(
        path,
        Paint()
          ..color = side.color.withValues(alpha: side.color.a * alpha));

    canvas.save();
    canvas.translate(rect.left, rect.top);
    if (shadow) draw(box.shadow, .5);
    draw(box.firm, 1);
    draw(box.faint, .4);
    canvas.restore();
  }

  @override
  bool operator ==(Object other) =>
      other is SketchBorder &&
      other.side == side &&
      other.seed == seed &&
      other.shadow == shadow;

  @override
  int get hashCode => Object.hash(side, seed, shadow);
}
