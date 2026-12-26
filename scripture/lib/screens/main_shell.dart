import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/verse_provider.dart';
import '../services/tour_steps.dart';
import '../theme/app_theme.dart';
import '../widgets/app_tour.dart';
import 'bible_screen.dart';
import 'today_screen.dart';
import 'verse_screen.dart';
import 'saved_screen.dart';
import 'prayers_screen.dart';
import '../widgets/tour_target.dart';

/// Root navigation: persistent bottom tabs for Today (reading plan),
/// Verse (random verse), Saved, and Bible (full reader). Swiping sideways turns
/// to the next tab.
class MainShell extends StatefulWidget {
  /// Opens with the tour of the whole app.
  final bool withTour;

  const MainShell({super.key, this.withTour = false});

  /// Starts the tour from anywhere on the tabs.
  static void startTour(BuildContext context) =>
      context.findAncestorStateOfType<_MainShellState>()?._startTour();

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade;
  late final Animation<double> _fadeIn =
      _fade.drive(CurveTween(curve: Curves.easeOutCubic));

  @override
  void dispose() {
    _tour?.remove();
    _tour?.dispose();
    _fade.dispose();
    _pages.dispose();
    super.dispose();
  }

  int _index = AppTab.verse;
  final _pages = PageController(initialPage: AppTab.verse);

  OverlayEntry? _tour;

  /// How many tours have run.
  int _tours = 0;
  final _tourKey = GlobalKey<AppTourState>();

  @override
  void initState() {
    super.initState();
    // Not lazily: with animations off, dispose would be the first to use it.
    _fade = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 220), value: 1);
    if (widget.withTour) {
      // The overlay can only take the tour once this page is built.
      WidgetsBinding.instance.addPostFrameCallback((_) => _startTour());
    }
  }

  void _select(int index) {
    if (index == _index) return;
    setState(() => _index = index);
    _pages.jumpToPage(index);
    if (!MediaQuery.disableAnimationsOf(context)) _fade.forward(from: 0);
  }

  /// The reader swiped to another tab. After [_select] there is nothing to do.
  void _onPageChanged(int index) {
    if (index == _index) return;
    setState(() => _index = index);
    FocusScope.of(context).unfocus();
  }

  void _startTour() {
    if (!mounted || _tour != null) return;
    final home = ModalRoute.of(context);
    if (home == null) return;
    final verses = context.read<VerseProvider>();
    final startedOnDaily = verses.currentIsDaily;
    _select(AppTab.verse);

    final tour = OverlayEntry(
      builder: (_) => AppTour(
        key: _tourKey,
        home: home,
        currentTab: () => _index,
        onFinished: () {
          SharedPreferences.getInstance()
              .then((prefs) => prefs.remove(AppTour.pendingPreference));
          // Trying the arrow must not cost the reader today's verse.
          if (startedOnDaily && !verses.currentIsDaily) {
            verses.showDailyVerse();
          }
        },
        onGone: _removeTour,
      ),
    );
    setState(() {
      _tour = tour;
      _tours++;
    });
    Overlay.of(context, rootOverlay: true).insert(tour);
  }

  void _removeTour() {
    final tour = _tour;
    if (tour == null) return;
    tour.remove();
    tour.dispose();
    if (mounted) setState(() => _tour = null);
  }

  List<Widget> get _screens => [
        const TodayScreen(),
        const VerseScreen(),
        // Starts afresh with every tour: after a search or further down the
        // list, the places the tour points at would be missing.
        BibleScreen(key: ValueKey(_tours)),
        const SavedScreen(),
        const PrayersScreen(),
      ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = context.select<VerseProvider, String>(
          (v) => v.currentLanguage,
        ) ==
        'hr';

    return PopScope(
      // Back ends the tour instead of closing the app.
      canPop: _tour == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _tourKey.currentState?.skip();
      },
      child: Scaffold(
        body: FadeTransition(
            opacity: MediaQuery.disableAnimationsOf(context)
                ? const AlwaysStoppedAnimation(1.0)
                : _fadeIn,
            child: PageView(
              controller: _pages,
              onPageChanged: _onPageChanged,
              // The tour decides which tab is next.
              physics:
                  _tour == null ? null : const NeverScrollableScrollPhysics(),
              // Builds the tabs on both sides ahead, so a swipe is smooth.
              allowImplicitScrolling: true,
              children: [
                for (final (i, screen) in _screens.indexed)
                  _KeptTab(active: i == _index, child: screen),
              ],
            )),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: context.colors.line, width: 0.5),
            ),
          ),
          child: TourTarget(
            spot: TourSpot.tabs,
            child: BottomNavigationBar(
              currentIndex: _index,
              onTap: (i) {
                _select(i);
                // Dismiss the keyboard when switching tabs (e.g. Bible search).
                FocusScope.of(context).unfocus();
              },
              backgroundColor: context.colors.bg,
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              selectedItemColor: context.colors.accent,
              unselectedItemColor: context.colors.muted,
              // Smaller than other labels: SPREMLJENO has to fit a fifth of the
              // screen.
              selectedLabelStyle: theme.textTheme.labelSmall?.copyWith(
                  fontSize: 9.5, letterSpacing: 0.2, color: context.colors.accent),
              unselectedLabelStyle: theme.textTheme.labelSmall
                  ?.copyWith(fontSize: 9.5, letterSpacing: 0.2),
              items: [
                BottomNavigationBarItem(
                  icon: const Icon(Icons.auto_stories_outlined),
                  activeIcon: const Icon(Icons.auto_stories),
                  label: hr ? 'DANAS' : 'TODAY',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.format_quote_outlined),
                  activeIcon: const Icon(Icons.format_quote),
                  label: hr ? 'STIH' : 'VERSE',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.menu_book_outlined),
                  activeIcon: const Icon(Icons.menu_book),
                  label: hr ? 'BIBLIJA' : 'BIBLE',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.favorite_border),
                  activeIcon: const Icon(Icons.favorite),
                  label: hr ? 'SPREMLJENO' : 'SAVED',
                ),
                BottomNavigationBarItem(
                  icon: const Icon(Icons.volunteer_activism_outlined),
                  activeIcon: const Icon(Icons.volunteer_activism),
                  label: hr ? 'MOLITVE' : 'PRAYERS',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Stays as it was left while another tab is open, with its animations paused.
class _KeptTab extends StatefulWidget {
  final bool active;
  final Widget child;

  const _KeptTab({required this.active, required this.child});

  @override
  State<_KeptTab> createState() => _KeptTabState();
}

class _KeptTabState extends State<_KeptTab>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ExcludeSemantics(
      excluding: !widget.active,
      child: TickerMode(enabled: widget.active, child: widget.child),
    );
  }
}
