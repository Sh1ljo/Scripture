import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/services/curated_verses.dart';
import 'package:scripture/services/verse_deck.dart';

void main() {
  final entries =
      (jsonDecode(File('assets/curated_verses.json').readAsStringSync())
              as List<dynamic>)
          .map((e) => CuratedEntry.fromJson(e as Map<String, dynamic>))
          .toList();
  final byId = {for (final e in entries) e.id: e};

  VerseDeck newDeck([int seed = 1]) {
    final deck = VerseDeck(
      allIds: () => entries.map((e) => e.id).toList(),
      entryFor: (id) => byId[id],
      random: Random(seed),
    );
    deck.restore(savedCards: '', savedSignature: null, savedRecent: const []);
    return deck;
  }

  test('every verse is dealt exactly once per pass', () {
    final deck = newDeck();
    for (var pass = 0; pass < 3; pass++) {
      final dealt = [for (var i = 0; i < entries.length; i++) deck.draw()!];
      expect(dealt.toSet().length, entries.length, reason: 'pass $pass');
    }
  });

  test('a verse never comes back within the recent-memory window', () {
    final deck = newDeck(7);
    final dealt = <int>[];
    int? current;
    for (var i = 0; i < entries.length * 3; i++) {
      current = deck.draw(current: current)!;
      dealt.add(current);
    }
    for (var i = 0; i < dealt.length; i++) {
      final from = max(0, i - VerseDeck.recentMemory);
      expect(dealt.sublist(from, i), isNot(contains(dealt[i])),
          reason: 'position $i repeats a verse seen in the last '
              '${VerseDeck.recentMemory}');
    }
  });

  test('neighbouring verses avoid the same chapter', () {
    final deck = newDeck(3);
    int? current;
    var sameChapter = 0;
    const draws = 2000;
    for (var i = 0; i < draws; i++) {
      final next = deck.draw(current: current)!;
      if (current != null && byId[current]!.sameChapterAs(byId[next]!)) {
        sameChapter++;
      }
      current = next;
    }
    expect(sameChapter, lessThan(draws * 0.005));
  });

  test('a saved deck is restored, and discarded when the verse list changes',
      () {
    final deck = newDeck();
    for (var i = 0; i < 10; i++) {
      deck.draw();
    }
    final cards = deck.cards.join(',');

    final resumed = newDeck(99)
      ..restore(
        savedCards: cards,
        savedSignature: deck.signature,
        savedRecent: deck.recent,
      );
    expect(resumed.cards, deck.cards);
    expect(resumed.recent, deck.recent);

    final stale = newDeck(99)
      ..restore(
        savedCards: cards,
        savedSignature: 'old-signature',
        savedRecent: deck.recent,
      );
    expect(stale.cards.length, entries.length);
  });

  test('the verse of the day is taken out of the deck', () {
    final deck = newDeck();
    final id = deck.cards.last;
    deck.markShown(id);
    expect(deck.cards, isNot(contains(id)));
    expect(deck.recent.last, id);
  });
}
