import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/verse_provider.dart';
import '../theme/app_theme.dart';
import 'bible_screen.dart';
import 'today_screen.dart';
import 'verse_screen.dart';
import 'saved_screen.dart';
import 'prayers_screen.dart';

/// Root navigation: persistent bottom tabs for Today (reading plan),
/// Verse (random verse), Saved, and Bible (full reader).
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fade = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 220), value: 1);
  late final Animation<double> _fadeIn =
      _fade.drive(CurveTween(curve: Curves.easeOutCubic));

  @override
  void dispose() {
    _fade.dispose();
    super.dispose();
  }

  int _index = 1;

  static const _screens = [
    TodayScreen(),
    VerseScreen(),
    BibleScreen(),
    SavedScreen(),
    PrayersScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = context.select<VerseProvider, String>(
          (v) => v.currentLanguage,
        ) ==
        'hr';

    return Scaffold(
      body: FadeTransition(
          opacity: MediaQuery.disableAnimationsOf(context)
              ? const AlwaysStoppedAnimation(1.0)
              : _fadeIn,
          child: IndexedStack(
            index: _index,
            // Keep hidden tabs mounted while pausing their animations.
            children: [
              for (var i = 0; i < _screens.length; i++)
                TickerMode(enabled: i == _index, child: _screens[i]),
            ],
          )),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: context.colors.line, width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: _index,
          onTap: (i) {
            if (i != _index) {
              setState(() => _index = i);
              if (!MediaQuery.disableAnimationsOf(context)) {
                _fade.forward(from: 0);
              }
            }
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
    );
  }
}
