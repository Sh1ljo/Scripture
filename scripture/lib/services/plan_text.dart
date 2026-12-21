/// Small localized string helpers for the "Bible in a year" plan.
///
/// Croatian counts use three plural forms, so "1 dan" / "2 dana" / "11 dana" /
/// "21 dan" can't be produced by a simple ternary. Keeping the rule here means
/// every screen agrees on the wording.
library;

/// Croatian noun for a count of days: 1 dan, 2 dana, 5 dana, 21 dan, 111 dana.
String croatianDays(int count) {
  final mod100 = count.abs() % 100;
  final mod10 = count.abs() % 10;
  if (mod10 == 1 && mod100 != 11) return 'dan';
  return 'dana';
}

/// "11 dana" / "11 days".
String daysCount(int count, {required bool hr}) =>
    hr ? '$count ${croatianDays(count)}' : '$count day${count == 1 ? '' : 's'}';

/// "DAN 12" / "DAY 12".
String dayLabel(int day, {required bool hr}) => '${hr ? 'DAN' : 'DAY'} $day';
