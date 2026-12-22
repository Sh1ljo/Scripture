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
          cleanVerseText('it is the gift of God:'), 'It is the gift of God.');
      expect(cleanVerseText('thinketh no evil;'), 'Thinketh no evil.');
      expect(cleanVerseText('daj nam danas , '), 'Daj nam danas.');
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
      expect(cleanVerseText('čuvaj me svega'), 'Čuvaj me svega.');
      expect(cleanVerseText('za vas - '), 'Za vas.');
    });

    test('removes acrostic markers and extra spaces', () {
      expect(cleanVerseText('Blizu je Jahve. \$REŠ'), 'Blizu je Jahve.');
      expect(cleanVerseText('\$ALEF K tebi,  Jahve, uzdižem'),
          'K tebi, Jahve, uzdižem.');
    });

    test('does not add a full stop after another sentence mark', () {
      expect(cleanVerseText('Milošću ste spašeni! -'), 'Milošću ste spašeni!');
    });

    test('always starts with a capital letter', () {
      expect(cleanVerseText('čisto srce stvori mi.'), 'Čisto srce stvori mi.');
      expect(cleanVerseText('"đavla se klonite."'), '"Đavla se klonite."');
      expect(cleanVerseText('Već velika.'), 'Već velika.');
    });

    test('empty text stays empty', () {
      expect(cleanVerseText('   '), '');
    });
  });

  group('repairCroatianText', () {
    test('removes stray characters inside words', () {
      expect(repairCroatianText('tÓa iz narodÄa za p§iće'),
          'ta iz naroda za piće');
    });

    test('keeps folded verses but drops their number markers', () {
      expect(
        repairCroatianText('Bog tvoj?" [ (Psalms 42:12) Što si mi, dušo? ]'),
        'Bog tvoj?" Što si mi, dušo?',
      );
      expect(repairCroatianText('[6a] On odgovori: [6b]Evo.'),
          'On odgovori: Evo.');
    });

    test('drops junk and headings glued to the end', () {
      expect(repairCroatianText('po redu Melkisedekovu. ÷MELKISEDEKOVU'),
          'po redu Melkisedekovu.');
      expect(repairCroatianText('zvanog Marko. MISIJSKO PUTOVANJE'),
          'zvanog Marko.');
    });

    test('a placeholder counts as no text', () {
      expect(repairCroatianText('#'), '');
      expect(repairCroatianText('/'), '');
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

    test('Croatian reference uses the Croatian numbering', () {
      final psalm = verse.copyWith(hrRef: '51:12');
      expect(psalm.getReference('hr'), 'Rimljanima 51:12');
      expect(psalm.getReference('en'), 'Romans 8:38–39');
    });

    test('display text falls back to English and is cleaned', () {
      expect(verse.getDisplayText('hr'), 'Nor things to come.');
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

    test('every verse exists in both languages and starts with a capital', () {
      final capitalFirst =
          RegExp(r'^[^\p{L}\p{N}]*\p{Lu}', unicode: true);
      for (final e in entries) {
        for (final lang in ['en', 'hr']) {
          final where = '${e['book']} ${e['chapter']}:${e['verse']} ($lang)';
          expect(cleanVerseText(e[lang] as String), matches(capitalFirst),
              reason: where);
        }
      }
    });

    test('quotation marks are balanced', () {
      for (final e in entries) {
        for (final lang in ['en', 'hr']) {
          final where = '${e['book']} ${e['chapter']}:${e['verse']} ($lang)';
          expect('"'.allMatches(e[lang] as String).length.isEven, isTrue,
              reason: where);
        }
      }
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
