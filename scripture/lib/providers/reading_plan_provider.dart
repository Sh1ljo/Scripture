import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../services/haptics.dart';
import '../services/plan_progress.dart';

/// Drives the "whole Bible in a year" daily reading plan.
///
/// The plan is opt-in: it stays switched off until [enablePlan] is called, so
/// the calendar doesn't start counting on someone who never asked for it.
///
/// The calendar is not a gate — a reader is never made to wait for tomorrow —
/// but the *days* are strictly sequential: a day must be finished before the
/// next one unlocks. [currentDay] is the first unfinished day, it is the only
/// one open, and finishing it advances the plan by one.
class ReadingPlanProvider extends ChangeNotifier {
  static const _kEnabled = 'plan_enabled';
  static const _kStart = 'plan_start_epoch';
  static const _kCompleted = 'plan_completed_days';
  static const _kPartial = 'plan_partial_progress';
  static const _kStreak = 'plan_streak';
  static const _kLastCompletion = 'plan_last_completion_epoch';

  /// Keys written by the first version of the plan (one running counter plus a
  /// flat list of readings for "the current day"). Migrated once on init.
  static const _kLegacyCompleted = 'plan_last_completed';
  static const _kLegacyPartial = 'plan_today_done';

  int _planLength = 0;
  int _startEpoch = 0;

  /// Whether the reader has opted into the plan. Until then the Today tab
  /// explains the plan instead of showing a day, and no calendar days are
  /// spent. Readers who were already using the plan keep it on.
  bool _enabled = false;

  final Set<int> _completed = <int>{};
  final Map<int, Set<String>> _partial = <int, Set<String>>{};
  int _streak = 0;
  int _lastCompletionEpoch = -1;
  bool _isLoading = false;
  int _revision = 0;

  bool get isLoading => _isLoading;
  int get planLength => _planLength;

  /// True once the reader has started the plan.
  bool get isEnabled => _enabled;

  /// How many plan-days have been finished.
  int get completedDays => _completed.length;

  /// The finished plan-days, ascending.
  List<int> get completedDayNumbers => _completed.toList()..sort();

  int get streak => _liveStreak();
  bool get isPlanComplete =>
      _planLength > 0 && _completed.length >= _planLength;

  /// Bumped by [restartPlan] so screens can drop any stale day they were on.
  int get revision => _revision;

  /// How many calendar days have passed since the plan started.
  int get elapsedDays {
    if (_planLength == 0) return 0;
    final elapsed = _todayEpoch() - _startEpoch + 1;
    return elapsed.clamp(1, _planLength);
  }

  /// The next day to read: the first day that isn't finished. This is also the
  /// only day that can be opened — the plan is strictly sequential.
  int get currentDay {
    if (_planLength == 0) return 1;
    return nextUnreadDay(_completed, _planLength);
  }

  /// The highest day that may be opened: the next unfinished one. A reader must
  /// finish a day before the day after it unlocks.
  int get latestAvailableDay => currentDay;

  /// The day the calendar suggests for today. The plan never forces a reader to
  /// wait for the calendar, but it does force them to finish one day at a time,
  /// so this is only used to phrase "you're behind" / "caught up".
  int get suggestedDay => elapsedDays;

  /// Days the calendar has suggested so far that haven't been finished yet.
  int get daysAvailable {
    if (isPlanComplete) return 0;
    return unreadCount(_completed, elapsedDays);
  }

  /// True when there is a day to read.
  bool get canReadToday => !isPlanComplete && currentDay <= _planLength;

  /// True when every day suggested by the calendar is finished.
  bool get isCaughtUp => !isPlanComplete && daysAvailable == 0;

  /// True when more than one suggested day is unfinished (i.e. catching up).
  bool get isBehind => daysAvailable > 1;

  bool isDayCompleted(int day) => _completed.contains(day);

  /// True when [day] may be opened. Days unlock strictly in order: the next
  /// unfinished day is open, everything after it is locked until it is done.
  /// Finished days stay open so they can be re-read.
  bool isDayUnlocked(int day) => isDayReleased(day, latestAvailableDay);

  /// True when this reading is already done, either on its own or because the
  /// whole day is finished.
  bool isStreamRead(int day, String stream) =>
      _completed.contains(day) || (_partial[day]?.contains(stream) ?? false);

  /// Reads the plan length. Overridable so the storage rules can be tested
  /// without a database.
  @protected
  Future<int> readPlanLength() => DatabaseHelper.instance.getPlanLength();

  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    _planLength = await readPlanLength();

    final prefs = await SharedPreferences.getInstance();
    await _load(prefs);

    _isLoading = false;
    notifyListeners();
  }

  /// Re-evaluates the time-based getters. Called when the app comes back to
  /// the foreground so a new calendar day unlocks a new reading.
  void refresh() => notifyListeners();

  Future<void> _load(SharedPreferences prefs) async {
    _startEpoch = prefs.getInt(_kStart) ?? _todayEpoch();

    _completed.clear();
    _partial.clear();

    final storedCompleted = prefs.getStringList(_kCompleted);
    final storedPartial = prefs.getStringList(_kPartial);

    if (storedCompleted != null || storedPartial != null) {
      for (final raw in storedCompleted ?? const <String>[]) {
        final day = int.tryParse(raw);
        if (day != null && day > 0) _completed.add(day);
      }
      for (final raw in storedPartial ?? const <String>[]) {
        _parsePartial(raw);
      }
    } else {
      // First launch after the update: rebuild progress from the old keys.
      final legacyCompleted = prefs.getInt(_kLegacyCompleted) ?? 0;
      for (var day = 1; day <= legacyCompleted; day++) {
        _completed.add(day);
      }
      for (final stream
          in prefs.getStringList(_kLegacyPartial) ?? const <String>[]) {
        if (stream.isNotEmpty) _streamsFor(legacyCompleted + 1).add(stream);
      }
      await _persistProgress(prefs);
    }

    _streak = prefs.getInt(_kStreak) ?? 0;
    _lastCompletionEpoch = prefs.getInt(_kLastCompletion) ?? -1;

    // The plan is opt-in, but anyone who has already read something clearly
    // wants it: their first launch after this update keeps it switched on.
    _enabled = prefs.getBool(_kEnabled) ??
        (_completed.isNotEmpty || _partial.isNotEmpty);

    // Nobody who hasn't read a single reading can be behind: the calendar
    // starts on the day day one is read. This also repairs installs from
    // before the fix, where the anchor was saved on the first app launch.
    if (_completed.isEmpty && _partial.isEmpty) _startEpoch = _todayEpoch();

    await prefs.setBool(_kEnabled, _enabled);

    // A paused (or not yet started) plan must not keep counting days.
    if (_enabled) {
      await prefs.setInt(_kStart, _startEpoch);
    } else {
      await prefs.remove(_kStart);
    }
  }

  /// Start the plan today. Day 1 is released now and one more each day. Any
  /// progress already on record (from before the plan was switched off) is
  /// kept, so this is safe to call on an already-enabled plan.
  Future<void> enablePlan() async {
    if (_enabled) return;
    _enabled = true;

    // The calendar starts counting when the reader starts reading: today is
    // the day for the day they are on. A fresh plan therefore opens on day 1
    // with no backlog, and a resumed one carries its progress without a
    // phantom backlog for the days it was switched off.
    _startEpoch = _todayEpoch() - (currentDay - 1);

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kEnabled, true);
    await prefs.setInt(_kStart, _startEpoch);
    notifyListeners();
  }

  /// Switch the plan off without losing progress. The calendar pauses too:
  /// re-enabling starts a fresh day one from today.
  Future<void> disablePlan() async {
    if (!_enabled) return;
    _enabled = false;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kEnabled, false);
    notifyListeners();
  }

  /// Mark one reading of [day] as read. The day completes automatically once
  /// all of its readings are done, which advances [currentDay] and the streak.
  ///
  /// Returns true when something actually changed.
  Future<bool> markStreamRead(int day, String stream) async {
    if (!isDayUnlocked(day) || isDayCompleted(day)) return false;

    final segments = await DatabaseHelper.instance.getPlanForDay(day);
    if (segments.isEmpty) return false;

    final streams = _streamsFor(day);
    if (!streams.add(stream)) return false;

    final prefs = await SharedPreferences.getInstance();
    final finished = segments.every((s) => streams.contains(s.stream));

    if (finished) {
      await _completeDay(day, prefs);
      Haptics.success(); // finished the whole day
    } else {
      await _persistProgress(prefs);
      Haptics.light(); // one reading down
    }

    notifyListeners();
    return true;
  }

  Future<void> _completeDay(int day, SharedPreferences prefs) async {
    _partial.remove(day);
    _completed.add(day);

    final today = _todayEpoch();
    if (_lastCompletionEpoch == today) {
      // Already counted a completion today; the streak doesn't move.
      if (_streak == 0) _streak = 1;
    } else if (_lastCompletionEpoch == today - 1) {
      _streak += 1;
    } else {
      _streak = 1;
    }
    _lastCompletionEpoch = today;

    await prefs.setInt(_kStreak, _streak);
    await prefs.setInt(_kLastCompletion, _lastCompletionEpoch);
    await _persistProgress(prefs);
  }

  /// Start the plan over today: progress, catch-up and streak are cleared, but
  /// favourites, settings and the Bible itself are untouched.
  Future<void> restartPlan() async {
    final prefs = await SharedPreferences.getInstance();

    _startEpoch = _todayEpoch();
    _completed.clear();
    _partial.clear();
    _streak = 0;
    _lastCompletionEpoch = -1;

    await prefs.setInt(_kStart, _startEpoch);
    await prefs.setInt(_kStreak, 0);
    await prefs.remove(_kLastCompletion);
    await _persistProgress(prefs);

    _revision++;
    notifyListeners();
  }

  String _partialKey(int day, String stream) => '$day:$stream';

  Set<String> _streamsFor(int day) =>
      _partial.putIfAbsent(day, () => <String>{});

  void _parsePartial(String raw) {
    final split = raw.indexOf(':');
    if (split <= 0) return;
    final day = int.tryParse(raw.substring(0, split));
    final stream = raw.substring(split + 1);
    if (day == null || day <= 0 || stream.isEmpty) return;
    _streamsFor(day).add(stream);
  }

  Future<void> _persistProgress(SharedPreferences prefs) async {
    await prefs.setStringList(
      _kCompleted,
      (_completed.toList()..sort()).map((day) => day.toString()).toList(),
    );

    final partial = <String>[];
    for (final entry in _partial.entries) {
      for (final stream in entry.value) {
        partial.add(_partialKey(entry.key, stream));
      }
    }
    await prefs.setStringList(_kPartial, partial);

    // The legacy keys are no longer authoritative once the new ones exist.
    await prefs.remove(_kLegacyCompleted);
    await prefs.remove(_kLegacyPartial);
  }

  /// Streak is only "alive" if the last completion was today or yesterday.
  int _liveStreak() {
    final today = _todayEpoch();
    if (_lastCompletionEpoch >= today - 1) return _streak;
    return 0;
  }

  // Whole days since the Unix epoch in local time.
  int _todayEpoch() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
  }
}
