import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/haptics.dart';
import '../services/plan_progress.dart';

/// Tracks prayer completions and novena progress in shared preferences.
///
/// Standalone prayers keep a simple count of how many times they were
/// prayed. Novenas follow the same rule as the reading plan: one day is
/// released per calendar day of prayer, released days can be finished in
/// any order (catching up is allowed), and every finished day stays open
/// so the reader can always go back to it.
class PrayersProvider extends ChangeNotifier {
  static const _kCountPrefix = 'prayer_count_';
  static const _kNovenaStartPrefix = 'novena_start_';
  static const _kNovenaDonePrefix = 'novena_done_';

  final Map<String, int> _counts = {};
  final Map<String, int> _starts = {};
  final Map<String, Set<int>> _done = {};

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// How many times this prayer has been prayed.
  int countFor(String id) => _counts[id] ?? 0;

  /// How many prayers have been prayed in total.
  int get totalPrayed => _counts.values.fold(0, (sum, count) => sum + count);

  /// True once the user has started this novena.
  bool isStarted(String id) => (_starts[id] ?? 0) > 0;

  /// How many days of the novena the calendar has released so far.
  int releasedDays(String id, int dayCount) {
    if (!isStarted(id)) return 0;
    final released = _todayEpoch() - _starts[id]! + 1;
    return released.clamp(1, dayCount);
  }

  bool isDayUnlocked(String id, int day, int dayCount) =>
      isDayReleased(day, releasedDays(id, dayCount));

  bool isDayCompleted(String id, int day) =>
      (_done[id] ?? const <int>{}).contains(day);

  /// How many days of the novena have been finished.
  int completedDays(String id) => _done[id]?.length ?? 0;

  bool isComplete(String id, int dayCount) =>
      completedDays(id) >= dayCount && isStarted(id);

  /// The first released day that is not finished yet — where "continue" goes.
  int currentDay(String id, int dayCount) =>
      nextUnreadDay(_done[id] ?? const <int>{}, releasedDays(id, dayCount));

  Future<void> load() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    _counts.clear();
    _starts.clear();
    _done.clear();

    for (final key in prefs.getKeys()) {
      if (key.startsWith(_kCountPrefix)) {
        final value = prefs.getInt(key);
        if (value != null) {
          _counts[key.substring(_kCountPrefix.length)] = value;
        }
      } else if (key.startsWith(_kNovenaStartPrefix)) {
        final value = prefs.getInt(key);
        if (value != null && value > 0) {
          _starts[key.substring(_kNovenaStartPrefix.length)] = value;
        }
      } else if (key.startsWith(_kNovenaDonePrefix)) {
        final days = <int>{};
        for (final raw in prefs.getStringList(key) ?? const <String>[]) {
          final day = int.tryParse(raw);
          if (day != null && day > 0) days.add(day);
        }
        _done[key.substring(_kNovenaDonePrefix.length)] = days;
      }
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Record one completed prayer. Returns the new count.
  Future<int> markPrayed(String id) async {
    final count = (_counts[id] ?? 0) + 1;
    _counts[id] = count;
    Haptics.success();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$_kCountPrefix$id', count);
    return count;
  }

  /// Begin the novena today: day 1 is unlocked immediately.
  Future<void> startNovena(String id) async {
    if (isStarted(id)) return;
    _starts[id] = _todayEpoch();
    Haptics.select();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('$_kNovenaStartPrefix$id', _starts[id]!);
  }

  /// Finish one day of the novena. Returns true when the day was unlocked
  /// and not yet finished, i.e. when progress actually moved.
  Future<bool> completeNovenaDay(String id, int day, int dayCount) async {
    if (!isDayUnlocked(id, day, dayCount) || isDayCompleted(id, day)) {
      return false;
    }

    _done.putIfAbsent(id, () => <int>{}).add(day);
    Haptics.success();
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await _persistDays(prefs, id);
    return true;
  }

  /// Start the novena over: progress is cleared, favourites and prayer
  /// counts are untouched.
  Future<void> restartNovena(String id) async {
    _starts.remove(id);
    _done.remove(id);
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_kNovenaStartPrefix$id');
    await prefs.remove('$_kNovenaDonePrefix$id');
  }

  Future<void> _persistDays(SharedPreferences prefs, String id) async {
    final days = _done[id];
    if (days == null || days.isEmpty) {
      await prefs.remove('$_kNovenaDonePrefix$id');
    } else {
      await prefs.setStringList(
        '$_kNovenaDonePrefix$id',
        (days.toList()..sort()).map((d) => d.toString()).toList(),
      );
    }
  }

  // Whole days since the Unix epoch in local time.
  int _todayEpoch() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
  }
}
