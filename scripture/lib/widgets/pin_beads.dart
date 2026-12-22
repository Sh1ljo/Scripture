import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../services/journal_crypto.dart';
import '../theme/app_theme.dart';

enum PinBeadsPhase {
  /// A straight thread of beads that fill as digits are typed.
  entry,

  /// The thread closes into a ring and turns while the password is checked.
  checking,

  /// The ring folds into a cross and lights up.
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
      vsync: this, duration: const Duration(milliseconds: 1500));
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
      _spin.stop();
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
  final double open; // 0 ring .. 1 glowing cross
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

  /// The cross outline, starting at the top and running counter-clockwise,
  /// the same way round as the ring.
  static const _cross = [
    Offset(0, -46),
    Offset(-3, -46),
    Offset(-3, -18),
    Offset(-28, -18),
    Offset(-28, -12),
    Offset(-3, -12),
    Offset(-3, 46),
    Offset(3, 46),
    Offset(3, -12),
    Offset(28, -12),
    Offset(28, -18),
    Offset(3, -18),
    Offset(3, -46),
    Offset(0, -46),
  ];
  static final List<double> _crossDistances = () {
    final distances = [0.0];
    for (var i = 1; i < _cross.length; i++) {
      distances.add(distances.last + (_cross[i] - _cross[i - 1]).distance);
    }
    return distances;
  }();

  double _phase(double from, double to) => Curves.easeInOutCubic
      .transform(((open - from) / (to - from)).clamp(0.0, 1.0));

  static Offset _onCross(double fraction) {
    final distance = fraction * _crossDistances.last;
    var i = 0;
    while (i < _cross.length - 2 && _crossDistances[i + 1] < distance) {
      i++;
    }
    final length = _crossDistances[i + 1] - _crossDistances[i];
    return Offset.lerp(
        _cross[i], _cross[i + 1], (distance - _crossDistances[i]) / length)!;
  }

  /// The position at [fraction] of the thread. Bending a line of fixed length
  /// by a growing angle turns it into a ring without stretching it.
  Offset _onThread(double fraction, double fold) {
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
      // Settle to the nearest upright position as the thread opens out or
      // folds into the cross.
      final turn = (spin > 0.5 ? spin - 1 : spin) * 2 * math.pi;
      final angle = turn * curl * (1 - fold);
      position = Offset(
        position.dx * math.cos(angle) - position.dy * math.sin(angle),
        position.dx * math.sin(angle) + position.dy * math.cos(angle),
      );
    }
    return fold == 0
        ? position
        : Offset.lerp(position, _onCross(fraction), fold)!;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final fold = _phase(0, .55);
    final solid = _phase(.38, .62);
    final glow = _phase(.45, .85);
    final ripple = ((open - .5) / .5).clamp(0.0, 1.0);

    canvas.save();
    canvas.translate(
      size.width / 2 + math.sin(shake * math.pi * 6) * 9 * (1 - shake),
      size.height / 2,
    );

    if (glow > 0) {
      canvas.drawCircle(
        const Offset(0, -15),
        34 + 14 * glow,
        Paint()
          ..color = colors.accent.withValues(alpha: .28 * glow)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 24),
      );
    }
    if (ripple > 0 && ripple < 1) {
      canvas.drawCircle(
        const Offset(0, -15),
        30 + 34 * Curves.easeOut.transform(ripple),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1
          ..color = colors.accent
              .withValues(alpha: .45 * math.sin(math.pi * ripple)),
      );
    }

    // The thread runs from the first bead to the last; its loose ends grow to
    // meet each other as the ring closes.
    final inset = (0.5 / beads.length) * (1 - curl);
    final fractions = <double>{
      for (var i = 0; i <= 96; i++) inset + (1 - 2 * inset) * i / 96,
      // Keep the corners of the cross sharp.
      if (fold > 0)
        for (final d in _crossDistances) d / _crossDistances.last,
    }.toList()
      ..sort();
    final thread = Path()
      ..addPolygon([for (final f in fractions) _onThread(f, fold)], fold > 0);
    if (solid > 0) {
      canvas.drawPath(
          thread, Paint()..color = colors.ink.withValues(alpha: solid));
    }
    canvas.drawPath(
      thread,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..color = Color.lerp(colors.outline, colors.ink, fold)!,
    );

    final shrink = 1 - _phase(.32, .55);
    if (shrink > 0) {
      for (var i = 0; i < beads.length; i++) {
        final center = _onThread((i + .5) / beads.length, fold);
        final fill = beads[i];
        // A bead swells for a moment as its digit lands.
        final radius =
            _beadRadius * shrink * (1 + .35 * math.sin(math.pi * fill));
        canvas.drawCircle(center, radius, Paint()..color = colors.bg);
        if (fill > 0) {
          canvas.drawCircle(
              center, radius * fill, Paint()..color = colors.ink);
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
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BeadsPainter old) => true;
}
