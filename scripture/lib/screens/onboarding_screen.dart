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

/// First-launch screen, Apple-style: one static page (never scrolls) that asks
/// for the reader's name and language, with soft gradient blobs drifting behind
/// it and a single pill button fixed at the bottom. The tour that follows
/// ([AppTour]) explains the app itself.
class OnboardingScreen extends StatefulWidget {
  static const completedPreference = 'onboarding_complete';

  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  final _name = TextEditingController();

  /// Owned here (never recreated) so the field's focus survives rebuilds
  /// while the keyboard animates in on device.
  final _nameFocus = FocusNode();

  /// Drives the continuous ambient drift of the background color fields so
  /// the whole gradient is always slowly moving.
  /// Repeats without reversing; drift paths use integer frequencies so the
  /// loop is seamless.
  late final AnimationController _driftCtrl;

  late String _language;
  bool _saving = false;
  bool _saveFailed = false;

  bool get _hr => _language == 'hr';

  @override
  void initState() {
    super.initState();
    _language = context.read<VerseProvider>().currentLanguage;
    _driftCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 22),
    )..repeat();
  }

  @override
  void dispose() {
    _driftCtrl.dispose();
    _name.dispose();
    _nameFocus.dispose();
    super.dispose();
  }

  /// Anchor points (fractions of width/height) spread over the entire screen so
  /// color reaches every region.
  static const _anchors = [
    (0.10, 0.05),
    (0.90, 0.20),
    (0.25, 0.90),
    (0.85, 0.75),
  ];

  /// Field colors from the app's warm paper family: blush and sand, and deep
  /// rosewood and umber versions of the same tones at night. They are strong
  /// enough to show against the base wash while text keeps contrast.
  static const _lightFields = [
    Color(0xFFF0B8AE),
    Color(0xFFF3DDBB),
    Color(0xFFE8AFA6),
    Color(0xFFF7D6CC),
  ];
  static const _darkFields = [
    Color(0xFF783E38),
    Color(0xFF684539),
    Color(0xFF733A46),
    Color(0xFF5A4235),
  ];

  /// Secondary text on the colored background. Plain [AppColors.muted] is
  /// tuned for the page background and is too faint over the rose fields.
  static Color _softInk(AppColors colors) =>
      Color.lerp(colors.muted, colors.ink, 0.6)!;

  void _next() {
    if (_name.text.trim().isNotEmpty) _finish();
  }

  void _skip() {
    _name.clear();
    _finish();
  }

  Future<void> _finish() async {
    if (_saving) return;
    FocusScope.of(context).unfocus();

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
    // in steps. Subtracts the top bar (44), the column padding (16) and the
    // button (56).
    final restingHeight = MediaQuery.sizeOf(context).height -
        systemPadding.top -
        systemPadding.bottom -
        44 -
        16 -
        56;

    return PopScope(
      canPop: !_saving,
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
                          child: _page(
                            context,
                            restingHeight: restingHeight,
                            keyboardOpen: keyboardOpen,
                            reduceMotion: reduceMotion,
                          ),
                        ),
                        _footer(context),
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
  /// Field centers drift on seamless Lissajous paths (integer frequencies,
  /// distinct phases) with a subtle scale pulse. [reduceMotion] freezes all
  /// drift.
  Widget _background(BuildContext context, bool reduceMotion) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;

    final fields = dark ? _darkFields : _lightFields;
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
      final (ax, ay) = _anchors[i];
      // The box is laid out once, centered on the stack origin; everything
      // that moves happens in the transform below.
      return Positioned(
        left: -fieldSize / 2,
        top: -fieldSize / 2,
        width: fieldSize,
        height: fieldSize,
        child: reduceMotion
            ? Transform.translate(
                offset: Offset(ax * width, ay * height),
                child: disc(fields[i]),
              )
            : AnimatedBuilder(
                animation: _driftCtrl,
                child: disc(fields[i]),
                builder: (context, child) {
                  final t = _driftCtrl.value * 2 * math.pi;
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
                      child: child,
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
            onPressed: _saving ? null : _skip,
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
            child: Text(_hr ? 'Preskoči' : 'Skip for now'),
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
  /// collapses the secondary lines, animated. As a last resort a page that is
  /// momentarily taller than its area is scaled down smoothly instead of
  /// overflowing.
  Widget _page(
    BuildContext context, {
    required double restingHeight,
    required bool keyboardOpen,
    required bool reduceMotion,
  }) {
    final compact = restingHeight < 540;
    final tight = restingHeight < 360;
    final extreme = restingHeight < 300;
    final titleSize = tight ? 24.0 : (compact ? 32.0 : 44.0);
    final gapAfterTitle = tight ? 10.0 : (compact ? 14.0 : 20.0);

    final content = _welcomePage(
      context,
      compact: compact,
      tight: tight,
      extreme: extreme,
      titleSize: titleSize,
      gapAfterTitle: gapAfterTitle,
      keyboardOpen: keyboardOpen,
      reduceMotion: reduceMotion,
    );

    return LayoutBuilder(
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

  Widget _footer(BuildContext context) {
    final colors = context.colors;
    final theme = Theme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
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
            final canContinue = !_saving && value.text.trim().isNotEmpty;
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
                      _hr ? 'Nastavi' : 'Continue',
                      textAlign: TextAlign.center,
                    ),
            );
          },
        ),
      ],
    );
  }

  /// Fades a child in while it rises a touch and settles to full size,
  /// starting at [start] of the shared entrance timeline.
  Widget _reveal({
    required double start,
    required bool reduceMotion,
    required Widget child,
  }) {
    if (reduceMotion) return child;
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
