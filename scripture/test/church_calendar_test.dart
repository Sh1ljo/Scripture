import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/services/church_calendar.dart';
import 'package:scripture/services/name_days.dart';

List<String> ids(DateTime day) =>
    [for (final feast in ChurchCalendar.feastsOn(day)) feast.id];

void main() {
  test('Easter falls on the known Sundays', () {
    final known = [
      DateTime(2025, 4, 20),
      DateTime(2026, 4, 5),
      DateTime(2027, 3, 28),
      DateTime(2028, 4, 16),
      DateTime(2038, 4, 25),
    ];
    for (final day in known) {
      expect(ChurchCalendar.easterSunday(day.year), day);
    }
  });

  test('moving feasts of 2027', () {
    expect(ids(DateTime(2027, 2, 10)), ['ash_wednesday']);
    expect(ids(DateTime(2027, 3, 28)), ['easter']);
    expect(ids(DateTime(2027, 5, 9)), ['ascension']);
    expect(ids(DateTime(2027, 5, 16)), ['pentecost']);
    expect(ids(DateTime(2027, 5, 27)), ['corpus_christi']);
    expect(ids(DateTime(2027, 11, 21)), ['christ_the_king']);
    expect(ids(DateTime(2027, 11, 28)), ['advent_first']);
    expect(ids(DateTime(2027, 1, 10)), ['baptism_of_the_lord']);
  });

  test('solemnities move out of Holy Week and Sundays', () {
    // 2024: 25 March was in Holy Week, 8 December an Advent Sunday.
    expect(ids(DateTime(2024, 4, 8)), contains('annunciation'));
    expect(ids(DateTime(2024, 3, 25)), isEmpty);
    expect(ids(DateTime(2024, 12, 9)), contains('immaculate_conception'));
    // 2035: 19 March was in Holy Week.
    expect(ids(DateTime(2035, 3, 17)), ['joseph']);
    // 2022: the Sacred Heart fell on 24 June.
    expect(ids(DateTime(2022, 6, 23)), contains('john_baptist_birth'));
  });

  test('Holy Family when Christmas is a Sunday', () {
    expect(ids(DateTime(2022, 12, 30)), ['holy_family']);
    expect(ids(DateTime(2027, 12, 26)), ['holy_family', 'stephen']);
  });

  test('every feast has an id of its own and both languages', () {
    final seen = <String, ChurchFeast>{};
    for (var year = 2025; year <= 2040; year++) {
      for (final list in ChurchCalendar.feastsOfYear(year).values) {
        for (final feast in list) {
          expect(seen.putIfAbsent(feast.id, () => feast), same(feast));
          expect(feast.name.hr, isNotEmpty);
          expect(feast.name.en, isNotEmpty);
          expect(feast.about.hr, isNotEmpty);
          expect(feast.about.en, isNotEmpty);
        }
      }
    }
    expect(seen, hasLength(86));
  });

  test('seasons', () {
    ChurchSeason on(int month, int day) =>
        ChurchCalendar.seasonOn(DateTime(2027, month, day));
    expect(on(1, 10), ChurchSeason.christmas);
    expect(on(1, 11), ChurchSeason.ordinary);
    expect(on(2, 10), ChurchSeason.lent);
    expect(on(3, 25), ChurchSeason.triduum);
    expect(on(3, 28), ChurchSeason.easter);
    expect(on(5, 16), ChurchSeason.easter);
    expect(on(5, 17), ChurchSeason.ordinary);
    expect(on(11, 28), ChurchSeason.advent);
    expect(on(12, 25), ChurchSeason.christmas);
  });

  test('every day of a leap year has name days', () {
    for (var i = 0; i < 366; i++) {
      final names = nameDaysOn(DateTime(2028, 1, 1 + i));
      expect(names, isNotEmpty);
      expect(names.every((name) => name.trim().isNotEmpty), isTrue);
    }
    expect(nameDaysOn(DateTime(2026, 12, 23)), ['Viktorija', 'Ivan']);
    expect(nameDaysOn(DateTime(2026, 12, 24)), ['Adam', 'Eva']);
  });
}
