import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';

/// A sleek button that triggers focus mode. When tapped, it shows a full-screen
/// animated overlay, then sets focus mode on. Tapping again turns focus mode off.
class FocusModeButton extends StatelessWidget {
  final bool hr;
  const FocusModeButton({super.key, required this.hr});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final focusOn = settings.focusMode;
    return Center(
      child: TextButton.icon(
        onPressed: () {
          if (focusOn) {
            // Turn focus mode off immediately (no animation).
            settings.setFocusMode(false, hr: hr);
          } else {
            _showFocusOverlay(context, hr);
          }
        },
        icon: Icon(
          focusOn ? Icons.nightlight_round : Icons.nightlight_outlined,
          size: 18,
          color: focusOn ? context.colors.ink : context.colors.muted,
        ),
        label: Text(
          focusOn
              ? (hr ? 'ISKLJUČI FOKUS' : 'EXIT FOCUS')
              : (hr ? 'FOKUS NAČIN' : 'FOCUS MODE'),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                letterSpacing: 2.0,
                color: focusOn ? context.colors.ink : context.colors.muted,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }

  void _showFocusOverlay(BuildContext context, bool hr) {
    Navigator.of(context, rootNavigator: true).push(
      PageRouteBuilder(
        opaque: false,
        barrierDismissible: false,
        transitionDuration: const Duration(milliseconds: 1500),
        pageBuilder: (context, _, __) => FocusOverlay(hr: hr),
      ),
    );
  }
}

/// A thin arc that draws itself around the moon mark. Sweep starts at 12
/// o'clock and runs clockwise [progress] of the full circle.
class _RingPainter extends CustomPainter {
  final double progress;
  _RingPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final rect = Offset.zero & size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..isAntiAlias = true
      ..color = AppTheme.pureWhite.withValues(alpha: 0.4);
    canvas.drawArc(
      rect.deflate(0.5),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

/// The full-screen animated overlay that plays when entering focus mode.
///
/// A single 1.5s choreography: the dark scrim and blur open, the moon mark
/// settles with a hairline ring drawing around it, the title reveals by
/// tightening its letter-spacing, then the overlay dissolves to reveal the
/// screen already switched into focus mode (the switch happens underneath,
/// so there is no hard cut at the end).
class FocusOverlay extends StatefulWidget {
  final bool hr;
  const FocusOverlay({super.key, required this.hr});

  @override
  State<FocusOverlay> createState() => _FocusOverlayState();
}

class _FocusOverlayState extends State<FocusOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  // Timeline, in ms of the 1500ms total.
  static const int _totalMs = 1500;
  static const double _switchPoint = 0.8; // focus mode flips under the cover.

  late final Animation<double> _scrimFade;
  late final Animation<double> _scrimBlur;
  late final Animation<double> _moonScale;
  late final Animation<double> _moonRotation;
  late final Animation<double> _ringDraw;
  late final Animation<double> _titleFade;
  late final Animation<double> _titleSlide;
  late final Animation<double> _titleTracking;
  late final Animation<double> _subtitleFade;
  late final Animation<double> _subtitleSlide;
  late final Animation<double> _hairlineScale;
  late final Animation<double> _breath;
  late final Animation<double> _exitFade;

  bool _switched = false;

  CurvedAnimation _seg(double from, double to, Curve curve) => CurvedAnimation(
        parent: _controller,
        curve: Interval(from / _totalMs, to / _totalMs, curve: curve),
      );

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: _totalMs),
    );

    // Scrim: fade to near-black and pull in a soft blur for depth.
    _scrimFade =
        Tween(begin: 0.0, end: 1.0).animate(_seg(0, 200, Curves.easeOut));
    _scrimBlur =
        Tween(begin: 0.0, end: 10.0).animate(_seg(0, 260, Curves.easeOut));

    // Moon settles into place — a restrained overshoot, no elastic bounce.
    _moonScale =
        Tween(begin: 0.4, end: 1.0).animate(_seg(60, 460, Curves.easeOutBack));
    _moonRotation = Tween(begin: -0.12, end: 0.0)
        .animate(_seg(60, 560, Curves.easeOutCubic));

    // Hairline ring draws clockwise around the moon.
    _ringDraw = Tween(begin: 0.0, end: 1.0)
        .animate(_seg(260, 760, Curves.easeOutCubic));

    // Title: fade, rise, and cinch its letter-spacing into place.
    _titleFade =
        Tween(begin: 0.0, end: 1.0).animate(_seg(420, 720, Curves.easeOut));
    _titleSlide = Tween(begin: 16.0, end: 0.0)
        .animate(_seg(420, 760, Curves.easeOutCubic));
    _titleTracking = Tween(begin: 12.0, end: 5.5)
        .animate(_seg(420, 900, Curves.easeOutCubic));

    // Subtitle follows with the same language.
    _subtitleFade =
        Tween(begin: 0.0, end: 1.0).animate(_seg(660, 930, Curves.easeOut));
    _subtitleSlide = Tween(begin: 14.0, end: 0.0)
        .animate(_seg(660, 980, Curves.easeOutCubic));

    // Hairline under the subtitle draws from its center.
    _hairlineScale =
        Tween(begin: 0.0, end: 1.0).animate(_seg(800, 1100, Curves.easeOut));

    // A barely-there breathing of the whole cluster during the hold.
    _breath =
        Tween(begin: 0.0, end: 1.0).animate(_seg(900, 1250, Curves.easeInOut));

    // The dissolve: overlay lifts away to reveal the focus-mode screen.
    _exitFade =
        Tween(begin: 0.0, end: 1.0).animate(_seg(1200, 1500, Curves.easeIn));

    _controller.addListener(() {
      // Flip the real screen over while it is still fully covered.
      if (!_switched && _controller.value >= _switchPoint) {
        _switched = true;
        context.read<SettingsProvider>().setFocusMode(true, hr: widget.hr);
      }
    });
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) Navigator.of(context).pop();
        });
      }
    });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final exitOpacity = 1.0 - _exitFade.value;
        // Slight camera pull-back as the overlay dissolves.
        final exitScale = 1.0 + _exitFade.value * 0.03;
        // Subtle breathing: one gentle sine cycle during the hold.
        final breathScale = 1.0 + 0.012 * math.sin(_breath.value * 2 * math.pi);

        return Opacity(
          opacity: exitOpacity,
          child: Transform.scale(
            scale: exitScale,
            child: ClipRect(
              child: BackdropFilter(
                filter: ui.ImageFilter.blur(
                  sigmaX: _scrimBlur.value,
                  sigmaY: _scrimBlur.value,
                ),
                child: Container(
                  color: Colors.black.withValues(alpha: 0.9 * _scrimFade.value),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Center(
                      child: Transform.scale(
                        scale: breathScale,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Moon mark with the ring drawing around it.
                            SizedBox(
                              width: 184,
                              height: 184,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  Positioned.fill(
                                    child: CustomPaint(
                                      painter: _RingPainter(_ringDraw.value),
                                    ),
                                  ),
                                  Transform.rotate(
                                    angle: _moonRotation.value,
                                    child: Opacity(
                                      opacity:
                                          math.min(1.0, _scrimFade.value * 1.5),
                                      child: Transform.scale(
                                        scale: _moonScale.value,
                                        child: const Icon(
                                          Icons.nightlight_round,
                                          size: 56,
                                          color: AppTheme.pureWhite,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 40),
                            // Title with animated letter-spacing.
                            Opacity(
                              opacity: _titleFade.value,
                              child: Transform.translate(
                                offset: Offset(0, _titleSlide.value),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    widget.hr ? 'FOKUS NAČIN' : 'FOCUS MODE',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w300,
                                      letterSpacing: _titleTracking.value,
                                      color: AppTheme.pureWhite,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            // Subtitle.
                            Opacity(
                              opacity: _subtitleFade.value,
                              child: Transform.translate(
                                offset: Offset(0, _subtitleSlide.value),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    widget.hr
                                        ? 'Bez ometanja. Samo Sveto pismo.'
                                        : 'No distractions. Just Scripture.',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w300,
                                      letterSpacing: 1.2,
                                      color: AppTheme.coolGrey,
                                      decoration: TextDecoration.none,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 22),
                            // Hairline that draws from its center.
                            Opacity(
                              opacity: _subtitleFade.value,
                              child: ClipRect(
                                child: SizedBox(
                                  width: 56,
                                  height: 1,
                                  child: FractionallySizedBox(
                                    widthFactor: _hairlineScale.value,
                                    alignment: Alignment.center,
                                    child: Container(
                                      color: AppTheme.outlineVariant,
                                    ),
                                  ),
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
            ),
          ),
        );
      },
    );
  }
}
