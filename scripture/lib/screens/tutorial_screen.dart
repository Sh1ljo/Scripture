import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/verse_provider.dart';
import '../theme/app_theme.dart';
import 'main_shell.dart';

/// Two-page tutorial shown after language selection on first launch.
/// Greets the user and briefly explains the app's core features with
/// minimal fade/slide animations.
class TutorialScreen extends StatefulWidget {
  const TutorialScreen({super.key});

  @override
  State<TutorialScreen> createState() => _TutorialScreenState();
}

class _TutorialScreenState extends State<TutorialScreen> {
  int _page = 0;

  void _next() {
    if (_page == 0) {
      setState(() => _page = 1);
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final hr = Provider.of<VerseProvider>(context).currentLanguage == 'hr';
    return Scaffold(
      backgroundColor: context.colors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Expanded(
                flex: 5,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) =>
                      FadeTransition(opacity: animation, child: child),
                  child: _page == 0
                      ? _PageContent(
                          key: const ValueKey(0),
                          title: hr ? 'DOBRODOŠLI' : 'WELCOME',
                          subtitle: hr
                              ? 'Tvoje osobno utočište'
                              : 'Your personal sanctuary',
                          lines: hr
                              ? [
                                  'Stih dana započinje svako jutro.',
                                  'Protresi ili dodirni za novi stih.',
                                  'Dnevna granica za usredotočenost.',
                                ]
                              : [
                                  'A verse of the day greets you each morning.',
                                  'Shake or tap to discover more.',
                                  'A daily limit keeps you centered.',
                                ],
                          buttonLabel: hr ? 'DALJE' : 'NEXT',
                          onTap: _next,
                        )
                      : _PageContent(
                          key: const ValueKey(1),
                          title: hr ? 'ČITAJ I SPREMI' : 'READ & SAVE',
                          subtitle: hr
                              ? 'Plan čitanja i omiljeni'
                              : 'Reading plan & favorites',
                          lines: hr
                              ? [
                                  'Cjelogodišnji plan kroz cijelu Bibliju.',
                                  'Spremi stihove i vraćaj im se.',
                                  'Prilagodi izgled u postavkama.',
                                ]
                              : [
                                  'A year-long journey through the Bible.',
                                  'Save verses and revisit them anytime.',
                                  'Customise your experience in settings.',
                                ],
                          buttonLabel: hr ? 'ZAPOČNI' : 'GET STARTED',
                          onTap: _next,
                        ),
                ),
              ),
              const Spacer(flex: 1),
            ],
          ),
        ),
      ),
    );
  }
}

/// A single tutorial page with staggered entrance animations.
/// Each element (title, subtitle, bullets, button) uses a
/// [TweenAnimationBuilder] so they animate in independently when this
/// widget is first inserted into the tree.
class _PageContent extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<String> lines;
  final String buttonLabel;
  final VoidCallback onTap;

  const _PageContent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.lines,
    required this.buttonLabel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        _StaggeredAnim(
          delayMs: 0,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              title,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 36,
                    letterSpacing: 4.0,
                    fontWeight: FontWeight.w300,
                  ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // Subtitle
        _StaggeredAnim(
          delayMs: 150,
          child: Text(
            subtitle,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 16,
                  color: context.colors.muted,
                  letterSpacing: 0.5,
                  height: 1.4,
                ),
          ),
        ),
        const SizedBox(height: 28),
        // Bullet lines
        ...lines.map(
          (line) => _StaggeredAnim(
            delayMs: 300,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7, right: 12),
                    child: Container(
                      width: 5,
                      height: 5,
                      decoration: BoxDecoration(
                        color: context.colors.ink,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      line,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: context.colors.muted,
                            height: 1.5,
                            fontSize: 14,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 32),
        // Button
        _StaggeredAnim(
          delayMs: 450,
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: onTap,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: BorderSide(color: context.colors.ink, width: 1),
              ),
              child: Text(
                buttonLabel,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      letterSpacing: 4.0,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Animates its child from opacity 0 + slight upward offset to fully
/// visible, after an optional [delayMs]. Each instance runs independently
/// so staggered entrance is clean and flicker-free.
class _StaggeredAnim extends StatefulWidget {
  final int delayMs;
  final Widget child;

  const _StaggeredAnim({required this.delayMs, required this.child});

  @override
  State<_StaggeredAnim> createState() => _StaggeredAnimState();
}

class _StaggeredAnimState extends State<_StaggeredAnim>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _opacity = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _ctrl,
      curve: Curves.easeOutCubic,
    ));

    Future.delayed(Duration(milliseconds: widget.delayMs), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
