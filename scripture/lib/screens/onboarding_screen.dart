import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/settings_provider.dart';
import '../providers/verse_provider.dart';
import '../services/haptics.dart';
import '../theme/app_theme.dart';
import '../widgets/app_tour.dart';
import 'main_shell.dart';

/// The three onboarding steps, shown one at a time.
enum OnboardingScene { welcome, daily, reading }

/// First-launch onboarding, Apple-style: one static screen at a time (never
/// scrolls), a large centred title, soft gradient blobs that drift between
/// steps, page dots and a single pill button fixed at the bottom. The steps
/// and the save-on-finish behaviour are unchanged — only the presentation is
/// new: no bordered illustration cards, no icon clutter.
class OnboardingScreen extends StatefulWidget {
  static const completedPreference = 'onboarding_complete';

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with TickerProviderStateMixin {
  final _name = TextEditingController();

  /// Owned here (never recreated) so the field's focus survives rebuilds
  /// while the keyboard animates in on device.
  final _nameFocus = FocusNode();

  /// Drives the continuous ambient drift of the background color fields so
  /// the whole gradient is always slowly moving, even between step changes.
  /// Repeats without reversing; drift paths use integer frequencies so the
  /// loop is seamless.
  late final AnimationController _driftCtrl;

  /// Drives the background's glide between steps: anchor positions and
  /// field colors are lerped from their previous values to the new step's
  /// over this controller, entirely through transforms (never layout), so
  /// the transition stays on the compositor and cannot jank.
  late final AnimationController _sceneCtrl;

  /// Merged listenable so each background field rebuilds once per frame
  /// for both drift and step transitions.
  late final Listenable _driftAndScene;

  /// Resolved background targets. Anchors are fractions of the screen
  /// size; colors are resolved per brightness. Both are captured as
  /// "from" the moment a step change starts (including mid-glide, so an
  /// interrupted transition resumes instead of snapping).
  List<(double, double)> _fromAnchors = const [];
  List<(double, double)> _toAnchors = const [];
  List<Color> _fromColors = const [];
  List<Color> _toColors = const [];
  bool _dark = false;

  /// Whether [_fromColors]/[_toColors] have been resolved yet (they need
  /// the theme, so they are initialized in [didChangeDependencies], which
  /// always runs before the first build).
  bool _paletteReady = false;

  OnboardingScene _scene = OnboardingScene.welcome;
  late String _language;
  bool _saving = false;
  bool _saveFailed = false;

  /// Whether per-element entrance animations (_reveal) should play.
  /// True only on the initial load; page switches are animated solely by
  /// the AnimatedSwitcher so the two systems never run on top of each
  /// other (which caused a visible flash followed by a restarted animation).
  bool _animateContent = true;

  /// Direction of the last page change (1 forward, -1 back). Slides the
  /// incoming page in from the side it is travelling towards.
  int _direction = 1;

  bool get _hr => _language == 'hr';
  bool get _isWelcome => _scene == OnboardingScene.welcome;
  bool get _isLast => _scene == OnboardingScene.reading;

  @override
  void initState() {
    super.initState();
    _language = context.read<VerseProvider>().currentLanguage;
    _driftCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
    )..repeat();
    _sceneCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _driftAndScene = Listenable.merge([_driftCtrl, _sceneCtrl]);
    _fromAnchors = _toAnchors = _anchorsFor(OnboardingScene.welcome);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The palette is resolved here, never in initState: inherited lookups
    // like Theme.of are not allowed there. A system light/dark flip while
    // onboarding is showing re-resolves the colors; mid-glide the new
    // colors apply from the next step change.
    final dark = Theme.of(context).brightness == Brightness.dark;
    if (!_paletteReady) {
      _paletteReady = true;
      _dark = dark;
      _fromColors = _toColors = _colorsFor(_scene, dark);
    } else if (dark != _dark) {
      _dark = dark;
      if (!_sceneCtrl.isAnimating) {
        _fromColors = _toColors = _colorsFor(_scene, dark);
      }
    }
  }

  @override
  void dispose() {
    _driftCtrl.dispose();
    _sceneCtrl.dispose();
    _name.dispose();
    _nameFocus.dispose();
    super.dispose();
  }

  /// Anchor points (fractions of width/height) spread over the entire
  /// screen so color reaches every region, per step.
  static List<(double, double)> _anchorsFor(OnboardingScene scene) {
    return switch (scene) {
      OnboardingScene.welcome => const [
          (0.10, 0.05),
          (0.90, 0.20),
          (0.25, 0.90),
          (0.85, 0.75),
        ],
      OnboardingScene.daily => const [
          (0.90, 0.05),
          (0.05, 0.25),
          (0.80, 0.85),
          (0.15, 0.95),
        ],
      OnboardingScene.reading => const [
          (0.15, 0.15),
          (0.85, 0.05),
          (0.10, 0.80),
          (0.90, 0.90),
        ],
    };
  }

  /// Field colors per step, all from the app's warm paper family: blush and
  /// sand (welcome), peach sunrise (daily), clay and dusty rose (reading).
  /// Night uses deep rosewood and umber versions of the same tones. They are
  /// strong enough to show against the base wash while text keeps contrast.
  static List<Color> _colorsFor(OnboardingScene scene, bool dark) {
    return switch (scene) {
      OnboardingScene.welcome => dark
          ? const [
              Color(0xFF783E38),
              Color(0xFF684539),
              Color(0xFF733A46),
              Color(0xFF5A4235),
            ]
          : const [
              Color(0xFFF0B8AE),
              Color(0xFFF3DDBB),
              Color(0xFFE8AFA6),
              Color(0xFFF7D6CC),
            ],
      OnboardingScene.daily => dark
          ? const [
              Color(0xFF7E4430),
              Color(0xFF6A4636),
              Color(0xFF743830),
              Color(0xFF6B3D46),
            ]
          : const [
              Color(0xFFF5C3A6),
              Color(0xFFF6DFB6),
              Color(0xFFEBAA9F),
              Color(0xFFF6CCC8),
            ],
      OnboardingScene.reading => dark
          ? const [
              Color(0xFF5E4638),
              Color(0xFF6B3C42),
              Color(0xFF604539),
              Color(0xFF693A35),
            ]
          : const [
              Color(0xFFE6C3AC),
              Color(0xFFF0C4C0),
              Color(0xFFEAD5B8),
              Color(0xFFE9BDB4),
            ],
    };
  }

  /// Secondary text on the colored background. Plain [AppColors.muted] is
  /// tuned for the page background and is too faint over the rose fields.
  static Color _softInk(AppColors colors) =>
      Color.lerp(colors.muted, colors.ink, 0.6)!;

  void _move(int offset) {
    FocusScope.of(context).unfocus();
    Haptics.light();
    final next = OnboardingScene.values[_scene.index + offset];
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    // Freeze wherever the background currently is (even mid-glide) so an
    // interrupted transition resumes from there instead of snapping.
    final t = Curves.easeInOutCubic.transform(_sceneCtrl.value);
    final fromAnchors = [
      for (var i = 0; i < 4; i++)
        (
          _fromAnchors[i].$1 + (_toAnchors[i].$1 - _fromAnchors[i].$1) * t,
          _fromAnchors[i].$2 + (_toAnchors[i].$2 - _fromAnchors[i].$2) * t,
        ),
    ];
    final fromColors = [
      for (var i = 0; i < 4; i++) Color.lerp(_fromColors[i], _toColors[i], t)!,
    ];
    setState(() {
      _direction = offset.sign;
      _scene = next;
      _saveFailed = false;
      _animateContent = false;
      _fromAnchors = fromAnchors;
      _toAnchors = _anchorsFor(next);
      _fromColors = fromColors;
      _toColors = _colorsFor(next, _dark);
    });
    if (reduceMotion) {
      _sceneCtrl.value = 1;
    } else {
      _sceneCtrl.forward(from: 0);
    }
  }

  void _next() {
    if (_isLast) {
      _finish();
    } else if (!_isWelcome || _name.text.trim().isNotEmpty) {
      _move(1);
    }
  }

  Future<void> _finish() async {
    if (_saving) return;

    final settings = context.read<SettingsProvider>();
    final verses = context.read<VerseProvider>();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    setState(() {
      _saving = true;
      _saveFailed = false;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      await settings.setDisplayName(_name.text);
      await verses.setLanguage(_language);
      await prefs.setBool(AppTour.pendingPreference, true);
      if (!await prefs.setBool(OnboardingScreen.completedPreference, true)) {
        throw StateError('Could not save onboarding completion.');
      }
    } catch (error, stackTrace) {
      debugPrint('Could not complete onboarding: $error\n$stackTrace');
      if (mounted) {
        setState(() {
          _saving = false;
          _saveFailed = true;
        });
      }
      return;
    }

    if (!mounted) return;
    Haptics.light();
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 440),
        pageBuilder: (_, __, ___) => const MainShell(withTour: true),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    // Flips exactly once per keyboard show/hide (true from the first frame
    // of the IME sliding in until it is fully gone). Everything that reacts
    // to it animates, so this single flip never reads as a jump.
    final keyboardOpen = keyboardInset > 0;
    final systemPadding = MediaQuery.paddingOf(context);
    // The page's height with the keyboard down. Size classes (compact,
    // tight, ...) are derived from this stable figure, never from the live
    // constraints: those shrink frame by frame while the keyboard animates,
    // and crossing several thresholds mid-animation made the content jump
    // in steps. Subtracts the top bar (44), the column padding (16), the
    // page dots (27) and the button (56).
    final restingHeight = MediaQuery.sizeOf(context).height -
        systemPadding.top -
        systemPadding.bottom -
        44 -
        16 -
        27 -
        56;

    return PopScope(
      canPop: _isWelcome && !_saving,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop || _saving) return;
        // Back while the keyboard is up only dismisses the keyboard; it
        // must never navigate away from the step being shown.
        if (MediaQuery.viewInsetsOf(context).bottom > 0) {
          FocusScope.of(context).unfocus();
          return;
        }
        if (!_isWelcome) _move(-1);
      },
      child: Scaffold(
        // The body never resizes for the IME: the background stays
        // full-screen and untouched while the keyboard animates, and only
        // the content column is padded up. Letting the Scaffold resize
        // re-laid-out and re-rasterized the entire background on every
        // frame of the keyboard animation, which read as stutter.
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            _background(context, reduceMotion),
            // SafeArea with a max() on the bottom: the IME inset already
            // includes the system navigation area, so the two must not be
            // added together.
            Padding(
              padding: EdgeInsets.only(
                left: systemPadding.left,
                top: systemPadding.top,
                right: systemPadding.right,
                bottom: math.max(systemPadding.bottom, keyboardInset),
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 480),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(32, 4, 32, 12),
                    child: Column(
                      children: [
                        _topBar(context),
                        Expanded(
                          child: AnimatedSwitcher(
                            duration: reduceMotion
                                ? Duration.zero
                                : const Duration(milliseconds: 420),
                            switchInCurve: Curves.easeOutCubic,
                            switchOutCurve: Curves.easeInCubic,
                            transitionBuilder: (child, animation) {
                              final slide = Tween<Offset>(
                                begin: Offset(0.07 * _direction, 0),
                                end: Offset.zero,
                              ).animate(animation);
                              return FadeTransition(
                                opacity: animation,
                                child: SlideTransition(
                                  position: slide,
                                  child: child,
                                ),
                              );
                            },
                            // The outgoing page is deliberately not laid
                            // out: it cuts instantly so no ghost of the
                            // previous step fades out over the incoming
                            // one. Only the incoming page animates (fade +
                            // slide via transitionBuilder) over the
                            // continuously drifting ambient background.
                            layoutBuilder: (current, previous) => Stack(
                              children: [
                                if (current != null)
                                  Positioned.fill(child: current),
                              ],
                            ),
                            child: _page(
                              context,
                              restingHeight: restingHeight,
                              keyboardOpen: keyboardOpen,
                              reduceMotion: reduceMotion,
                            ),
                          ),
                        ),
                        _footer(context, reduceMotion, keyboardOpen),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Full-screen ambient mesh, not discrete orbs: an opaque base wash plus
  /// four huge soft color fields spread over the whole screen, their radial
  /// gradients falling off to zero so no circular edge is ever visible —
  /// the entire background reads as one living gradient.
  ///
  /// Performance notes (this screen used to stutter badly):
  /// - There is no runtime [ImageFilter.blur]. A sigma-45 blur over four
  ///   screen-sized discs was re-rasterized every frame and was the main
  ///   cause of the "staircase" motion; a multi-stop radial gradient gives
  ///   the same soft falloff for a fraction of the cost.
  /// - Each disc is rasterized once into its own layer ([RepaintBoundary]);
  ///   every frame only moves and scales that cached texture through
  ///   [Transform], which the compositor handles without repainting.
  /// - Step changes lerp anchors and colors through [_sceneCtrl] inside the
  ///   same transform — no [AnimatedPositioned], so no per-frame layout.
  /// Field centers drift on seamless Lissajous paths (integer frequencies,
  /// distinct phases) with a subtle scale pulse. [reduceMotion] freezes all
  /// drift and jumps straight to each step's target.
  Widget _background(BuildContext context, bool reduceMotion) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    final alpha = dark ? 0.72 : 0.88;
    final fieldSize = math.max(width * 1.7, height * 0.95);
    // Wide, slow travel: each field sweeps roughly a quarter of the screen
    // so the motion reads as a living gradient, not a faint shimmer.
    final driftX = width * 0.24;
    final driftY = height * 0.15;
    // Integer frequency pairs + fixed phases: organic, never in sync, and
    // perfectly seamless across the controller loop.
    const freqs = [(1, 1), (1, 2), (2, 1), (2, 2)];
    const phases = [0.0, 1.7, 3.4, 5.1];

    double sceneT() =>
        reduceMotion ? 1.0 : Curves.easeInOutCubic.transform(_sceneCtrl.value);

    /// One soft color field, rasterized once and then only transformed.
    Widget disc(Color color) => RepaintBoundary(
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                // Holds full strength over a wider core, then falls off
                // smoothly to zero so no edge is ever visible.
                colors: [
                  color.withValues(alpha: alpha),
                  color.withValues(alpha: alpha * 0.86),
                  color.withValues(alpha: alpha * 0.58),
                  color.withValues(alpha: alpha * 0.24),
                  color.withValues(alpha: 0),
                ],
                stops: const [0, 0.25, 0.50, 0.76, 1.0],
              ),
            ),
          ),
        );

    Widget field(int i) {
      // The box is laid out once, centered on the stack origin; everything
      // that moves happens in the transform below.
      return Positioned(
        left: -fieldSize / 2,
        top: -fieldSize / 2,
        width: fieldSize,
        height: fieldSize,
        child: reduceMotion
            ? Transform.translate(
                offset: Offset(
                  _toAnchors[i].$1 * width,
                  _toAnchors[i].$2 * height,
                ),
                child: disc(_toColors[i]),
              )
            : AnimatedBuilder(
                animation: _driftAndScene,
                builder: (context, _) {
                  final t = _driftCtrl.value * 2 * math.pi;
                  final st = sceneT();
                  final ax = _fromAnchors[i].$1 +
                      (_toAnchors[i].$1 - _fromAnchors[i].$1) * st;
                  final ay = _fromAnchors[i].$2 +
                      (_toAnchors[i].$2 - _fromAnchors[i].$2) * st;
                  final color = Color.lerp(_fromColors[i], _toColors[i], st)!;
                  final (fx, fy) = freqs[i];
                  final dx = driftX * math.sin(t * fx + phases[i]);
                  final dy = driftY * math.cos(t * fy + phases[i] * 1.7);
                  // Breathing scale plus an independent x/y squash, so
                  // each field morphs like a soft blob instead of staying
                  // a perfect circle.
                  final scale = 1 + 0.12 * math.sin(t * fx + phases[i] * 1.3);
                  final squash = 0.10 * math.sin(t * fy + phases[i] * 0.7);
                  return Transform.translate(
                    offset: Offset(ax * width + dx, ay * height + dy),
                    child: Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.diagonal3Values(
                        scale * (1 + squash),
                        scale * (1 - squash),
                        1,
                      ),
                      child: disc(color),
                    ),
                  );
                },
              ),
      );
    }

    return Positioned.fill(
      child: ExcludeSemantics(
        child: IgnorePointer(
          // Isolates the always-drifting background into its own layer:
          // its per-frame repaints never touch the content subtree, and
          // content relayouts (keyboard, typing) never repaint it.
          child: RepaintBoundary(
            child: Stack(
              children: [
                // Opaque base wash so no region is ever left flat.
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: dark
                            ? const [Color(0xFF151310), Color(0xFF0F0D0B)]
                            : const [Color(0xFFF8F1E3), Color(0xFFF0E5D1)],
                      ),
                    ),
                  ),
                ),
                for (var i = 0; i < 4; i++) field(i),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;

    return SizedBox(
      height: 44,
      child: Row(
        children: [
          PopupMenuButton<String>(
            enabled: !_saving,
            padding: EdgeInsets.zero,
            initialValue: _language,
            tooltip: _hr ? 'Jezik' : 'Language',
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onSelected: (language) {
              if (language == _language) return;
              Haptics.select();
              setState(() => _language = language);
            },
            itemBuilder: (_) => const [
              PopupMenuItem(value: 'en', child: Text('English')),
              PopupMenuItem(value: 'hr', child: Text('Hrvatski')),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    _language.toUpperCase(),
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(width: 3),
                  Icon(Icons.expand_more, size: 15, color: _softInk(colors)),
                ],
              ),
            ),
          ),
          const Spacer(),
          TextButton(
            onPressed: _saving
                ? null
                : _isWelcome
                    ? () {
                        _name.clear();
                        _move(1);
                      }
                    : () => _move(-1),
            style: TextButton.styleFrom(
              foregroundColor: _softInk(colors),
              disabledForegroundColor: _softInk(colors).withValues(alpha: 0.4),
              minimumSize: const Size(48, 44),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              textStyle: theme.textTheme.labelLarge?.copyWith(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),
            child: Text(_isWelcome
                ? (_hr ? 'Preskoči' : 'Skip for now')
                : (_hr ? 'Natrag' : 'Back')),
          ),
        ],
      ),
    );
  }

  /// One static page, centred in whatever height is available. Sizes step
  /// down on short screens so the content always fits without scrolling.
  ///
  /// The size class comes from [restingHeight] (keyboard down), so it is
  /// constant while the keyboard animates. The keyboard itself only
  /// collapses the welcome page's secondary lines, animated. As a last
  /// resort a page that is momentarily taller than its area (e.g. the next
  /// step appearing while the keyboard is still sliding away) is scaled
  /// down smoothly instead of overflowing.
  Widget _page(
    BuildContext context, {
    required double restingHeight,
    required bool keyboardOpen,
    required bool reduceMotion,
  }) {
    final compact = restingHeight < 540;
    final tight = restingHeight < 360;
    final extreme = restingHeight < 300;
    // Secondary descriptions step aside on very short screens so the
    // primary content (title, verse/rows, action) always fits.
    final short = restingHeight < 430;
    final titleSize = tight ? 24.0 : (compact ? 32.0 : 44.0);
    final gapAfterTitle = tight ? 10.0 : (compact ? 14.0 : 20.0);

    final content = switch (_scene) {
      OnboardingScene.welcome => _welcomePage(
          context,
          compact: compact,
          tight: tight,
          extreme: extreme,
          titleSize: titleSize,
          gapAfterTitle: gapAfterTitle,
          keyboardOpen: keyboardOpen,
          reduceMotion: reduceMotion,
        ),
      OnboardingScene.daily => _dailyPage(
          context,
          compact: compact,
          tight: tight,
          extreme: extreme,
          short: short,
          titleSize: titleSize,
          gapAfterTitle: gapAfterTitle,
          reduceMotion: reduceMotion,
        ),
      OnboardingScene.reading => _readingPage(
          context,
          compact: compact,
          tight: tight,
          extreme: extreme,
          short: short,
          titleSize: titleSize,
          gapAfterTitle: gapAfterTitle,
          reduceMotion: reduceMotion,
        ),
    };

    return LayoutBuilder(
      key: ValueKey(_scene),
      builder: (context, constraints) => Center(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(width: constraints.maxWidth, child: content),
        ),
      ),
    );
  }

  Widget _welcomePage(
    BuildContext context, {
    required bool compact,
    required bool tight,
    required bool extreme,
    required double titleSize,
    required double gapAfterTitle,
    required bool keyboardOpen,
    required bool reduceMotion,
  }) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = _hr;

    final motion =
        reduceMotion ? Duration.zero : const Duration(milliseconds: 300);

    // The element tree is identical with the keyboard up or down: lines
    // collapse in place (animated) instead of being removed, so the name
    // field never loses focus mid-typing and nothing jumps. The title keeps
    // its size on purpose: shrinking it would re-wrap it mid-animation.
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Collapse(
          show: !tight && !keyboardOpen,
          duration: motion,
          child: Padding(
            padding: EdgeInsets.only(bottom: compact ? 16 : 22),
            child: _reveal(
              start: 0,
              reduceMotion: reduceMotion,
              child: _eyebrow(context, 'SCRIPTURE'),
            ),
          ),
        ),
        _reveal(
          start: 0.06,
          reduceMotion: reduceMotion,
          child: _title(
            context,
            hr ? 'Kako da te oslovljavamo?' : 'What should we call you?',
            titleSize,
          ),
        ),
        _Collapse(
          show: !keyboardOpen && !extreme,
          duration: motion,
          child: Padding(
            padding: EdgeInsets.only(top: gapAfterTitle),
            child: _reveal(
              start: 0.14,
              reduceMotion: reduceMotion,
              child: _description(
                context,
                hr
                    ? 'Tvoje ime ostaje na ovom uređaju. Koristimo ga samo za osobne pozdrave.'
                    : 'Your first name stays on this device and is only used for personal greetings.',
                fontSize: compact ? 13.5 : 15,
              ),
            ),
          ),
        ),
        _AnimatedGap(
          height: keyboardOpen ? 20 : (tight ? 12 : (compact ? 20 : 30)),
          duration: motion,
        ),
        _reveal(
          start: 0.22,
          reduceMotion: reduceMotion,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: AutofillGroup(
              child: TextField(
                key: const ValueKey('onboarding-name-field'),
                controller: _name,
                focusNode: _nameFocus,
                maxLength: SettingsProvider.displayNameMaxLength,
                autofillHints: const [AutofillHints.givenName],
                autocorrect: false,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                keyboardType: TextInputType.name,
                textAlign: TextAlign.center,
                cursorColor: colors.accent,
                style: theme.textTheme.labelLarge?.copyWith(fontSize: 16),
                onSubmitted: (_) => _next(),
                decoration: InputDecoration(
                  hintText: hr ? 'Tvoje ime' : 'Your first name',
                  hintStyle: theme.textTheme.labelLarge?.copyWith(
                    fontSize: 16,
                    color: colors.muted.withValues(alpha: 0.7),
                  ),
                  counterText: '',
                  filled: true,
                  fillColor: colors.surface,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: tight ? 13 : 16,
                  ),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(28)),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(28)),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: const BorderRadius.all(Radius.circular(28)),
                    borderSide: BorderSide(color: colors.accent, width: 1.2),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _dailyPage(
    BuildContext context, {
    required bool compact,
    required bool tight,
    required bool extreme,
    required bool short,
    required double titleSize,
    required double gapAfterTitle,
    required bool reduceMotion,
  }) {
    final theme = Theme.of(context);
    final hr = _hr;
    final name = _name.text.trim();
    final greeting = name.isEmpty ? '' : (hr ? 'Bok, $name. ' : 'Hi, $name. ');
    final verse = hr
        ? 'Riječ je tvoja svjetiljka nozi mojoj i svjetlost stazi mojoj.'
        : 'Thy word is a lamp unto my feet, and a light unto my path.';
    final verseSize = tight ? 19.0 : (compact ? 20.0 : 28.0);
    final showSun = !compact && !tight;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Visibility(
          visible: !tight,
          maintainState: true,
          child: _reveal(
            start: 0,
            reduceMotion: reduceMotion,
            child: _eyebrow(context, hr ? 'STIH DANA' : 'VERSE OF THE DAY'),
          ),
        ),
        SizedBox(height: tight ? 0 : (compact ? 14 : 20)),
        _reveal(
          start: 0.06,
          reduceMotion: reduceMotion,
          child: _title(
            context,
            hr ? 'Riječ za danas.' : 'A word for today.',
            titleSize,
          ),
        ),
        if (showSun) ...[
          const SizedBox(height: 26),
          _reveal(
            start: 0.14,
            reduceMotion: reduceMotion,
            child: const Center(child: _SunArc()),
          ),
        ],
        SizedBox(height: showSun ? 22 : (tight ? 14 : (compact ? 16 : 24))),
        _verseWords(
          context,
          verse,
          theme.textTheme.bodyLarge?.copyWith(
            fontSize: verseSize,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w500,
            height: 1.32,
          ),
          reduceMotion,
        ),
        SizedBox(height: tight ? 10 : (compact ? 12 : 14)),
        _reveal(
          start: 0.52,
          reduceMotion: reduceMotion,
          child: Text(
            hr ? 'PSALAM 119,105' : 'PSALM 119:105',
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: _softInk(context.colors),
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 2.4,
            ),
          ),
        ),
        SizedBox(height: extreme ? 0 : gapAfterTitle + 2),
        Visibility(
          visible: !extreme && !short,
          maintainState: true,
          child: _reveal(
            start: 0.58,
            reduceMotion: reduceMotion,
            child: _description(
              context,
              hr
                  ? '${greeting}Svaki dan čeka te novi stih. Za sljedeći dodirni strelicu, a omiljene spremi dodirom na srce.'
                  : '${greeting}A new verse awaits each day. Tap the arrow for another, or the heart to save a favorite.',
              fontSize: compact ? 13.5 : 15,
            ),
          ),
        ),
      ],
    );
  }

  /// The verse as a stagger of words rising in one after another — the
  /// typographic centrepiece of the daily page, no illustration card.
  Widget _verseWords(
    BuildContext context,
    String verse,
    TextStyle? style,
    bool reduceMotion,
  ) {
    final words = verse.split(' ');
    return MergeSemantics(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 7,
        runSpacing: 2,
        children: [
          for (var i = 0; i < words.length; i++)
            _reveal(
              start: (0.18 + i * 0.04).clamp(0.0, 0.7).toDouble(),
              reduceMotion: reduceMotion,
              child: Text(words[i], style: style),
            ),
        ],
      ),
    );
  }

  Widget _readingPage(
    BuildContext context, {
    required bool compact,
    required bool tight,
    required bool extreme,
    required bool short,
    required double titleSize,
    required double gapAfterTitle,
    required bool reduceMotion,
  }) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = _hr;
    final rows = hr
        ? [
            ('01', 'Bilo koje poglavlje', 'otvori Bibliju i čitaj gdje želiš.'),
            (
              '02',
              'Biblija u godinu dana',
              'tri čitanja dnevno, tvojim ritmom.'
            ),
            ('03', 'Molitve', 'miran trenutak kad god ti zatreba.'),
          ]
        : [
            ('01', 'Any chapter', 'open the Bible and read anywhere.'),
            ('02', 'The Bible in a year', 'three readings a day, your pace.'),
            ('03', 'Prayers', 'a quiet moment whenever you need one.'),
          ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _reveal(
          start: 0.06,
          reduceMotion: reduceMotion,
          child: _title(
            context,
            hr ? 'Čitaj svojim ritmom.' : 'Read at your own pace.',
            titleSize,
          ),
        ),
        SizedBox(height: extreme ? 0 : gapAfterTitle),
        Visibility(
          visible: !extreme && !short,
          maintainState: true,
          child: _reveal(
            start: 0.14,
            reduceMotion: reduceMotion,
            child: _description(
              context,
              hr
                  ? 'Sve je tu kad poželiš — ništa te ne zaključava.'
                  : "Everything is here when you're ready — nothing locks you in.",
            ),
          ),
        ),
        SizedBox(height: extreme ? 0 : (tight ? 18 : 28)),
        for (var i = 0; i < rows.length; i++)
          _reveal(
            start: 0.2 + i * 0.12,
            reduceMotion: reduceMotion,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: colors.ink.withValues(alpha: 0.16),
                    width: 0.8,
                  ),
                ),
              ),
              padding:
                  EdgeInsets.fromLTRB(8, tight ? 11 : 14, 8, tight ? 11 : 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 36,
                    child: Text(
                      rows[i].$1,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: _softInk(colors),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text.rich(
                      TextSpan(
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontSize: tight ? 14 : 15,
                          height: 1.45,
                          fontWeight: FontWeight.w400,
                        ),
                        children: [
                          TextSpan(
                            text: rows[i].$2,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(text: ' — ${rows[i].$3}'),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }

  Widget _eyebrow(BuildContext context, String text) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: _softInk(context.colors),
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 3.2,
            height: 1.2,
          ),
    );
  }

  Widget _title(BuildContext context, String text, double fontSize) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Semantics(
        header: true,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontSize: fontSize,
                height: 1.08,
                letterSpacing: -0.6,
              ),
        ),
      ),
    );
  }

  Widget _description(BuildContext context, String text,
      {double fontSize = 15}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: _softInk(context.colors),
              fontSize: fontSize,
              height: 1.55,
            ),
      ),
    );
  }

  Widget _footer(
    BuildContext context,
    bool reduceMotion,
    bool keyboardOpen,
  ) {
    final colors = context.colors;
    final theme = Theme.of(context);
    final step = _scene.index + 1;
    final total = OnboardingScene.values.length;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Collapses with the keyboard instead of being removed, so the
        // button glides up with the IME rather than jumping by 27px.
        _Collapse(
          show: !keyboardOpen,
          duration:
              reduceMotion ? Duration.zero : const Duration(milliseconds: 300),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Semantics(
              label: _hr ? 'Korak $step od $total' : 'Step $step of $total',
              liveRegion: true,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (final scene in OnboardingScene.values)
                    AnimatedContainer(
                      duration: reduceMotion
                          ? Duration.zero
                          : const Duration(milliseconds: 320),
                      curve: Curves.easeOutCubic,
                      margin: const EdgeInsets.symmetric(horizontal: 3.5),
                      width: scene == _scene ? 22 : 7,
                      height: 7,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(999),
                        color: scene == _scene
                            ? colors.accent
                            : colors.ink.withValues(alpha: 0.22),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        if (_saveFailed)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Semantics(
              liveRegion: true,
              child: Text(
                _hr
                    ? 'Spremanje nije uspjelo. Pokušaj ponovno.'
                    : 'Could not save your choices. Please try again.',
                // Blended towards ink: plain red is hard to read on rose.
                style: theme.textTheme.labelMedium?.copyWith(
                  color: Color.lerp(colors.danger, colors.ink, 0.35),
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        // Rebuilds only this button as the name changes, so typing (and
        // the IME composing it) never rebuilds the whole page.
        ValueListenableBuilder<TextEditingValue>(
          valueListenable: _name,
          builder: (context, value, _) {
            final canContinue =
                !_saving && (!_isWelcome || value.text.trim().isNotEmpty);
            return FilledButton(
              onPressed: canContinue ? _next : null,
              style: FilledButton.styleFrom(
                shape: const StadiumBorder(),
                minimumSize: const Size.fromHeight(56),
                elevation: 0,
                backgroundColor: colors.ink,
                foregroundColor: colors.bg,
                disabledBackgroundColor: colors.surface,
                disabledForegroundColor: colors.muted,
                textStyle: theme.textTheme.labelLarge?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
              child: _saving
                  ? SizedBox.square(
                      dimension: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.muted,
                      ),
                    )
                  : Text(
                      _isLast
                          ? (_hr ? 'Otvori Scripture' : 'Open Scripture')
                          : (_hr ? 'Nastavi' : 'Continue'),
                      textAlign: TextAlign.center,
                    ),
            );
          },
        ),
      ],
    );
  }

  /// Fades a child in while it rises a touch and settles to full size,
  /// starting at [start] of the shared entrance timeline. Only animates
  /// when [_animateContent] is true (initial load); on page switches the
  /// child is returned as-is so the AnimatedSwitcher transition is the
  /// sole animation running.
  Widget _reveal({
    required double start,
    required bool reduceMotion,
    required Widget child,
  }) {
    if (!_animateContent || reduceMotion) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 720),
      builder: (context, progress, child) {
        final begin = start.clamp(0.0, 0.85).toDouble();
        final value =
            Interval(begin, 1, curve: Curves.easeOutCubic).transform(progress);
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 16 * (1 - value)),
            child: Transform.scale(
              scale: 0.985 + 0.015 * value,
              child: child,
            ),
          ),
        );
      },
      child: child,
    );
  }
}

/// Shows or hides [child] by animating its height and opacity together,
/// keeping it mounted either way (so sibling state such as a focused text
/// field is never disturbed). The first build takes the target state
/// without animating.
class _Collapse extends StatelessWidget {
  final bool show;
  final Duration duration;
  final Widget child;

  const _Collapse({
    required this.show,
    required this.duration,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: show ? 1.0 : 0.0),
      duration: duration,
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, t, child) => ExcludeSemantics(
        excluding: t == 0,
        child: ClipRect(
          child: Align(
            alignment: Alignment.topCenter,
            heightFactor: t,
            // Fades a little ahead of the collapse so text never looks
            // sliced by the clip edge.
            child: Opacity(
              opacity: Curves.easeIn.transform(t),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

/// Vertical spacing that eases to a new [height] instead of snapping.
class _AnimatedGap extends StatelessWidget {
  final double height;
  final Duration duration;

  const _AnimatedGap({required this.height, required this.duration});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: height),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, h, _) => SizedBox(height: h),
    );
  }
}

/// A single delicate sunrise arc — the only drawing in the flow, kept to
/// two strokes so the verse itself stays the centrepiece.
class _SunArc extends StatelessWidget {
  const _SunArc();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return CustomPaint(
      size: const Size(76, 32),
      painter: _SunArcPainter(
        colors.accent,
        _OnboardingScreenState._softInk(colors),
      ),
    );
  }
}

class _SunArcPainter extends CustomPainter {
  final Color sun;
  final Color horizon;

  _SunArcPainter(this.sun, this.horizon);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, 22);
    const radius = 15.0;
    final arcPaint = Paint()
      ..color = sun
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      _pi,
      _pi,
      false,
      arcPaint,
    );
    final horizonPaint = Paint()
      ..color = horizon
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(center.dx - 34, center.dy),
      Offset(center.dx + 34, center.dy),
      horizonPaint,
    );
    canvas.drawLine(
      Offset(center.dx, center.dy - radius - 6),
      Offset(center.dx, center.dy - radius - 1),
      arcPaint,
    );
  }

  static const double _pi = 3.141592653589793;

  @override
  bool shouldRepaint(_SunArcPainter oldDelegate) =>
      sun != oldDelegate.sun || horizon != oldDelegate.horizon;
}
