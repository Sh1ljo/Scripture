import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../services/journal_crypto.dart';
import '../theme/app_theme.dart';

enum PinBeadsPhase {
  /// A straight thread of beads that fill as digits are typed.
  entry,

  /// The thread closes into a ring and turns while the password is checked.
  checking,

  /// The ring comes to rest and sends out one ripple.
  opening,
}

/// The password "dots": beads on a thread, like the novena beads elsewhere in
/// the app.
class PinBeads extends StatefulWidget {
  /// How many digits have been typed.
  final int filled;
  final PinBeadsPhase phase;

  /// Increase it to shake the thread after a wrong password.
  final int rejections;

  /// Called when the opening animation has finished.
  final VoidCallback? onOpened;

  const PinBeads({
    super.key,
    required this.filled,
    this.phase = PinBeadsPhase.entry,
    this.rejections = 0,
    this.onOpened,
  });

  @override
  State<PinBeads> createState() => _PinBeadsState();
}

class _PinBeadsState extends State<PinBeads> with TickerProviderStateMixin {
  late final List<AnimationController> _beads = [
    for (var i = 0; i < JournalCrypto.pinLength; i++)
      AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 260),
        reverseDuration: const Duration(milliseconds: 180),
        value: i < widget.filled ? 1 : 0,
      ),
  ];
  late final _curl = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 520));
  late final _spin = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 2600));
  late final _open = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 460));
  late final _shake = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 440));

  bool get _still => MediaQuery.disableAnimationsOf(context);

  @override
  void didUpdateWidget(PinBeads old) {
    super.didUpdateWidget(old);
    if (widget.filled != old.filled) _fillBeads();
    if (widget.phase != old.phase) _changePhase();
    if (widget.rejections != old.rejections && !_still) {
      _shake.forward(from: 0);
    }
  }

  void _fillBeads() {
    for (var i = 0; i < _beads.length; i++) {
      final full = i < widget.filled;
      if (_still) {
        _beads[i].value = full ? 1 : 0;
      } else if (full) {
        _beads[i].forward();
      } else {
        _beads[i].reverse();
      }
    }
  }

  void _changePhase() {
    switch (widget.phase) {
      case PinBeadsPhase.entry:
        _spin.stop();
        _open.value = 0;
        if (_still) {
          _curl.value = 0;
        } else {
          _curl.reverse();
        }
      case PinBeadsPhase.checking:
        if (_still) return;
        _curl.forward();
        _spin.repeat();
      case PinBeadsPhase.opening:
        _playOpening();
    }
  }

  Future<void> _playOpening() async {
    if (_still) {
      _curl.value = 1;
      _open.value = 1;
      // Not during the build that started this.
      await Future<void>.delayed(Duration.zero);
    } else {
      // The check can finish before the ring has closed.
      await _curl.forward().orCancel.catchError((_) {});
      if (!mounted || widget.phase != PinBeadsPhase.opening) return;
      // Slow down onto the next bead position instead of stopping dead.
      final step = 1 / _beads.length;
      final rest = ((_spin.value / step).floor() + 1) * step;
      _spin.animateTo(math.min(rest, 1),
          duration: _open.duration, curve: Curves.easeOutCubic);
      await _open.forward(from: 0).orCancel.catchError((_) {});
    }
    if (mounted && widget.phase == PinBeadsPhase.opening) {
      widget.onOpened?.call();
    }
  }

  @override
  void dispose() {
    for (final bead in _beads) {
      bead.dispose();
    }
    _curl.dispose();
    _spin.dispose();
    _open.dispose();
    _shake.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation:
            Listenable.merge([..._beads, _curl, _spin, _open, _shake]),
        builder: (context, _) => CustomPaint(
          size: const Size(240, 130),
          painter: _BeadsPainter(
            beads: [
              for (final bead in _beads) Curves.easeOut.transform(bead.value)
            ],
            curl: Curves.easeInOutCubic.transform(_curl.value),
            spin: _spin.value,
            open: _open.value,
            shake: _shake.value,
            colors: colors,
          ),
        ),
      ),
    );
  }
}

class _BeadsPainter extends CustomPainter {
  final List<double> beads; // 0 empty .. 1 full
  final double curl; // 0 straight thread .. 1 closed ring
  final double spin; // turns, 0..1
  final double open; // 0 turning ring .. 1 at rest
  final double shake;
  final AppColors colors;

  _BeadsPainter({
    required this.beads,
    required this.curl,
    required this.spin,
    required this.open,
    required this.shake,
    required this.colors,
  });

  static const _spacing = 34.0;
  static const _beadRadius = 6.0;

  /// The position at [fraction] of the thread. Bending a line of fixed length
  /// by a growing angle turns it into a ring without stretching it.
  Offset _onThread(double fraction) {
    final length = _spacing * beads.length;
    final along = (fraction - 0.5) * length;
    final bend = 2 * math.pi * curl;
    Offset position;
    if (bend < 0.001) {
      position = Offset(along, 0);
    } else {
      final radius = length / bend;
      final ringRadius = length / (2 * math.pi);
      position = Offset(
        radius * math.sin(along / radius),
        -radius * (1 - math.cos(along / radius)) + ringRadius * curl,
      );
      // Settle to the nearest upright position as the thread opens out.
      final turn = (spin > 0.5 ? spin - 1 : spin) * 2 * math.pi;
      final angle = turn * curl;
      position = Offset(
        position.dx * math.cos(angle) - position.dy * math.sin(angle),
        position.dx * math.sin(angle) + position.dy * math.cos(angle),
      );
    }
    return position;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(
      size.width / 2 + math.sin(shake * math.pi * 6) * 9 * (1 - shake),
      size.height / 2,
    );

    final ripple = Curves.easeOut.transform(open);
    if (ripple > 0 && ripple < 1) {
      canvas.drawCircle(
        Offset.zero,
        _spacing * beads.length / (2 * math.pi) + 6 + 18 * ripple,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = .9
          ..color =
              colors.ink.withValues(alpha: .24 * math.sin(math.pi * ripple)),
      );
    }

    // The thread runs from the first bead to the last; its loose ends grow to
    // meet each other as the ring closes.
    final inset = (0.5 / beads.length) * (1 - curl);
    final thread = Path()
      ..addPolygon([
        for (var i = 0; i <= 96; i++)
          _onThread(inset + (1 - 2 * inset) * i / 96),
      ], false);
    canvas.drawPath(
      thread,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = Color.lerp(colors.outline, colors.ink, open)!,
    );

    for (var i = 0; i < beads.length; i++) {
      final center = _onThread((i + .5) / beads.length);
      final fill = beads[i];
      // A bead swells for a moment as its digit lands.
      final radius = _beadRadius * (1 + .35 * math.sin(math.pi * fill));
      canvas.drawCircle(center, radius, Paint()..color = colors.bg);
      if (fill > 0) {
        canvas.drawCircle(center, radius * fill, Paint()..color = colors.ink);
      }
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.3
          ..color = Color.lerp(colors.muted, colors.ink, fill)!,
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BeadsPainter old) => true;
}
