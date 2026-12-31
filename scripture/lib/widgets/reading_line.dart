import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'pen_drawing.dart';

/// How much has been read, as a line drawn by hand over a lighter one.
class ReadingLine extends StatelessWidget {
  /// From 0 to 1.
  final double amount;

  const ReadingLine(this.amount, {super.key});

  @override
  Widget build(BuildContext context) => CustomPaint(
        size: const Size(double.infinity, 8),
        painter: _LinePainter(amount, context.colors),
      );
}

class _LinePainter extends CustomPainter {
  final double amount;
  final AppColors colors;

  _LinePainter(this.amount, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    final pen = HandPen(canvas, colors);
    final middle = size.height / 2;
    final line = [Offset(0, middle), Offset(size.width, middle)];
    pen.line(line, width: 1, alpha: .35, single: true, seed: 3);
    pen.line(line, width: 2.4, amount: amount, accent: true, seed: 3);
  }

  @override
  bool shouldRepaint(_LinePainter old) =>
      old.amount != amount || old.colors != colors;
}
