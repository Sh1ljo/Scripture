import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/providers/reading_plan_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The plan is opt-in: it must stay off for a fresh install, but a reader who
/// was already part-way through must not be sent back to the intro page.
///
/// The calendar is a pace, not a gate: every day must be open so a reader can
/// read two days in one sitting.
///
/// There is no database in a unit test, so the plan length is stubbed out and
/// only the stored state and the day rules are exercised.
class _TestPlan extends ReadingPlanProvider {
  @override
  Future<int> readPlanLength() async => 365;
}

/// Whole days since the Unix epoch in local time, matching the provider.
int _today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day).millisecondsSinceEpoch ~/
      Duration.millisecondsPerDay;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('plan opt-in', () {
    test('a fresh install starts with the plan switched off', () async {
      final plan = _TestPlan();
      await plan.init();
      expect(plan.isEnabled, isFalse);
    });

    test('progress from before the update keeps the plan switched on',
        () async {
      SharedPreferences.setMockInitialValues({
        'plan_completed_days': ['1', '2', '3'],
      });
      final plan = _TestPlan();
      await plan.init();
      expect(plan.isEnabled, isTrue);
    });

    test('an explicit "off" is respected even with progress on record',
        () async {
      SharedPreferences.setMockInitialValues({
        'plan_enabled': false,
        'plan_completed_days': ['1', '2'],
      });
      final plan = _TestPlan();
      await plan.init();
      expect(plan.isEnabled, isFalse);
    });

    test('enabling and disabling round-trips through storage', () async {
      final plan = _TestPlan();
      await plan.init();
      expect(plan.isEnabled, isFalse);

      await plan.enablePlan();
      expect(plan.isEnabled, isTrue);
      expect(
        (await SharedPreferences.getInstance()).getBool('plan_enabled'),
        isTrue,
      );

      await plan.disablePlan();
      expect(plan.isEnabled, isFalse);
      expect(
        (await SharedPreferences.getInstance()).getBool('plan_enabled'),
        isFalse,
      );
    });
  });

  group('calendar anchor', () {
    test('starting day one on an old install shows no backlog', () async {
      // The app was opened a week before the reader started the plan, and that
      // first launch used to be the calendar's anchor.
      SharedPreferences.setMockInitialValues({
        'plan_enabled': false,
        'plan_start_epoch': _today() - 6,
      });
      final plan = _TestPlan();
      await plan.init();
      await plan.enablePlan();

      expect(plan.currentDay, 1);
      expect(plan.suggestedDay, 1);
      expect(plan.daysAvailable, 1);
      expect(plan.isBehind, isFalse);
    });

    test('a stale anchor with nothing read is pulled back to today', () async {
      SharedPreferences.setMockInitialValues({
        'plan_enabled': true,
        'plan_start_epoch': _today() - 6,
      });
      final plan = _TestPlan();
      await plan.init();

      expect(plan.suggestedDay, 1);
      expect(plan.isBehind, isFalse);
    });

    test('resuming keeps progress without a phantom backlog', () async {
      SharedPreferences.setMockInitialValues({
        'plan_enabled': false,
        'plan_completed_days': ['1', '2', '3'],
        'plan_start_epoch': _today() - 30,
      });
      final plan = _TestPlan();
      await plan.init();
      await plan.enablePlan();

      expect(plan.currentDay, 4);
      expect(plan.suggestedDay, 4);
      expect(plan.isBehind, isFalse);
    });

    test('a real missed day still counts as behind', () async {
      SharedPreferences.setMockInitialValues({
        'plan_enabled': true,
        'plan_completed_days': ['1'],
        'plan_start_epoch': _today() - 6,
      });
      final plan = _TestPlan();
      await plan.init();

      expect(plan.suggestedDay, 7);
      expect(plan.isBehind, isTrue);
    });
  });

  group('sequential unlocking', () {
    test('only the next unfinished day is open', () async {
      final plan = _TestPlan();
      await plan.init();
      await plan.enablePlan();

      // A fresh plan opens on day 1 and nothing else.
      expect(plan.currentDay, 1);
      expect(plan.latestAvailableDay, 1);
      expect(plan.isDayUnlocked(1), isTrue);
      expect(plan.isDayUnlocked(2), isFalse);
      expect(plan.isDayUnlocked(365), isFalse);
    });

    test('finishing a day unlocks the next one', () async {
      SharedPreferences.setMockInitialValues({
        'plan_completed_days': ['1', '2', '3'],
      });
      final plan = _TestPlan();
      await plan.init();
      await plan.enablePlan();

      // Day 4 is open; day 5 stays locked until day 4 is finished.
      expect(plan.currentDay, 4);
      expect(plan.latestAvailableDay, 4);
      expect(plan.isDayUnlocked(4), isTrue);
      expect(plan.isDayUnlocked(5), isFalse);

      // Finished days stay open so they can be re-read.
      expect(plan.isDayUnlocked(1), isTrue);
    });

    test('a gap in progress does not unlock past it', () async {
      // Days 1 and 3 are done but day 2 is not: the plan must not skip ahead.
      SharedPreferences.setMockInitialValues({
        'plan_completed_days': ['1', '3'],
      });
      final plan = _TestPlan();
      await plan.init();
      await plan.enablePlan();

      expect(plan.currentDay, 2);
      expect(plan.isDayUnlocked(2), isTrue);
      expect(plan.isDayUnlocked(3), isFalse);
      expect(plan.isDayUnlocked(4), isFalse);
    });
  });
}
