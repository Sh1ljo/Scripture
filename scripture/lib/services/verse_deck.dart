import 'dart:math';
import 'curated_verses.dart';

/// A shuffled deck of verse IDs: every verse is dealt once before any verse
/// comes round again, and consecutive verses avoid sharing a chapter or theme
/// where the deck allows it.
class VerseDeck {
  /// How many recently dealt verses are remembered. A new pass is ordered so
  /// none of these come first, so a reshuffle never serves what you just saw.
  static const recentMemory = 40;

  /// How far into the deck to look for a verse that differs from the one on
  /// screen.
  static const varietyWindow = 12;

  final List<int> Function() _allIds;
  final CuratedEntry? Function(int id) _entryFor;
  final Random _rng;

  /// Verses not dealt yet in the current pass, in the order they will appear.
  List<int> cards = [];

  /// Most recently dealt verse IDs, oldest first.
  List<int> recent = [];

  VerseDeck({
    required List<int> Function() allIds,
    required CuratedEntry? Function(int id) entryFor,
    Random? random,
  })  : _allIds = allIds,
        _entryFor = entryFor,
        _rng = random ?? Random();

  /// Fingerprint of the verse list, so a saved deck can be discarded when an
  /// update adds or removes verses.
  String get signature {
    final ids = _allIds();
    return '${ids.length}:'
        '${ids.fold<int>(0, (a, b) => (a * 31 + b) & 0x7fffffff)}';
  }

  /// Load a saved deck, keeping only IDs that still exist. Falls back to a
  /// fresh shuffle when nothing usable was saved or the verse list changed.
  void restore({
    required String savedCards,
    required String? savedSignature,
    required List<int> savedRecent,
  }) {
    recent = List.of(savedRecent);
    final valid = _allIds().toSet();
    final parsed = savedCards
        .split(',')
        .map(int.tryParse)
        .whereType<int>()
        .where(valid.contains)
        .toList();
    cards = (savedSignature == signature && parsed.isNotEmpty)
        ? parsed
        : _freshPass();
  }

  /// Every verse once, shuffled, with the recently dealt ones at the back.
  List<int> _freshPass() {
    final ids = _allIds()..shuffle(_rng);
    final seen = recent.toSet();
    return [
      ...ids.where((id) => !seen.contains(id)),
      ...ids.where(seen.contains),
    ];
  }

  /// Note that [id] was shown by some other route (e.g. the verse of the day).
  void markShown(int id) {
    cards.remove(id);
    recent
      ..remove(id)
      ..add(id);
    while (recent.length > recentMemory) {
      recent.removeAt(0);
    }
  }

  /// Deal the next verse ID, or null when there are no verses at all.
  /// [current] is the verse on screen, used to keep neighbours varied.
  int? draw({int? current}) {
    if (_allIds().isEmpty) return null;
    if (cards.isEmpty) cards = _freshPass();

    var pick = 0;
    final now = current == null ? null : _entryFor(current);
    if (now != null) {
      final window = min(varietyWindow, cards.length);
      final otherChapter = <int>[];
      for (var i = 0; i < window; i++) {
        final e = _entryFor(cards[i]);
        if (e != null && !e.sameChapterAs(now)) otherChapter.add(i);
      }
      // Favour a different theme as well; otherwise settle for a new chapter.
      final otherTheme = otherChapter
          .where((i) => _entryFor(cards[i])!.category != now.category);
      if (otherTheme.isNotEmpty) {
        pick = otherTheme.first;
      } else if (otherChapter.isNotEmpty) {
        pick = otherChapter.first;
      }
    }
    final id = cards.removeAt(pick);
    markShown(id);
    return id;
  }
}
