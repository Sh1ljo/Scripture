import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/database/models/verse.dart';
import 'package:scripture/database/models/verse_text.dart';

void main() {
  group('cleanVerseText', () {
    test('closes verses that end on a comma, semicolon or colon', () {
      expect(
          cleanVerseText('Jesus Christ our Lord,'), 'Jesus Christ our Lord.');
      expect(
          cleanVerseText('it is the gift of God:'), 'it is the gift of God.');
      expect(cleanVerseText('thinketh no evil;'), 'thinketh no evil.');
      expect(cleanVerseText('daj nam danas , '), 'daj nam danas.');
    });

    test('leaves finished sentences alone', () {
      expect(cleanVerseText('Jesus wept.'), 'Jesus wept.');
      expect(cleanVerseText('Što je istina?'), 'Što je istina?');
      expect(cleanVerseText('Hvalite Gospodina!'), 'Hvalite Gospodina!');
      expect(cleanVerseText('Rekao je: "Dođi."'), 'Rekao je: "Dođi."');
    });

    test('keeps a closing quote after replacing the comma', () {
      expect(cleanVerseText('He said "come,"'), 'He said "come."');
    });

    test('adds a full stop to a verse that has no ending mark', () {
      expect(cleanVerseText('čuvaj me svega'), 'čuvaj me svega.');
      expect(cleanVerseText('za vas - '), 'za vas.');
    });

    test('removes acrostic markers and extra spaces', () {
      expect(cleanVerseText('Blizu je Jahve. \$REŠ'), 'Blizu je Jahve.');
      expect(cleanVerseText('\$ALEF K tebi,  Jahve, uzdižem'),
          'K tebi, Jahve, uzdižem.');
    });

    test('empty text stays empty', () {
      expect(cleanVerseText('   '), '');
    });
  });

  group('Verse', () {
    final verse = Verse(
      id: 1,
      bookNameEn: 'Romans',
      bookNameHr: 'Rimljanima',
      chapter: 8,
      verse: 38,
      endVerse: 39,
      textEn: 'nor things to come,',
      textHr: '',
    );

    test('reference shows the verse range', () {
      expect(verse.getReference('en'), 'Romans 8:38–39');
      expect(verse.copyWith(endVerse: null).getReference('hr'),
          'Rimljanima 8:38–39');
    });

    test('display text falls back to English and is cleaned', () {
      expect(verse.getDisplayText('hr'), 'nor things to come.');
    });
  });

  group('assets/curated_verses.json', () {
    final entries =
        (jsonDecode(File('assets/curated_verses.json').readAsStringSync())
                as List<dynamic>)
            .cast<Map<String, dynamic>>();

    test('has a healthy number of unique verses', () {
      expect(entries.length, greaterThan(600));
      expect(entries.map((e) => e['id']).toSet().length, entries.length);
    });

    test('every verse reads as finished once cleaned', () {
      for (final e in entries) {
        for (final lang in ['en', 'hr']) {
          final raw = e[lang] as String;
          if (raw.isEmpty) continue;
          final shown = cleanVerseText(raw);
          final where = '${e['book']} ${e['chapter']}:${e['verse']} ($lang)';
          expect(shown, isNot(matches(RegExp(r'[,;:]\s*$'))), reason: where);
          expect(shown, isNot(contains('\$')), reason: where);
          expect(shown, isNot(contains('  ')), reason: where);
          expect(shown, matches(RegExp(r'''[.!?…]["”’')\]»]*$''')),
              reason: where);
        }
      }
    });
  });
}
