import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/services/plan_text.dart';

void main() {
  group('croatianDays', () {
    test('uses "dan" for 1, 21, 31 and 101', () {
      for (final n in [1, 21, 31, 101, 1001]) {
        expect(croatianDays(n), 'dan', reason: 'for $n');
      }
    });

    test('uses "dana" for everything else, including 11 to 14', () {
      for (final n in [0, 2, 3, 4, 5, 10, 11, 12, 13, 14, 20, 25, 100, 111]) {
        expect(croatianDays(n), 'dana', reason: 'for $n');
      }
    });
  });

  test('daysCount localizes for both languages', () {
    expect(daysCount(1, hr: true), '1 dan');
    expect(daysCount(11, hr: true), '11 dana');
    expect(daysCount(21, hr: true), '21 dan');

    expect(daysCount(1, hr: false), '1 day');
    expect(daysCount(11, hr: false), '11 days');
  });

  test('dayLabel localizes for both languages', () {
    expect(dayLabel(12, hr: true), 'DAN 12');
    expect(dayLabel(12, hr: false), 'DAY 12');
  });
}
