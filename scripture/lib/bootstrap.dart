import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/favorites_provider.dart';
import 'providers/journal_provider.dart';
import 'providers/milestones_provider.dart';
import 'providers/prayers_provider.dart';
import 'providers/reading_plan_provider.dart';
import 'providers/settings_provider.dart';
import 'providers/verse_provider.dart';
import 'services/haptics.dart';
import 'services/notification_service.dart';
import 'theme/app_theme.dart';
import 'widgets/cross_loader.dart';

/// Shows the fingerprint splash while the database, verses and reminders
/// load, then fades into the app. Without it the window stays blank until
/// everything is ready.
class Bootstrap extends StatefulWidget {
  /// Already initialised (it is quick and decides which theme the splash uses).
  final SettingsProvider settings;

  const Bootstrap({super.key, required this.settings});

  @override
  State<Bootstrap> createState() => _BootstrapState();
}

class _BootstrapState extends State<Bootstrap> {
  /// Long enough for the fingerprint to finish drawing, even when loading
  /// is fast.
  static const _minSplash = Duration(milliseconds: 2700);

  final _verses = VerseProvider();
  final _favorites = FavoritesProvider();
  final _readingPlan = ReadingPlanProvider();
  final _prayers = PrayersProvider();
  final _journal = JournalProvider();
  late final _milestones = MilestonesProvider(
    prayers: _prayers,
    favorites: _favorites,
    plan: _readingPlan,
    journal: _journal,
  );
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final minimum = Future<void>.delayed(_minSplash);
    try {
      await _verses.init();
      await _favorites.loadFavorites();
      await _readingPlan.init();
      await _prayers.load();
      await _milestones.load();
      await Haptics.init(); // probe the vibrator once
      await NotificationService.init();
      // Re-arm the daily reminder (if on) with the current language.
      await widget.settings.refreshSchedule(
        hr: _verses.currentLanguage == 'hr',
      );
      // Last, so a storage problem here can't hold back anything else. The
      // journal screen tries again if this fails.
      await _journal.load();
    } catch (e, st) {
      // Better to open with whatever loaded than to sit on the splash forever.
      debugPrint('Start-up failed: $e\n$st');
    }
    await minimum;
    if (mounted) setState(() => _ready = true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 600),
      switchInCurve: Curves.easeOut,
      // Keep the splash solid underneath while the app fades in over it;
      // fading both would let the bare window show through.
      switchOutCurve: const Threshold(0),
      child: _ready
          ? MultiProvider(
              key: const ValueKey('app'),
              providers: [
                ChangeNotifierProvider<VerseProvider>.value(value: _verses),
                ChangeNotifierProvider<FavoritesProvider>.value(
                    value: _favorites),
                ChangeNotifierProvider<ReadingPlanProvider>.value(
                    value: _readingPlan),
                ChangeNotifierProvider<PrayersProvider>.value(value: _prayers),
                ChangeNotifierProvider<JournalProvider>.value(value: _journal),
                ChangeNotifierProvider<MilestonesProvider>.value(
                    value: _milestones),
                ChangeNotifierProvider<SettingsProvider>.value(
                    value: widget.settings),
              ],
              child: const ScriptureApp(),
            )
          : MaterialApp(
              key: const ValueKey('splash'),
              debugShowCheckedModeBanner: false,
              theme: AppTheme.lightTheme,
              darkTheme: AppTheme.darkTheme,
              themeMode:
                  widget.settings.nightMode ? ThemeMode.dark : ThemeMode.light,
              home: const SplashScreen(),
            ),
    );
  }
}
