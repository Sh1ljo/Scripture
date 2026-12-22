import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Plays the moment the reading plan is switched on, then dissolves to reveal
/// day 1 underneath.
///
/// It is deliberately short (about 1.75s) and mirrors the rest of the app's
/// motion language: the scrim opens, a hairline ring draws itself around the
/// mark and one soft halo blooms out as it closes, the day count settles, the
/// title cinches its letter-spacing — then the whole message lifts away and
/// the page-coloured veil dissolves right behind it, so day 1 fades in
/// *through* the goodbye instead of being stamped on. [onReveal] is called
/// while the veil is still dissolving, so the Today screen has already
/// swapped to day 1 (and re-run its own entrance) by the time it shows.
class PlanWelcomeOverlay extends StatefulWidget {
  final bool hr;

  /// Fired once, at the point where the overlay starts to dissolve.
  final VoidCallback? onReveal;

  const PlanWelcomeOverlay({super.key, required this.hr, this.onReveal});

  @override
  State<PlanWelcomeOverlay> createState() => _PlanWelcomeOverlayState();
}

class _PlanWelcomeOverlayState extends State<PlanWelcomeOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  static const int _totalMs = 1750;

  /// Where in the run the page underneath swaps to day 1: late enough that
  /// the message has said its piece, early enough that the veil still hides
  /// the swap while it dissolves.
  static const double _revealAt = 1260 / _totalMs;

  late final Animation<double> _scrim;
  late final Animation<double> _markScale;
  late final Animation<double> _markFade;
  late final Animation<double> _ring;
  late final Animation<double> _halo;
  late final Animation<double> _titleFade;
  late final Animation<double> _titleRise;
  late final Animation<double> _tracking;
  late final Animation<double> _subtitleFade;
  late final Animation<double> _rule;
  late final Animation<double> _breath;

  /// The message (mark + words) lifts off the page first…
  late final Animation<double> _exitContent;

  /// …and the veil dissolves right behind it, revealing day 1 as it goes.
  late final Animation<double> _exitScrim;

  bool _revealed = false;

  CurvedAnimation _seg(double from, double to, Curve curve) => CurvedAnimation(
        parent: _c,
        curve: Interval(from / _totalMs, to / _totalMs, curve: curve),
      );

  @override
  void initState() {
    super.initState();
    _c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: _totalMs),
    );

    _scrim = Tween(begin: 0.0, end: 1.0).animate(_seg(0, 260, Curves.easeOut));

    _markFade =
        Tween(begin: 0.0, end: 1.0).animate(_seg(80, 440, Curves.easeOut));
    _markScale =
        Tween(begin: 0.6, end: 1.0).animate(_seg(80, 560, Curves.easeOutBack));
    _ring = Tween(begin: 0.0, end: 1.0)
        .animate(_seg(240, 920, Curves.easeOutCubic));
    _halo = Tween(begin: 0.0, end: 1.0)
        .animate(_seg(800, 1300, Curves.easeOutCubic));

    _titleFade =
        Tween(begin: 0.0, end: 1.0).animate(_seg(460, 840, Curves.easeOut));
    _titleRise = Tween(begin: 14.0, end: 0.0)
        .animate(_seg(460, 880, Curves.easeOutCubic));
    _tracking = Tween(begin: 10.0, end: 4.5)
        .animate(_seg(460, 980, Curves.easeOutCubic));

    _subtitleFade =
        Tween(begin: 0.0, end: 1.0).animate(_seg(660, 1000, Curves.easeOut));
    _rule = Tween(begin: 0.0, end: 1.0)
        .animate(_seg(780, 1160, Curves.easeOutCubic));

    _breath =
        Tween(begin: 0.0, end: 1.0).animate(_seg(950, 1400, Curves.easeInOut));

    _exitContent = Tween(begin: 0.0, end: 1.0)
        .animate(_seg(1200, 1580, Curves.easeInOutCubic));
    _exitScrim = Tween(begin: 0.0, end: 1.0)
        .animate(_seg(1300, 1750, Curves.easeInOutCubic));

    _c.addListener(() {
      if (!_revealed && _c.value >= _revealAt) {
        _revealed = true;
        widget.onReveal?.call();
      }
    });
    _c.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) Navigator.of(context).maybePop();
        });
      }
    });
    _c.forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = context.colors.bg;
    final ink = context.colors.ink;
    final muted = context.colors.muted;
    final line = context.colors.outline;

    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final breathScale = 1.0 + 0.010 * math.sin(_breath.value * 2 * math.pi);
        return ColoredBox(
          color: bg.withValues(alpha: _scrim.value * (1.0 - _exitScrim.value)),
          child: Center(
            child: Opacity(
              opacity: 1.0 - _exitContent.value,
              child: Transform.translate(
                offset: Offset(0, -18.0 * _exitContent.value),
                child: Transform.scale(
                  scale: breathScale,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          width: 168,
                          height: 168,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Positioned.fill(
                                child: CustomPaint(
                                  painter: _RingPainter(
                                    progress: _ring.value,
                                    halo: _halo.value,
                                    color: ink,
                                  ),
                                ),
                              ),
                              Opacity(
                                opacity: _markFade.value,
                                child: Transform.scale(
                                  scale: _markScale.value,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '1',
                                        style: TextStyle(
                                          fontFamily: AppTheme.serif,
                                          fontSize: 54,
                                          fontWeight: FontWeight.w600,
                                          height: 1.0,
                                          color: ink,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        widget.hr ? 'DAN' : 'DAY',
                                        style: TextStyle(
                                          fontFamily: AppTheme.sans,
                                          fontSize: 9,
                                          fontWeight: FontWeight.w500,
                                          letterSpacing: 3.0,
                                          color: muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 36),
                        Opacity(
                          opacity: _titleFade.value,
                          child: Transform.translate(
                            offset: Offset(0, _titleRise.value),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                widget.hr ? 'PLAN JE POČEO' : 'THE PLAN BEGINS',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: AppTheme.sans,
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: _tracking.value,
                                  color: ink,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Opacity(
                          opacity: _subtitleFade.value,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              widget.hr
                                  ? 'Jedan dan, svaki dan.'
                                  : 'One day at a time.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: AppTheme.sans,
                                fontSize: 13,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 1.2,
                                color: muted,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        Opacity(
                          opacity: _subtitleFade.value,
                          child: SizedBox(
                            width: 56,
                            height: 1,
                            child: FractionallySizedBox(
                              widthFactor: _rule.value,
                              alignment: Alignment.center,
                              child: ColoredBox(color: line),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A hairline circle that draws itself clockwise from twelve o'clock, with one
/// soft halo blooming out as the arc closes.
class _RingPainter extends CustomPainter {
  final double progress;
  final double halo;
  final Color color;

  _RingPainter(
      {required this.progress, required this.halo, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 0.5;

    if (progress <= 0) return;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true
      ..color = color.withValues(alpha: 0.55);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      paint,
    );

    // One soft ring blooms outward while the arc closes, then fades to
    // nothing — the same breath as the day-complete mark.
    if (halo > 0 && halo < 1) {
      canvas.drawCircle(
        center,
        radius * (1.0 + 0.35 * halo),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.0
          ..isAntiAlias = true
          ..color = color.withValues(alpha: 0.22 * math.sin(math.pi * halo)),
      );
    }
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.progress != progress || old.halo != halo || old.color != color;
}
