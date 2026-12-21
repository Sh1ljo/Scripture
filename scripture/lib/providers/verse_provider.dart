import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../database/models/verse.dart';
import '../services/curated_verses.dart';
import '../services/verse_deck.dart';

class VerseProvider extends ChangeNotifier {
  static const _kDeck = 'verse_deck';
  static const _kDeckSignature = 'verse_deck_signature';
  static const _kRecent = 'recent_verse_ids';

  /// Language used until the reader picks one (first launch, onboarding).
  static const defaultLanguage = 'hr';

  /// [language] is only the value before [init] restores the saved choice;
  /// tests use it to pick a language without touching preferences.
  VerseProvider({String language = defaultLanguage})
      : _currentLanguage = language;

  late final VerseDeck _deck = VerseDeck(
    allIds: () => CuratedVerses.instance.ids,
    entryFor: CuratedVerses.instance.entryFor,
  );

  Verse? _currentVerse;
  String _currentLanguage;
  bool _isLoading = false;
  bool _isFetching = false;
  bool _currentIsDaily = false;

  Verse? get currentVerse => _currentVerse;
  String get currentLanguage => _currentLanguage;
  bool get isLoading => _isLoading;
  bool get isFetching => _isFetching;

  /// True while the screen is showing today's \"verse of the day\" (before the
  /// reader taps next/shake to start exploring random verses).
  bool get currentIsDaily => _currentIsDaily;

  List<int> get _curatedIds => CuratedVerses.instance.ids;

  // Whole days since the Unix epoch, in local time.
  static int _todayEpoch() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day).millisecondsSinceEpoch ~/
        Duration.millisecondsPerDay;
  }

  // Initialize provider and load last saved verse/language/history
  Future<void> init() async {
    _isLoading = true;
    notifyListeners();

    // 1. Load the curated verse list.
    await CuratedVerses.instance.load();

    // 2. Restore preferences and the shuffled deck.
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString('current_language') ?? defaultLanguage;
    _deck.restore(
      savedCards: prefs.getString(_kDeck) ?? '',
      savedSignature: prefs.getString(_kDeckSignature),
      savedRecent: (prefs.getStringList(_kRecent) ?? [])
          .map((idStr) => int.tryParse(idStr) ?? 0)
          .where((id) => id != 0)
          .toList(),
    );

    // 3. First open of a new day → greet with the stable "verse of the day".
    final lastDailyEpoch = prefs.getInt('last_daily_epoch');
    final todayEpoch = _todayEpoch();
    if (lastDailyEpoch != todayEpoch) {
      final daily = await DatabaseHelper.instance
          .getDailyVerse(todayEpoch, curatedIds: _curatedIds);
      if (daily != null) {
        _currentVerse = daily;
        _currentIsDaily = true;
        _deck.markShown(daily.id);
        await prefs.setInt('last_daily_epoch', todayEpoch);
        await prefs.setInt('last_verse_id', daily.id);
        await _saveDeck(prefs);
      }
    }

    // 4. Otherwise restore the last verse the reader was on.
    if (_currentVerse == null) {
      final lastVerseId = prefs.getInt('last_verse_id');
      if (lastVerseId != null) {
        _currentVerse = await DatabaseHelper.instance.getVerseById(lastVerseId);
      }
    }

    // 5. Nothing saved yet — draw the first one from the deck.
    if (_currentVerse == null) {
      await _loadNextVerseInternal(prefs);
    }

    _isLoading = false;
    notifyListeners();
  }

  /// Jump to today's verse of the day (e.g. from a reminder notification).
  Future<void> showDailyVerse() async {
    final prefs = await SharedPreferences.getInstance();
    final today = _todayEpoch();
    final daily = await DatabaseHelper.instance
        .getDailyVerse(today, curatedIds: _curatedIds);
    if (daily != null) {
      _currentVerse = daily;
      _currentIsDaily = true;
      _deck.markShown(daily.id);
      await prefs.setInt('last_daily_epoch', today);
      await prefs.setInt('last_verse_id', daily.id);
      await _saveDeck(prefs);
      notifyListeners();
    }
  }

  Future<void> _saveDeck(SharedPreferences prefs) async {
    await prefs.setString(_kDeck, _deck.cards.join(','));
    await prefs.setString(_kDeckSignature, _deck.signature);
    await prefs.setStringList(
      _kRecent,
      _deck.recent.map((id) => id.toString()).toList(),
    );
  }

  // Fetch the next verse from the deck and persist the new state.
  Future<void> _loadNextVerseInternal(SharedPreferences prefs) async {
    // A deck entry whose row can't be loaded is skipped rather than shown.
    for (var attempt = 0; attempt < 5; attempt++) {
      final id = _deck.draw(current: _currentVerse?.id);
      if (id == null) return;
      final verse = await DatabaseHelper.instance.getVerseById(id);
      if (verse == null) continue;

      _currentVerse = verse;
      await prefs.setInt('last_verse_id', id);
      await _saveDeck(prefs);
      return;
    }
  }

  // Toggle language between 'en' and 'hr'
  Future<void> toggleLanguage() async {
    _currentLanguage = _currentLanguage == 'en' ? 'hr' : 'en';
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('current_language', _currentLanguage);
  }

  // Set specific language
  Future<void> setLanguage(String lang) async {
    if (lang != 'en' && lang != 'hr') return;

    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setString('current_language', lang)) {
      throw StateError('Could not save the language.');
    }

    _currentLanguage = lang;
    notifyListeners();
  }

  // Fetch next random verse smoothly without trigger-flashing the loading spinner
  Future<void> fetchNextVerse() async {
    if (_isFetching || _isLoading) return;
    _isFetching = true;
    _currentIsDaily = false; // exploring random verses now

    final prefs = await SharedPreferences.getInstance();
    await _loadNextVerseInternal(prefs);

    _isFetching = false;
    notifyListeners();
  }
}
