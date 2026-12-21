import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/services/plan_progress.dart';

void main() {
  group('nextUnreadDay', () {
    test('starts at day 1 when nothing is finished', () {
      expect(nextUnreadDay(<int>{}, 12), 1);
    });

    test('walks forward as days are finished in order', () {
      expect(nextUnreadDay({1}, 12), 2);
      expect(nextUnreadDay({1, 2, 3}, 12), 4);
    });

    test('fills the earliest gap after out-of-order catch-up', () {
      expect(nextUnreadDay({2}, 12), 1);
      expect(nextUnreadDay({1, 3}, 3), 2);
      expect(nextUnreadDay({12}, 12), 1);
    });

    test('returns the latest released day once everything is read', () {
      expect(nextUnreadDay({for (var d = 1; d <= 12; d++) d}, 12), 12);
    });
  });

  group('unreadCount', () {
    test('counts every released, unfinished day', () {
      expect(unreadCount(<int>{}, 12), 12);
      expect(unreadCount({1, 2, 3}, 12), 9);
      expect(unreadCount({12}, 12), 11);
    });

    test('ignores days that are finished beyond the released window', () {
      expect(unreadCount({for (var d = 1; d <= 12; d++) d}, 12), 0);
      expect(unreadCount(<int>{}, 0), 0);
    });
  });

  group('isDayReleased', () {
    test('is inclusive of both ends of the window', () {
      expect(isDayReleased(1, 12), isTrue);
      expect(isDayReleased(12, 12), isTrue);
      expect(isDayReleased(0, 12), isFalse);
      expect(isDayReleased(13, 12), isFalse);
    });
  });
}
