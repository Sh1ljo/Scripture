import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import '../providers/favorites_provider.dart';
import '../providers/verse_provider.dart';
import '../services/haptics.dart';
import '../services/tour_steps.dart';
import '../theme/app_theme.dart';
import 'pen_drawing.dart';
import 'pen_drawings.dart';
import 'tour_target.dart';

/// Leads the reader through the real, running app: everything goes dark except
/// one place, and a card explains it. Where a step asks for a tap, the tap goes
/// through to the real button, and the tour moves on once the app has reacted.
///
/// Lives in an [OverlayEntry], which stays above any page or dialog that opens
/// while it runs.
class AppTour extends StatefulWidget {
  /// Set when the tour should still run, so closing the app in the middle of it
  /// brings it back on the next start.
  static const pendingPreference = 'tour_pending';

  /// The page with the tabs. The tour closes whatever it opened over it.
  final ModalRoute<Object?> home;
  final int Function() currentTab;

  /// Called as soon as the reader finishes or skips the tour.
  final VoidCallback onFinished;

  /// Called when the tour has faded out and can be removed.
  final VoidCallback onGone;

  const AppTour({
    super.key,
    required this.home,
    required this.currentTab,
    required this.onFinished,
    required this.onGone,
  });

  @override
  State<AppTour> createState() => AppTourState();
}

enum _Stage {
  /// Waiting until the next place is on the screen and holds still.
  seeking,

  /// The card is up and the reader is reading.
  shown,

  /// The reader tapped the lit place; the app gets a moment to react.
  tapped,

  /// Fading out.
  done,
}

class AppTourState extends State<AppTour> with TickerProviderStateMixin {
  static const _seekAtLeast = .22, _stillFor = .1, _giveUpAfter = 1.6;
  static const _reactFor = .45, _tapFailedAfter = 1.2;

  late final Ticker _ticker;
  Duration _lastTick = Duration.zero;

  /// Repaints the light on every frame without rebuilding the card.
  final _frame = ValueNotifier<double>(0);

  late final _scrim = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 520));
  late final _glide = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 460), value: 1);
  late final _card = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 620),
    reverseDuration: const Duration(milliseconds: 170),
  );

  var _stage = _Stage.seeking;

  /// Seconds spent in the current stage.
  double _inStage = 0;

  int _index = 0;

  /// The step on the card. It trails [_index] while the old card fades out.
  int _onCard = 0;

  Rect? _seen;
  double _stillSince = 0;
  bool _scrolled = false;

  /// The light glides from [_from] to [_to]. Null means no light.
  Rect? _from, _to;

  /// Whether the lit place takes taps in this step.
  bool _tappable = false;

  /// Whether the step on the card asks for a tap.
  bool _hint = false;

  /// Whether the card has a button to go on. A tap that has to come from the lit
  /// place gets none, unless that place could not be found.
  bool _button = true;

  /// The light that the card stands next to.
  Rect? _anchor;

  /// Seconds since a tap beside the lit place, which makes it flash.
  double _sinceMiss = 10;
  bool _reduceMotion = false;

  TourStep get _step => tourSteps[_index];

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_tick)..start();
    _scrim.forward();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
  }

  @override
  void dispose() {
    _ticker.dispose();
    _frame.dispose();
    _scrim.dispose();
    _glide.dispose();
    _card.dispose();
    super.dispose();
  }

  void _tick(Duration now) {
    final dt = (now - _lastTick).inMicroseconds / 1e6;
    _lastTick = now;
    _inStage += dt;
    _sinceMiss += dt;

    switch (_stage) {
      case _Stage.seeking:
        _seek(dt);
      case _Stage.shown:
        _follow();
      case _Stage.tapped:
        if (_inStage >= _reactFor && _hasReacted) {
          _next();
        } else if (_inStage >= _tapFailedAfter) {
          // The button did not take the tap: ask again.
          _show(_to);
        }
      case _Stage.done:
        break;
    }
    _frame.value += dt;
  }

  void _enter(_Stage stage) {
    _stage = stage;
    _inStage = 0;
  }

  // Finding the place ---------------------------------------------------------

  Rect? _measure() {
    Rect? area;
    for (final spot in _step.spots) {
      var rect = TourTarget.rectOf(spot);
      if (rect == null) continue;
      if (spot == TourSpot.tabs) rect = _tabIn(rect);
      area = area?.expandToInclude(rect) ?? rect;
    }
    if (area == null) return null;
    final visible = area.intersect(Offset.zero & MediaQuery.sizeOf(context));
    return visible.width <= 0 || visible.height <= 0 ? null : visible;
  }

  /// One tab of the bottom bar, without the system's own strip below it.
  Rect _tabIn(Rect bar) {
    final width = bar.width / AppTab.count;
    return Rect.fromLTWH(
      bar.left + width * _step.opensTab!,
      bar.top,
      width,
      bar.height - MediaQuery.viewPaddingOf(context).bottom,
    );
  }

  void _seek(double dt) {
    if (_step.spots.isEmpty) {
      if (_inStage >= _seekAtLeast) _show(null);
      return;
    }
    final rect = _measure();
    if (rect != null && !_scrolled) {
      _scrolled = true;
      if (_step.onPage) _scrollTo(_step.spots.first);
    }
    if (rect != _seen) {
      _seen = rect;
      _stillSince = 0;
    } else {
      _stillSince += dt;
    }
    final found = rect != null && _stillSince >= _stillFor;
    // Never leave the reader in the dark: without its place, the step is still
    // explained in the middle of the screen.
    if (_inStage >= _seekAtLeast && found || _inStage >= _giveUpAfter) {
      _show(rect);
    }
  }

  void _scrollTo(TourSpot spot) {
    final target = TourTarget.contextOf(spot);
    if (target == null || Scrollable.maybeOf(target) == null) return;
    Scrollable.ensureVisible(
      target,
      alignment: .08,
      duration:
          _reduceMotion ? Duration.zero : const Duration(milliseconds: 380),
      curve: Curves.easeInOutCubic,
    );
  }

  /// Keeps the light on a place that moves, and notices when the reader got
  /// there another way (the back button, or a screen reader).
  void _follow() {
    if (_step.onPage && widget.home.isCurrent) {
      _next(leavePage: true);
      return;
    }
    if (_leadsSomewhere && _hasReacted) {
      _next();
      return;
    }
    final rect = _measure();
    if (rect != null && rect != _to) {
      setState(() => _to = _anchor = rect);
    }
  }

  // Moving on -----------------------------------------------------------------

  bool get _leadsSomewhere =>
      _step.action == TourAction.openTab || _step.action == TourAction.openPage;

  bool get _hasReacted => switch (_step.action) {
        TourAction.openTab => widget.currentTab() == _step.opensTab,
        TourAction.openPage => !widget.home.isCurrent,
        _ => true,
      };

  /// A second tap on a full heart would take the verse out of the reader's
  /// favourites, so then the step is only explained.
  bool get _wouldUnsave {
    if (!_step.spots.contains(TourSpot.heart)) return false;
    final verse = context.read<VerseProvider>().currentVerse;
    return verse == null ||
        context.read<FavoritesProvider>().isFavorite(verse.id);
  }

  void _show(Rect? rect) {
    final light = _light;
    setState(() {
      _enter(_Stage.shown);
      _onCard = _index;
      _from = light;
      _to = rect;
      _tappable =
          rect != null && _step.action != TourAction.read && !_wouldUnsave;
      _hint = _tappable;
      _button = !_leadsSomewhere || rect == null;
      _anchor = rect;
    });
    if (_reduceMotion) {
      _glide.value = 1;
      _card.value = 1;
    } else {
      _glide.forward(from: 0);
      _card.forward(from: 0);
    }
  }

  void _hideCard() {
    if (_reduceMotion) {
      _card.value = 0;
    } else {
      _card.reverse();
    }
  }

  void _onTap() {
    setState(() => _enter(_Stage.tapped));
    _hideCard();
  }

  void _onMiss() {
    if (_stage != _Stage.shown || !_tappable) return;
    _sinceMiss = 0;
  }

  void _onButton() {
    if (_stage != _Stage.shown) return;
    Haptics.light();
    if (_index == tourSteps.length - 1) {
      _finish();
    } else {
      _next();
    }
  }

  /// Goes to the next step, or with [leavePage] to the next one about the tabs.
  void _next({bool leavePage = false}) {
    var next = _index + 1;
    while (leavePage && tourSteps[next].onPage) {
      next++;
    }
    final closePage = _step.onPage && !tourSteps[next].onPage;
    setState(() {
      _enter(_Stage.seeking);
      _index = next;
      _seen = null;
      _stillSince = 0;
      _scrolled = false;
      _tappable = false;
    });
    _hideCard();
    if (closePage) _closePages();
  }

  void _closePages() {
    if (!widget.home.isCurrent) {
      widget.home.navigator?.popUntil((route) => route == widget.home);
    }
  }

  /// Ends the tour from any step.
  void _finish() {
    if (_stage == _Stage.done) return;
    final light = _light;
    setState(() {
      _enter(_Stage.done);
      _from = light;
      _to = null;
      _tappable = false;
    });
    _hideCard();
    _closePages();
    widget.onFinished();
    if (_reduceMotion) {
      _scrim.value = 0;
      widget.onGone();
      return;
    }
    _glide.forward(from: 0);
    _scrim.reverse().then((_) => widget.onGone());
  }

  /// The system back button while the tabs are in front.
  void skip() => _finish();

  // Drawing -------------------------------------------------------------------

  /// Where the light is right now. It opens from, and closes to, a point.
  Rect? get _light {
    final from = _from, to = _to;
    if (from == null && to == null) return null;
    Rect point(Rect rect) =>
        Rect.fromCenter(center: rect.center, width: 0, height: 0);
    final t = Curves.easeInOutCubic.transform(_glide.value);
    final light = Rect.lerp(from ?? point(to!), to ?? point(from!), t)!;
    return light.width < 1 ? null : light;
  }

  @override
  Widget build(BuildContext context) {
    final hr = context.select<VerseProvider, bool>(
        (verses) => verses.currentLanguage == 'hr');
    final media = MediaQuery.of(context);
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Stack(
      fit: StackFit.expand,
      children: [
        _TapGate(
          open: _stage == _Stage.shown && _tappable ? _to : null,
          onTap: _onTap,
          onMiss: _onMiss,
        ),
        IgnorePointer(
          child: RepaintBoundary(
            child: CustomPaint(painter: _LightPainter(this, dark: dark)),
          ),
        ),
        CustomSingleChildLayout(
          delegate: _CardPlace(
            light: _anchor,
            safe: media.viewPadding,
          ),
          child: IgnorePointer(
            ignoring: _stage != _Stage.shown,
            child: _TourCard(
              step: tourSteps[_onCard],
              index: _onCard,
              hr: hr,
              entrance: _card,
              time: _frame,
              reduceMotion: _reduceMotion,
              tapHint: _hint,
              button: _button,
              onButton: _onButton,
              onSkip: () {
                Haptics.light();
                _finish();
              },
            ),
          ),
        ),
      ],
    );
  }
}

/// Swallows every touch except those inside [open], which go through to the app
/// below as well as being reported here.
class _TapGate extends LeafRenderObjectWidget {
  final Rect? open;
  final VoidCallback onTap;
  final VoidCallback onMiss;

  const _TapGate({
    required this.open,
    required this.onTap,
    required this.onMiss,
  });

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderTapGate(open, onTap, onMiss);

  @override
  void updateRenderObject(BuildContext context, _RenderTapGate renderObject) {
    renderObject
      ..open = open
      ..onTap = onTap
      ..onMiss = onMiss;
  }
}

class _RenderTapGate extends RenderBox {
  Rect? open;
  VoidCallback onTap;
  VoidCallback onMiss;

  _RenderTapGate(this.open, this.onTap, this.onMiss);

  PointerDownEvent? _down;

  @override
  bool get sizedByParent => true;

  @override
  Size computeDryLayout(BoxConstraints constraints) => constraints.biggest;

  @override
  bool hitTest(BoxHitTestResult result, {required Offset position}) {
    result.add(BoxHitTestEntry(this, position));
    // "Not hit" lets the search go on to the page below.
    return !(open?.contains(position) ?? false);
  }

  @override
  void handleEvent(PointerEvent event, BoxHitTestEntry entry) {
    if (event is PointerDownEvent) {
      if (open?.contains(entry.localPosition) ?? false) {
        _down = event;
      } else {
        onMiss();
      }
    } else if (event is PointerCancelEvent) {
      _down = null;
    } else if (event is PointerUpEvent && event.pointer == _down?.pointer) {
      final down = _down!;
      _down = null;
      // The same limits by which a button tells a tap from a drag or a press.
      final moved = (event.position - down.position).distance;
      final held = event.timeStamp - down.timeStamp;
      if (moved < kTouchSlop && held < kLongPressTimeout) onTap();
    }
  }
}

/// The dark, the light in it, and the rings that invite a tap.
class _LightPainter extends CustomPainter {
  final AppTourState tour;
  final bool dark;

  _LightPainter(this.tour, {required this.dark}) : super(repaint: tour._frame);

  @override
  void paint(Canvas canvas, Size size) {
    final screen = Offset.zero & size;
    final shade = Curves.easeOut.transform(tour._scrim.value);
    final scrim = Paint()
      ..color =
          const Color(0xFF0E0B08).withValues(alpha: (dark ? .8 : .66) * shade);

    final light = tour._light;
    if (light == null) {
      canvas.drawRect(screen, scrim);
      return;
    }

    // A little air around the place, but never past the edge of the screen.
    final area = light.inflate(6).intersect(screen.deflate(4));
    if (area.width <= 0 || area.height <= 0) {
      canvas.drawRect(screen, scrim);
      return;
    }
    RRect shape(double grow) {
      final rect = area.inflate(grow);
      return RRect.fromRectAndRadius(
          rect, Radius.circular(math.min(rect.shortestSide / 2, 16 + grow)));
    }

    canvas.drawPath(
      Path()
        ..fillType = PathFillType.evenOdd
        ..addRect(screen)
        ..addRRect(shape(0)),
      scrim,
    );

    // The surroundings are dark in both themes, so the night accent fits both.
    final color = AppColors.dark.accent;
    void ring(double grow, double alpha, double width) {
      if (alpha <= 0) return;
      canvas.drawRRect(
        shape(grow),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = width
          ..color = color.withValues(alpha: (alpha * shade).clamp(0.0, 1.0)),
      );
    }

    final flash = math.max(0.0, 1 - tour._sinceMiss / .5);
    ring(0, .75 + .25 * flash, 1.4 + 2.6 * flash);

    if (tour._stage == _Stage.tapped) {
      // One wide ring answers the tap.
      final t = (tour._inStage / .45).clamp(0.0, 1.0);
      ring(34 * Curves.easeOutCubic.transform(t), 1 - t, 2.4);
    } else if (tour._tappable && !tour._reduceMotion) {
      for (final delay in const [0.0, .5]) {
        final t = (tour._frame.value / 1.9 + delay) % 1.0;
        ring(20 * Curves.easeOut.transform(t), .7 * (1 - t), 1.6);
      }
    }
  }

  @override
  bool shouldRepaint(_LightPainter old) => old.tour != tour || old.dark != dark;
}

/// Puts the card below the light, or above it when there is no room below. Next
/// to a very large light it lies over the bottom of it.
class _CardPlace extends SingleChildLayoutDelegate {
  static const _gap = 20.0, _margin = 16.0;

  final Rect? light;
  final EdgeInsets safe;

  _CardPlace({required this.light, required this.safe});

  @override
  Size getSize(BoxConstraints constraints) => constraints.biggest;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints(
        maxWidth: math.min(420, constraints.maxWidth - 2 * _margin),
        maxHeight:
            math.max(0, constraints.maxHeight - safe.vertical - 2 * _margin),
      );

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    final top = safe.top + _margin;
    final bottom = size.height - safe.bottom - _margin - childSize.height;
    final x = (size.width - childSize.width) / 2;
    final light = this.light;
    if (light == null) return Offset(x, (top + bottom) / 2);

    final below = light.bottom + _gap;
    if (below <= bottom) return Offset(x, below);
    final above = light.top - _gap - childSize.height;
    if (above >= top) return Offset(x, above);
    return Offset(x, math.max(top, bottom));
  }

  @override
  bool shouldRelayout(_CardPlace old) => old.light != light || old.safe != safe;
}

class _TourCard extends StatelessWidget {
  final TourStep step;
  final int index;
  final bool hr;
  final Animation<double> entrance;
  final ValueNotifier<double> time;
  final bool reduceMotion;
  final bool tapHint;
  final bool button;
  final VoidCallback onButton;
  final VoidCallback onSkip;

  const _TourCard({
    required this.step,
    required this.index,
    required this.hr,
    required this.entrance,
    required this.time,
    required this.reduceMotion,
    required this.tapHint,
    required this.button,
    required this.onButton,
    required this.onSkip,
  });

  /// Lets a line rise into place, a little after the one before it.
  Widget _rise(double start, Widget child) {
    final curve = CurveTween(
        curve: Interval(start, math.min(1, start + .55),
            curve: Curves.easeOutCubic));
    return AnimatedBuilder(
      animation: entrance,
      child: child,
      builder: (context, child) {
        // Going out, the whole card fades at once.
        final t = entrance.status == AnimationStatus.reverse
            ? 1.0
            : curve.transform(entrance.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
              offset: Offset(0, 12 * (1 - t)), child: child),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final first = index == 0;
    final last = index == tourSteps.length - 1;

    final card = Material(
      color: colors.bg,
      // Lifts the card off a lit page, which has the same colour.
      elevation: 14,
      shadowColor: Colors.black,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: colors.outline, width: .8),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(end: (index + 1) / tourSteps.length),
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => LinearProgressIndicator(
              value: value,
              minHeight: 3,
              backgroundColor: colors.line,
              valueColor: AlwaysStoppedAnimation(colors.accent),
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              // A fresh step starts at the top.
              key: ValueKey(index),
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (first || last) ...[
                    const Center(
                      child:
                          SizedBox(width: 190, child: PenDrawing(novenaDove)),
                    ),
                    const SizedBox(height: 14),
                  ],
                  _rise(
                    .05,
                    Text(
                      step.chapter.by(hr),
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontSize: 11,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w600,
                        color: colors.accent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  _rise(
                    .13,
                    Semantics(
                      header: true,
                      child: Text(
                        step.title.by(hr),
                        style: theme.textTheme.headlineMedium
                            ?.copyWith(fontSize: 25, height: 1.15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _rise(
                    .22,
                    Text(
                      step.body.by(hr),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontSize: 15,
                        height: 1.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  if (tapHint) ...[
                    const SizedBox(height: 12),
                    _rise(.34, _hint(theme, colors)),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 6, 16, 14),
            child: Row(
              children: [
                if (!last)
                  TextButton(
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      foregroundColor: colors.muted,
                      minimumSize: const Size(48, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(hr ? 'Preskoči' : 'Skip'),
                  ),
                const Spacer(),
                if (button)
                  FilledButton(
                    onPressed: onButton,
                    style: FilledButton.styleFrom(
                      shape: const StadiumBorder(),
                      minimumSize: const Size(48, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 26),
                      elevation: 0,
                      backgroundColor: colors.ink,
                      foregroundColor: colors.bg,
                    ),
                    child: Text(
                      first
                          ? (hr ? 'Krenimo' : 'Let’s go')
                          : last
                              ? (hr ? 'Završi' : 'Finish')
                              : (hr ? 'Dalje' : 'Next'),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );

    return Semantics(
      container: true,
      liveRegion: true,
      child: FadeTransition(
        opacity: entrance.drive(
            CurveTween(curve: const Interval(0, .5, curve: Curves.easeOut))),
        child: ScaleTransition(
          scale: entrance.drive(Tween(begin: .95, end: 1.0)
              .chain(CurveTween(curve: Curves.easeOutCubic))),
          child: card,
        ),
      ),
    );
  }

  Widget _hint(ThemeData theme, AppColors colors) => Row(
        children: [
          AnimatedBuilder(
            animation: time,
            child:
                Icon(Icons.touch_app_outlined, size: 20, color: colors.accent),
            builder: (context, child) => Transform.translate(
              offset:
                  Offset(0, reduceMotion ? 0 : 2.5 * math.sin(time.value * 5)),
              child: child,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              hr ? 'Dodirni osvijetljeno mjesto' : 'Tap the lit place',
              style: theme.textTheme.labelMedium?.copyWith(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: colors.accent,
              ),
            ),
          ),
        ],
      );
}
