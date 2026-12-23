import 'church_calendar.dart';

const _monthsHr = [
  'Siječanj', 'Veljača', 'Ožujak', 'Travanj', 'Svibanj', 'Lipanj', //
  'Srpanj', 'Kolovoz', 'Rujan', 'Listopad', 'Studeni', 'Prosinac',
];
const _monthsHrGenitive = [
  'siječnja', 'veljače', 'ožujka', 'travnja', 'svibnja', 'lipnja', //
  'srpnja', 'kolovoza', 'rujna', 'listopada', 'studenoga', 'prosinca',
];
const _monthsEn = [
  'January', 'February', 'March', 'April', 'May', 'June', //
  'July', 'August', 'September', 'October', 'November', 'December',
];
const _daysHr = [
  'Ponedjeljak', 'Utorak', 'Srijeda', 'Četvrtak', 'Petak', 'Subota', //
  'Nedjelja',
];
const _daysEn = [
  'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', //
  'Sunday',
];

/// Column headings of a month, Monday first.
List<String> weekdayLetters(bool hr) => hr
    ? const ['po', 'ut', 'sr', 'če', 'pe', 'su', 'ne']
    : const ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];

String monthTitle(DateTime date, {required bool hr}) =>
    '${(hr ? _monthsHr : _monthsEn)[date.month - 1]} ${date.year}';

/// "23. prosinca" or "23 December".
String dayAndMonth(DateTime date, {required bool hr}) => hr
    ? '${date.day}. ${_monthsHrGenitive[date.month - 1]}'
    : '${date.day} ${_monthsEn[date.month - 1]}';

String weekdayName(DateTime date, {required bool hr}) =>
    (hr ? _daysHr : _daysEn)[date.weekday - 1];

String seasonName(ChurchSeason season, {required bool hr}) => switch (season) {
      ChurchSeason.advent => hr ? 'Došašće' : 'Advent',
      ChurchSeason.christmas => hr ? 'Božićno vrijeme' : 'Christmas',
      ChurchSeason.ordinary => hr ? 'Vrijeme kroz godinu' : 'Ordinary Time',
      ChurchSeason.lent => hr ? 'Korizma' : 'Lent',
      ChurchSeason.triduum => hr ? 'Vazmeno trodnevlje' : 'Easter Triduum',
      ChurchSeason.easter => hr ? 'Uskrsno vrijeme' : 'Easter',
    };
