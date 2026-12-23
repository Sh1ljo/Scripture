import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/prayers_data.dart';
import 'favorites_provider.dart';
import 'journal_provider.dart';
import 'prayers_provider.dart';
import 'reading_plan_provider.dart';

/// The names are storage keys: never rename one.
enum Milestone {
  firstPrayer(L10nText('Prva molitva', 'First prayer')),
  firstVerse(L10nText('Prvi spremljeni stih', 'First saved verse')),
  firstEntry(L10nText('Prvi zapis u dnevniku', 'First journal entry')),
  firstDay(L10nText('Prvi dan čitanja Biblije', 'First day of Bible reading')),
  firstNovena(L10nText('Prva završena devetnica', 'First novena completed')),
  thirtyDays(L10nText('30 dana čitanja', '30 days of reading')),
  hundredPrayers(L10nText('100 izmoljenih molitava', '100 prayers prayed')),
  wholeBible(L10nText('Cijela Biblija', 'The whole Bible'));

  const Milestone(this.title);

  final L10nText title;
}

/// Quietly remembers when each milestone was first reached. It watches the
/// other providers, and a milestone stays reached even if the progress behind
/// it is later cleared.
class MilestonesProvider extends ChangeNotifier {
  final PrayersProvider prayers;
  final FavoritesProvider favorites;
  final ReadingPlanProvider plan;
  final JournalProvider journal;

  MilestonesProvider({
    required this.prayers,
    required this.favorites,
    required this.plan,
    required this.journal,
  });

  static const _kPrefix = 'milestone_';
  static const _kTracking = 'milestones_tracking';

  /// Stored for progress made before milestones existed.
  static const _unknownDate = 0;

  late final Listenable _sources =
      Listenable.merge([prayers, favorites, plan, journal]);
  final Map<Milestone, DateTime?> _reached = {};

  bool isReached(Milestone milestone) => _reached.containsKey(milestone);

  /// Null when it is not reached, or was reached before dates were kept.
  DateTime? dateOf(Milestone milestone) => _reached[milestone];

  /// Call once, after the prayers, favourites and plan have loaded.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    for (final milestone in Milestone.values) {
      final at = prefs.getInt('$_kPrefix${milestone.name}');
      if (at == null) continue;
      _reached[milestone] =
          at == _unknownDate ? null : DateTime.fromMillisecondsSinceEpoch(at);
    }
    final tracking = prefs.getBool(_kTracking) ?? false;
    await _record(dated: tracking);
    if (!tracking) await prefs.setBool(_kTracking, true);
    _sources.addListener(_onProgress);
    notifyListeners();
  }

  void _onProgress() => unawaited(_record(dated: true));

  Future<void> _record({required bool dated}) async {
    final fresh = [
      for (final milestone in Milestone.values)
        if (!isReached(milestone) && _isMet(milestone)) milestone,
    ];
    if (fresh.isEmpty) return;
    for (final milestone in fresh) {
      _reached[milestone] = milestone == Milestone.firstEntry
          // Entries know their own date. They are sorted newest first.
          ? journal.entries.last.createdAt
          : dated
              ? DateTime.now()
              : null;
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    for (final milestone in fresh) {
      await prefs.setInt('$_kPrefix${milestone.name}',
          _reached[milestone]?.millisecondsSinceEpoch ?? _unknownDate);
    }
  }

  bool _isMet(Milestone milestone) => switch (milestone) {
        Milestone.firstPrayer => prayers.totalPrayed >= 1,
        Milestone.firstVerse => favorites.favorites.isNotEmpty,
        // Only visible while the journal is unlocked.
        Milestone.firstEntry => journal.entries.isNotEmpty,
        Milestone.firstDay => plan.completedDays >= 1,
        Milestone.firstNovena => PrayersContent.novenas
            .any((n) => prayers.isComplete(n.id, n.days.length)),
        Milestone.thirtyDays => plan.completedDays >= 30,
        Milestone.hundredPrayers => prayers.totalPrayed >= 100,
        Milestone.wholeBible => plan.isPlanComplete,
      };

  @override
  void dispose() {
    _sources.removeListener(_onProgress);
    super.dispose();
  }
}
