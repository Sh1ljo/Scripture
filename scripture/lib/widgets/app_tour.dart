import 'dart:math' as math;

import 'package:flutter/foundation.dart';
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
import 'sketch_border.dart';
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

class AppTourState extends State<AppTour> with SingleTickerProviderStateMixin {
  static const _seekAtLeast = .2, _stillFor = .05, _giveUpAfter = 1.6;
  static const _tapFailedAfter = 1.2;

  /// How long the card and the dark take to come and go, in seconds.
  static const _cardIn = .42, _cardOut = .15, _shadeIn = .5, _shadeOut = .36;

  /// The longest step an animation takes in one frame. After a slow frame it
  /// carries on from where it was instead of jumping ahead.
  static const _longestStep = 1 / 30;

  late final Ticker _ticker;
  Duration _lastTick = Duration.zero;

  /// Repaints the light on every frame without rebuilding the card.
  final _frame = ValueNotifier<double>(0);

  /// Everything moves on this one clock. 0 is gone and 1 is fully there.
  final _card = ValueNotifier<double>(0);
  double _shade = 0;
  bool _cardOpen = false;
  final _light = _Light();

  /// Whether the page below has come to rest, so the tour can begin.
  bool _started = false;
  bool _gone = false;

  var _stage = _Stage.seeking;

  /// Seconds spent in the current stage.
  double _inStage = 0;

  int _index = 0;

  /// The step on the card. It trails [_index] while the old card fades out.
  int _onCard = 0;

  Rect? _seen;
  double _stillSince = 0;
  bool _scrolled = false;

  /// Where the light belongs. Null means no light.
  Rect? _to;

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
    _card.dispose();
    super.dispose();
  }

  void _tick(Duration now) {
    final dt = (now - _lastTick).inMicroseconds / 1e6;
    _lastTick = now;
    if (_gone) return;
    if (!_started) {
      if (!_homeAtRest) return;
      setState(() => _started = true);
    }
    _inStage += dt;
    _sinceMiss += dt;

    switch (_stage) {
      case _Stage.seeking:
        _seek(dt);
      case _Stage.shown:
        _follow();
      case _Stage.tapped:
        if (_inStage >= _reactFor && _hasReacted && _card.value == 0) {
          _next();
        } else if (_inStage >= _tapFailedAfter) {
          // The button did not take the tap: ask again.
          _show(_to);
        }
      case _Stage.done:
        break;
    }
    _animate(math.min(dt, _longestStep));
  }

  /// Nothing moves while the page with the tabs is still sliding or fading in.
  bool get _homeAtRest => widget.home.animation?.isCompleted ?? true;

  void _animate(double dt) {
    double toward(double value, bool up, double rise, double fall) =>
        _reduceMotion
            ? (up ? 1 : 0)
            : (value + (up ? dt / rise : -dt / fall)).clamp(0.0, 1.0);

    _card.value = toward(_card.value, _cardOpen, _cardIn, _cardOut);
    _shade = toward(_shade, _stage != _Stage.done, _shadeIn, _shadeOut);
    _light.move(_to, _reduceMotion ? null : dt);
    _frame.value += dt;

    if (_stage == _Stage.done && _shade == 0) {
      _gone = true;
      widget.onGone();
    }
  }

  /// Time to see what a tap did: a verse changes, or a heart fills.
  double get _reactFor => _step.action == TourAction.tryIt ? .4 : 0;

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
    // The next card is laid out while none is visible, so that no frame of its
    // entrance has to wait for that.
    if (_onCard != _index && _card.value == 0) {
      setState(() {
        _onCard = _index;
        _hint = _step.action != TourAction.read && !_wouldUnsave;
        _button = !_leadsSomewhere;
      });
      return;
    }
    final ready = _onCard == _index && _inStage >= _seekAtLeast;
    if (_step.spots.isEmpty) {
      _to = null;
      if (ready) _show(null);
      return;
    }
    final rect = _measure();
    if (rect != null) {
      // The light sets off at once and follows the place if it still moves.
      _to = rect;
      if (!_scrolled) {
        _scrolled = true;
        if (_step.onPage) _scrollTo(_step.spots.first);
      }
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
    if (ready && (found || _inStage >= _giveUpAfter)) _show(rect);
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
    setState(() {
      _enter(_Stage.shown);
      _onCard = _index;
      _to = rect;
      _tappable =
          rect != null && _step.action != TourAction.read && !_wouldUnsave;
      _hint = _tappable;
      _button = !_leadsSomewhere || rect == null;
      _anchor = rect;
      _cardOpen = true;
    });
  }

  void _onTap() {
    setState(() {
      _enter(_Stage.tapped);
      _cardOpen = false;
    });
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
      // Here a page that a tap should have opened never did: skip its steps.
      _next(leavePage: _step.action == TourAction.openPage);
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
      _cardOpen = false;
    });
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
    setState(() {
      _enter(_Stage.done);
      _to = null;
      _tappable = false;
      _cardOpen = false;
    });
    _closePages();
    widget.onFinished();
  }

  /// The system back button while the tabs are in front.
  void skip() => _finish();

  // Drawing -------------------------------------------------------------------

  /// Where the light is right now.
  @visibleForTesting
  Rect? get light => _light.rect;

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
        if (_started)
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

/// The lit area. Each edge moves like a damped spring, so it sets off and lands
/// softly, and can be sent somewhere else at any moment without a jolt.
class _Light {
  static const _stiffness = 13.0;

  /// Left, top, right and bottom, with their speeds.
  final _at = List.filled(4, 0.0), _speed = List.filled(4, 0.0);
  bool _on = false;

  Rect? get rect => _on && _at[2] - _at[0] >= 1 && _at[3] - _at[1] >= 1
      ? Rect.fromLTRB(_at[0], _at[1], _at[2], _at[3])
      : null;

  /// Moves towards [target] for [dt] seconds, or straight there if it is null.
  /// The light opens from a point, and without a target closes to one.
  void move(Rect? target, double? dt) {
    if (target == null && !_on) return;
    if (dt == null) {
      _on = target != null;
      if (target != null) _set(target);
      return;
    }
    if (!_on) {
      _on = true;
      _set(Rect.fromCenter(center: target!.center, width: 0, height: 0));
    }
    final x = (_at[0] + _at[2]) / 2, y = (_at[1] + _at[3]) / 2;
    final goal = target == null
        ? [x, y, x, y]
        : [target.left, target.top, target.right, target.bottom];
    final decay = math.exp(-_stiffness * dt);
    var resting = true;
    for (var i = 0; i < 4; i++) {
      final off = _at[i] - goal[i];
      final pull = (_speed[i] + _stiffness * off) * dt;
      _speed[i] = (_speed[i] - _stiffness * pull) * decay;
      _at[i] = goal[i] + (off + pull) * decay;
      if ((_at[i] - goal[i]).abs() > .1 || _speed[i].abs() > 2) resting = false;
    }
    if (!resting) return;
    _on = target != null;
    if (target != null) _set(target);
  }

  void _set(Rect rect) {
    _at.setAll(0, [rect.left, rect.top, rect.right, rect.bottom]);
    _speed.fillRange(0, 4, 0);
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

  /// Takes vertical drags away from the page below, or a list there could be
  /// scrolled until the lit place is gone. Sideways a row may still scroll.
  final _hold = VerticalDragGestureRecognizer()..onStart = (_) {};

  @override
  void dispose() {
    _hold.dispose();
    super.dispose();
  }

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
        _hold.addPointer(event);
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
    final shade = Curves.easeInOut.transform(tour._shade);
    final scrim = Paint()
      ..color =
          const Color(0xFF0E0B08).withValues(alpha: (dark ? .8 : .66) * shade);

    final light = tour._light.rect;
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

    canvas.drawDRRect(RRect.fromRectAndRadius(screen, Radius.zero), shape(0), scrim);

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
        // They grow out of nothing and arrive together with the card.
        final alpha = .7 * (1 - t) * math.min(1, t * 8) * tour._card.value;
        ring(20 * Curves.easeOut.transform(t), alpha, 1.6);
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
  final ValueListenable<double> entrance;
  final ValueListenable<double> time;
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

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final first = index == 0;
    final last = index == tourSteps.length - 1;

    // A sheet of paper with a pen line around it, like the drawings. Every step
    // has a slightly different one.
    final card = Material(
      color: colors.bg,
      surfaceTintColor: Colors.transparent,
      shape: SketchBorder(
        side: BorderSide(color: colors.ink, width: 1.6),
        seed: index + 1,
        shadow: true,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The pen goes on by one step as the card appears.
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 12, 22, 0),
            child: RepaintBoundary(
              child: CustomPaint(
                size: const Size(double.infinity, 6),
                painter: _ProgressPainter(index, entrance, colors),
              ),
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              // A fresh step starts at the top.
              key: ValueKey(index),
              padding: const EdgeInsets.fromLTRB(22, 10, 22, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (first || last) ...[
                    // Already finished: drawing it stroke by stroke takes too
                    // much of each frame while the card is moving.
                    const Center(
                      child: SizedBox(
                        width: 190,
                        child: PenDrawing(novenaDove, drawn: true),
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                  Text(
                      step.chapter.by(hr),
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontSize: 11,
                        letterSpacing: 3,
                        fontWeight: FontWeight.w600,
                        color: colors.accent,
                      ),
                    ),
                  const SizedBox(height: 6),
                  Semantics(
                      header: true,
                      child: Text(
                        step.title.by(hr),
                        style: theme.textTheme.headlineMedium
                            ?.copyWith(fontSize: 25, height: 1.15),
                      ),
                    ),
                  const SizedBox(height: 8),
                  Text(
                      step.body.by(hr),
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontSize: 15,
                        height: 1.5,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  if (tapHint) ...[
                    const SizedBox(height: 12),
                    _hint(theme, colors),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 4, 18, 13),
            child: Row(
              children: [
                if (!last)
                  TextButton(
                    onPressed: onSkip,
                    style: TextButton.styleFrom(
                      foregroundColor: colors.muted,
                      minimumSize: const Size(48, 48),
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                    ),
                    child: Text(hr ? 'Preskoči' : 'Skip'),
                  ),
                const Spacer(),
                if (button)
                  FilledButton(
                    onPressed: onButton,
                    style: FilledButton.styleFrom(
                      shape: SketchBorder(
                        side: BorderSide(color: colors.ink, width: 1.3),
                        seed: index + 50,
                      ),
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
      child: AnimatedBuilder(
        animation: entrance,
        // Painted once; the entrance only moves and fades the finished picture.
        // It never scales, because that redraws the letters on every frame.
        child: RepaintBoundary(child: card),
        builder: (context, child) {
          final t = Curves.easeOutCubic.transform(entrance.value);
          return Opacity(
            opacity: t,
            child: Transform.translate(
                offset: Offset(0, 18 * (1 - t)), child: child),
          );
        },
      ),
    );
  }

  Widget _hint(ThemeData theme, AppColors colors) => Row(
        children: [
          // Bobs in a layer of its own, or the whole card would be repainted.
          RepaintBoundary(
              child: AnimatedBuilder(
            animation: time,
            child: RepaintBoundary(
                child: Icon(Icons.touch_app_outlined,
                    size: 20, color: colors.accent)),
            builder: (context, child) => Transform.translate(
              offset:
                  Offset(0, reduceMotion ? 0 : 2.5 * math.sin(time.value * 5)),
              child: child,
            ),
          )),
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

/// How far the tour has come: a faint pencil line with a pen line over it.
class _ProgressPainter extends CustomPainter {
  final int index;
  final ValueListenable<double> entrance;
  final AppColors colors;

  _ProgressPainter(this.index, this.entrance, this.colors)
      : super(repaint: entrance);

  @override
  void paint(Canvas canvas, Size size) {
    final pen = HandPen(canvas, colors);
    final line = [
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
    ];
    pen.line(line, width: 1, alpha: .3, single: true, seed: 3);
    pen.line(
      line,
      width: 2.2,
      accent: true,
      amount: (index + Curves.easeInOut.transform(entrance.value)) /
          tourSteps.length,
      seed: 4,
    );
  }

  @override
  bool shouldRepaint(_ProgressPainter old) =>
      old.index != index || old.entrance != entrance || old.colors != colors;
}
