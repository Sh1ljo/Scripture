import 'prayers_data.dart' show L10nText;

part 'church_feasts_data.dart';

/// How solemnly a day is kept, highest first.
enum FeastRank { solemnity, feast, memorial, observance }

/// A day of the Church year worth telling the reader about.
class ChurchFeast {
  final String id;
  final FeastRank rank;
  final L10nText name;
  final L10nText about;

  const ChurchFeast({
    required this.id,
    required this.rank,
    required this.name,
    required this.about,
  });
}

enum ChurchSeason { advent, christmas, ordinary, lent, triduum, easter }

/// The Catholic calendar as kept in Croatia. Only the date part of a
/// [DateTime] is read.
class ChurchCalendar {
  const ChurchCalendar._();

  /// Easter Sunday of the Gregorian calendar (the Meeus/Jones/Butcher rule).
  static DateTime easterSunday(int year) {
    final a = year % 19;
    final b = year ~/ 100;
    final c = year % 100;
    final d = b ~/ 4;
    final e = b % 4;
    final f = (b + 8) ~/ 25;
    final g = (b - f + 1) ~/ 3;
    final h = (19 * a + b - d - g + 15) % 30;
    final i = c ~/ 4;
    final k = c % 4;
    final l = (32 + 2 * e + 2 * i - h - k) % 7;
    final m = (a + 11 * h + 22 * l) ~/ 451;
    final n = h + l - 7 * m + 114;
    return DateTime(year, n ~/ 31, n % 31 + 1);
  }

  static DateTime firstSundayOfAdvent(int year) {
    final earliest = DateTime(year, 11, 27);
    return DateTime(year, 11, 27 + (DateTime.sunday - earliest.weekday));
  }

  /// The Sunday after Epiphany, which ends the Christmas season.
  static DateTime baptismOfTheLord(int year) {
    final earliest = DateTime(year, 1, 7);
    return DateTime(year, 1, 7 + (DateTime.sunday - earliest.weekday));
  }

  static ChurchSeason seasonOn(DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    final easter = easterSunday(day.year);
    DateTime fromEaster(int days) =>
        DateTime(easter.year, easter.month, easter.day + days);

    if (!day.isAfter(baptismOfTheLord(day.year))) return ChurchSeason.christmas;
    if (day.month == 12 && day.day >= 25) return ChurchSeason.christmas;
    if (!day.isBefore(firstSundayOfAdvent(day.year))) return ChurchSeason.advent;
    if (!day.isBefore(fromEaster(-46)) && day.isBefore(fromEaster(-3))) {
      return ChurchSeason.lent;
    }
    if (!day.isBefore(fromEaster(-3)) && day.isBefore(easter)) {
      return ChurchSeason.triduum;
    }
    if (!day.isBefore(easter) && !day.isAfter(fromEaster(49))) {
      return ChurchSeason.easter;
    }
    return ChurchSeason.ordinary;
  }

  /// The feasts of [date], the most solemn first. Empty on an ordinary day.
  static List<ChurchFeast> feastsOn(DateTime date) =>
      feastsOfYear(date.year)[DateTime(date.year, date.month, date.day)] ??
      const [];

  static final Map<int, Map<DateTime, List<ChurchFeast>>> _years = {};

  /// Every day of [year] that has a feast, for drawing a whole month.
  static Map<DateTime, List<ChurchFeast>> feastsOfYear(int year) =>
      _years.putIfAbsent(year, () => _buildYear(year));

  static Map<DateTime, List<ChurchFeast>> _buildYear(int year) {
    final days = <DateTime, List<ChurchFeast>>{};
    void add(DateTime day, ChurchFeast feast) =>
        days.putIfAbsent(day, () => []).add(feast);

    final easter = easterSunday(year);
    DateTime fromEaster(int offset) =>
        DateTime(year, easter.month, easter.day + offset);

    for (final entry in _fromEaster.entries) {
      add(fromEaster(entry.key), entry.value);
    }

    final advent = firstSundayOfAdvent(year);
    add(advent, _firstAdvent);
    add(DateTime(year, advent.month, advent.day - 7), _christTheKing);
    add(baptismOfTheLord(year), _baptism);

    final christmas = DateTime(year, 12, 25);
    add(
      christmas.weekday == DateTime.sunday
          ? DateTime(year, 12, 30)
          : DateTime(year, 12, 25 + DateTime.sunday - christmas.weekday),
      _holyFamily,
    );

    // Holy Week, the Easter octave and Ash Wednesday leave no room for saints.
    final palmSunday = fromEaster(-7);
    final lowSunday = fromEaster(7);
    bool closed(DateTime day) =>
        day == fromEaster(-46) ||
        (!day.isBefore(palmSunday) && !day.isAfter(lowSunday));

    for (final fixed in _fixed) {
      var day = DateTime(year, fixed.month, fixed.day);
      final feast = fixed.feast;
      switch (feast.id) {
        case 'joseph':
          if (!day.isBefore(palmSunday) && !day.isAfter(lowSunday)) {
            day = fromEaster(-8);
          } else if (day.weekday == DateTime.sunday) {
            day = DateTime(year, 3, 20);
          }
        case 'annunciation':
          if (!day.isBefore(palmSunday) && !day.isAfter(lowSunday)) {
            day = fromEaster(8);
          } else if (day.weekday == DateTime.sunday) {
            day = DateTime(year, 3, 26);
          }
        case 'immaculate_conception':
          if (day.weekday == DateTime.sunday) day = DateTime(year, 12, 9);
        case 'john_baptist_birth':
          // Gives way to Corpus Christi and the Sacred Heart.
          if (day == fromEaster(60) || day == fromEaster(68)) {
            day = DateTime(year, 6, 23);
          }
        default:
          if (feast.rank != FeastRank.solemnity && closed(day)) continue;
      }
      add(day, feast);
    }

    for (final list in days.values) {
      list.sort((a, b) => a.rank.index.compareTo(b.rank.index));
    }
    return days;
  }
}
