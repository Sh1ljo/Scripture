import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'ambience.dart';
import 'completion_art.dart';

/// Every "moment" in the app (a prayer finished, a day read, focus mode, the
/// journal opening, the novena beads) is the same full page: a drawing that makes itself in the
/// middle, then the title and a short accent rule rising in beneath it. It fades
/// over the screen and away again, so nothing underneath ever moves.

/// The end of a prayer ("Amen."), or of a whole novena when [novenaTitle] is
/// given. [onCovered] runs once the page is fully hidden behind the moment.
Future<void> showCompletionOverlay(
  BuildContext context, {
  String? novenaTitle,
  String? subtitle,
  int dayCount = 9,
  int? freshDay,
  VoidCallback? onCovered,
}) {
  final finale = novenaTitle != null;
  return _show(
    context,
    _Moment(
      motif: finale ? CompletionMotif.cross : CompletionMotif.candle,
      title: novenaTitle ?? 'Amen.',
      subtitle: subtitle,
      draw: Duration(milliseconds: finale ? 1800 : 1500),
      // The light needs a moment to travel through the page.
      hold: Duration(milliseconds: finale ? 1500 : 1300),
      ambience: finale
          // The cross fills with ink.
          ? const Ambience(origin: Offset.zero, start: 1.2)
          // The wick catches fire.
          : const Ambience(origin: Offset(0, -39), start: .65, rising: true),
      dayCount: dayCount,
      freshDay: freshDay,
      // "Amen." is one word, so it can be large.
      titleSize: finale ? 32 : 52,
      onCovered: onCovered,
    ),
  );
}

/// All of the day's readings are done.
Future<void> showDayCompleteOverlay(BuildContext context, {required bool hr}) {
  return _show(
    context,
    _Moment(
      motif: CompletionMotif.book,
      title: hr
          ? 'Današnja čitanja su završena.'
          : 'The day’s readings are complete.',
      draw: const Duration(milliseconds: 1500),
      hold: const Duration(milliseconds: 800),
    ),
  );
}

/// Entering focus mode. [onCovered] is where the screen underneath switches, so
/// the change is never seen as a jump.
Future<void> showFocusModeOverlay(
  BuildContext context, {
  required bool hr,
  required VoidCallback onCovered,
}) {
  return _show(
    context,
    _Moment(
      motif: CompletionMotif.moon,
      title: hr ? 'Fokus način' : 'Focus mode',
      subtitle: hr
          ? 'Bez ometanja. Samo Sveto pismo.'
          : 'No distractions. Just Scripture.',
      draw: const Duration(milliseconds: 1400),
      hold: const Duration(milliseconds: 500),
      onCovered: onCovered,
    ),
  );
}

/// The journal unlocking. [onCovered] is where the lock underneath gives way to
/// the entries.
Future<void> showJournalOpenOverlay(
  BuildContext context, {
  required bool hr,
  required VoidCallback onCovered,
}) async {
  if (MediaQuery.disableAnimationsOf(context)) {
    onCovered();
    return;
  }

  await _show(
    context,
    _Moment(
      motif: CompletionMotif.journal,
      title: hr ? 'Tvoj dnevnik' : 'Your journal',
      // Seen on every visit, so it is short.
      draw: const Duration(milliseconds: 1500),
      hold: const Duration(milliseconds: 500),
      // The cover begins to lift.
      ambience: const Ambience(origin: Offset.zero, start: .5),
      onCovered: onCovered,
    ),
  );
}

Future<void> showNovenaStartOverlay(
  BuildContext context, {
  required bool hr,
  required int dayCount,
}) async {
  if (MediaQuery.disableAnimationsOf(context)) return;

  await _show(
    context,
    _Moment(
      motif: CompletionMotif.beadsEntrance,
      title: hr ? 'Dan 1' : 'Day 1',
      draw: const Duration(milliseconds: 900),
      dayCount: dayCount,
    ),
  );
}

/// One finished day of a novena: the bead ring gains its next bead.
Future<void> showNovenaDayOverlay(
  BuildContext context, {
  required String title,
  required String subtitle,
  required int dayCount,
  required Set<int> completed,
  required int freshDay,
}) {
  return _show(
    context,
    _Moment(
      motif: CompletionMotif.beads,
      title: title,
      subtitle: subtitle,
      draw: const Duration(milliseconds: 1100),
      hold: const Duration(milliseconds: 500),
      dayCount: dayCount,
      completed: completed,
      freshDay: freshDay,
    ),
  );
}

Future<void> _show(BuildContext context, _Moment moment) {
  final reduced = MediaQuery.disableAnimationsOf(context);
  final transition = Duration(milliseconds: reduced ? 0 : 420);
  return Navigator.of(context, rootNavigator: true)
      .push<void>(PageRouteBuilder<void>(
    // Not opaque: the page below keeps its state and scroll position, while
    // the moment paints its own page over it.
    opaque: false,
    transitionDuration: transition,
    reverseTransitionDuration: transition,
    pageBuilder: (context, _, __) => moment,
    transitionsBuilder: (context, animation, _, child) => FadeTransition(
      opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
      child: child,
    ),
  ));
}

class _Moment extends StatefulWidget {
  final CompletionMotif motif;
  final String title;
  final String? subtitle;

  /// How long the drawing takes, and how long it then rests.
  final Duration draw, hold;
  final int dayCount;
  final Set<int> completed;
  final int? freshDay;
  final double titleSize;
  final Ambience? ambience;
  final VoidCallback? onCovered;

  const _Moment({
    required this.motif,
    required this.title,
    required this.draw,
    this.subtitle,
    this.hold = Duration.zero,
    this.dayCount = 9,
    this.completed = const {},
    this.freshDay,
    this.titleSize = 32,
    this.ambience,
    this.onCovered,
  });

  @override
  State<_Moment> createState() => _MomentState();
}

class _MomentState extends State<_Moment> with TickerProviderStateMixin {
  /// Runs for the drawing and the rest after it; finishing closes the moment.
  /// It keeps its length with motion off, when the page is simply still.
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: widget.draw + widget.hold,
    animationBehavior: AnimationBehavior.preserve,
  );

  /// Seconds since the start, for the ambience. It outlasts [_clock], so the
  /// page keeps moving while it fades away.
  late final AnimationController _seconds;

  Animation<double>? _entrance;
  bool _covered = false, _closing = false;

  @override
  void initState() {
    super.initState();
    _seconds = AnimationController(
      vsync: this,
      upperBound: 10,
      duration: const Duration(seconds: 10),
    );
    _clock.addStatusListener((status) {
      if (status == AnimationStatus.completed) _dismiss();
    });
    _clock.forward();
    if (widget.ambience != null) _seconds.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_entrance != null) return;
    _entrance = ModalRoute.of(context)!.animation!
      ..addStatusListener(_onEntrance);
    if (_entrance!.isCompleted) _onEntrance(AnimationStatus.completed);
  }

  void _onEntrance(AnimationStatus status) {
    if (status != AnimationStatus.completed || _covered) return;
    _covered = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onCovered?.call();
    });
  }

  void _dismiss() {
    if (_closing || ModalRoute.of(context)?.isCurrent != true) return;
    _closing = true;
    // A tap during the fade-in must not leave the switch underneath undone.
    _onEntrance(AnimationStatus.completed);
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    _entrance?.removeStatusListener(_onEntrance);
    _clock.dispose();
    _seconds.dispose();
    super.dispose();
  }

  /// A part of the drawing time, from [from] to [to] of it, as 0..1.
  Animation<double> _part(double from, double to) {
    final share = widget.draw.inMicroseconds / _clock.duration!.inMicroseconds;
    return _clock.drive(CurveTween(
        curve: Interval(from * share, to * share, curve: Curves.easeOutCubic)));
  }

  Widget _rise(Animation<double> t, bool still, Widget child) {
    if (still) return child;
    return AnimatedBuilder(
      animation: t,
      child: child,
      builder: (context, child) => Opacity(
        opacity: t.value,
        child: Transform.translate(
            offset: Offset(0, 14 * (1 - t.value)), child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final still = MediaQuery.disableAnimationsOf(context);
    final rule = _part(.45, .85);
    final ambience = widget.ambience;

    return Material(
      type: MaterialType.transparency,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _dismiss,
        child: ColoredBox(
          color: colors.bg,
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
                child: ScaleTransition(
                  scale: ModalRoute.of(context)!.animation!.drive(
                      Tween(begin: .96, end: 1.0)
                          .chain(CurveTween(curve: Curves.easeOutCubic))),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    CustomPaint(
                      painter: ambience == null || still
                          ? null
                          : AmbiencePainter(
                              ambience: ambience,
                              time: _seconds,
                              color: colors.accent,
                              extent: MediaQuery.sizeOf(context).longestSide,
                            ),
                      child: DecoratedBox(
                        // The same soft light the fingerprint has on start-up.
                        decoration: BoxDecoration(
                          gradient: RadialGradient(colors: [
                            colors.ink.withValues(alpha: .07),
                            colors.ink.withValues(alpha: 0),
                          ]),
                        ),
                        child: CompletionArt(
                            motif: widget.motif,
                            duration: widget.draw,
                            dayCount: widget.dayCount,
                            freshDay: widget.freshDay,
                            completed: widget.completed,
                            width: 244),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _rise(
                      _part(.3, .75),
                      still,
                      Semantics(
                        liveRegion: true,
                        child: Text(widget.title,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.headlineMedium?.copyWith(
                                fontSize: widget.titleSize,
                                height: 1.25,
                                fontWeight: FontWeight.w400)),
                      ),
                    ),
                    const SizedBox(height: 18),
                    AnimatedBuilder(
                      animation: rule,
                      builder: (context, _) => Container(
                        width: 48 * (still ? 1 : rule.value),
                        height: 1.5,
                        color: colors.accent,
                      ),
                    ),
                    if (widget.subtitle case final subtitle?) ...[
                      const SizedBox(height: 18),
                      _rise(
                        _part(.55, 1),
                        still,
                        Text(subtitle,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.labelMedium?.copyWith(
                              fontSize: 13,
                              letterSpacing: 1.2,
                              color: colors.muted,
                            )),
                      ),
                    ],
                  ]),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
