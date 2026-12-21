import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:scripture/widgets/day_complete_note.dart';
import 'package:provider/provider.dart';
import 'package:scripture/providers/reading_plan_provider.dart';
import 'package:scripture/providers/settings_provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/today_screen.dart';
import 'package:scripture/theme/app_theme.dart';

/// The plan started 11 days ago and nothing has been read yet: the calendar
/// suggests day 12 while the next unread day is still day 1.
class _BehindPlan extends ReadingPlanProvider {
  int restarts = 0;

  @override
  bool get isLoading => false;

  @override
  bool get isEnabled => true;

  @override
  int get planLength => 365;

  @override
  int get elapsedDays => 12;

  @override
  int get suggestedDay => 12;

  // Days unlock strictly in order: only day 1 is open until it is finished.
  @override
  int get latestAvailableDay => 1;

  @override
  int get currentDay => 1;

  @override
  int get daysAvailable => 12;

  @override
  bool get isBehind => true;

  @override
  bool get canReadToday => true;

  @override
  bool get isCaughtUp => false;

  @override
  bool get isPlanComplete => false;

  @override
  int get completedDays => 0;

  @override
  int get streak => 0;

  @override
  bool isDayCompleted(int day) => false;

  @override
  bool isDayUnlocked(int day) => day == 1;

  @override
  bool isStreamRead(int day, String stream) => false;

  @override
  void refresh() {}

  @override
  Future<void> restartPlan() async {
    restarts++;
    notifyListeners();
  }
}

/// A reader part-way through: days 1–3 are finished, so day 4 is open and
/// everything after it is locked.
class _MidPlan extends _BehindPlan {
  @override
  int get latestAvailableDay => 4;

  @override
  int get currentDay => 4;

  @override
  int get completedDays => 3;

  @override
  bool isDayCompleted(int day) => day >= 1 && day <= 3;

  @override
  bool isDayUnlocked(int day) => day >= 1 && day <= 4;
}

Future<void> _pumpToday(WidgetTester tester, ReadingPlanProvider plan) async {
  // These scenarios assert the English UI; opt out of the Croatian default.
  final verses = VerseProvider(language: 'en');
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ReadingPlanProvider>.value(value: plan),
        ChangeNotifierProvider<SettingsProvider>.value(
          value: SettingsProvider(),
        ),
        ChangeNotifierProvider<VerseProvider>.value(value: verses),
      ],
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        home: const TodayScreen(),
      ),
    ),
  );
  // Let the entrance animation settle.
  await tester.pump(const Duration(milliseconds: 600));
}

/// Pumps the frame that starts a route transition, then the transition itself.
Future<void> _settleRoute(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

void main() {
  testWidgets('a backlog can be browsed only up to the next unfinished day',
      (tester) async {
    await _pumpToday(tester, _BehindPlan());

    expect(find.text('DAY 1'), findsOneWidget);
    expect(find.textContaining("You're 11 days behind"), findsOneWidget);

    // Day 1 is the only open day, so the forward arrow is disabled: the
    // reader must finish this day before day 2 unlocks.
    final right = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.chevron_right),
        matching: find.byType(IconButton),
      ),
    );
    expect(right.onPressed, isNull);

    // Tapping it anyway does nothing.
    await tester.tap(find.byIcon(Icons.chevron_right), warnIfMissed: false);
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('DAY 1'), findsOneWidget);
  });

  testWidgets('finished days stay open and the next one unlocks',
      (tester) async {
    await _pumpToday(tester, _MidPlan());

    // The plan opens on the next unfinished day.
    expect(find.text('DAY 4'), findsOneWidget);

    // Back to a finished day...
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('DAY 3'), findsOneWidget);

    // ...and forward again, but never past day 4.
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('DAY 4'), findsOneWidget);

    final right = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.chevron_right),
        matching: find.byType(IconButton),
      ),
    );
    expect(right.onPressed, isNull);
  });

  testWidgets('the day picker locks every day past the current one',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await _pumpToday(tester, _MidPlan());

    await tester.tap(find.text('CATCH UP'));
    await _settleRoute(tester);

    expect(find.text('PICK A DAY'), findsOneWidget);
    expect(
      find.textContaining('finish day 4 to open the next'),
      findsOneWidget,
    );

    // Day 5 is listed but locked: its chip has no tap handler at all.
    final lockedChip = tester.widget<InkWell>(
      find.ancestor(of: find.text('5'), matching: find.byType(InkWell)).first,
    );
    expect(lockedChip.onTap, isNull);

    // The open day's chip does have one.
    final openChip = tester.widget<InkWell>(
      find.ancestor(of: find.text('4'), matching: find.byType(InkWell)).first,
    );
    expect(openChip.onTap, isNotNull);

    // An unlocked day can be picked. Tap the chip itself: the small check
    // badge sits over the digit, so tapping the text would miss.
    final chip2 =
        find.ancestor(of: find.text('2'), matching: find.byType(InkWell)).first;
    await tester.ensureVisible(chip2);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.tap(chip2);
    await _settleRoute(tester);
    expect(find.text('DAY 2'), findsOneWidget);
  });

  testWidgets('the plan can be restarted from the overflow menu',
      (tester) async {
    final plan = _BehindPlan();
    await _pumpToday(tester, plan);

    await tester.tap(find.byIcon(Icons.more_vert));
    await _settleRoute(tester);

    await tester.tap(find.text('Start plan over'));
    await _settleRoute(tester);

    expect(find.text('START THE PLAN OVER?'), findsOneWidget);
    await tester.tap(find.text('START OVER'));
    await _settleRoute(tester);

    expect(plan.restarts, 1);
  });

  testWidgets('the catch-up flow fits a phone-sized screen', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await _pumpToday(tester, _BehindPlan());

    await tester.tap(find.text('CATCH UP'));
    await _settleRoute(tester);

    // The sheet opens and fits; only the open day can be picked.
    expect(find.text('PICK A DAY'), findsOneWidget);
    await tester.tap(find.text('1'));
    await _settleRoute(tester);

    expect(find.text('DAY 1'), findsOneWidget);
  });

  testWidgets('a plan with no data explains itself instead of spinning forever',
      (tester) async {
    final plan = _EmptyPlan();
    // English scenario (see _pumpToday).
    final verses = VerseProvider(language: 'en');
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<ReadingPlanProvider>.value(value: plan),
          ChangeNotifierProvider<SettingsProvider>.value(
            value: SettingsProvider(),
          ),
          ChangeNotifierProvider<VerseProvider>.value(value: verses),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const TodayScreen(),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('The reading plan is missing.'), findsOneWidget);
  });

  testWidgets('an unstarted plan explains itself instead of showing a day',
      (tester) async {
    await _pumpToday(tester, _NotStartedPlan());

    // What it is, how it works, and the one action that begins it.
    expect(find.text('The Bible in a year'), findsOneWidget);
    expect(find.textContaining('Each day, read a passage'), findsOneWidget);
    expect(find.textContaining('If you miss a day'), findsOneWidget);
    expect(find.text('Start day one'), findsOneWidget);

    // No day is on screen and nothing can be marked before it is started.
    expect(find.text('DAY 1'), findsNothing);
    expect(find.textContaining('behind'), findsNothing);
  });

  testWidgets('starting the plan opens the first day in place', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    final plan = _NotStartedPlan();
    await _pumpToday(tester, plan);

    await tester.tap(find.text('Start day one'));
    await tester.pump();

    expect(plan.isEnabled, isTrue);
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('DAY 1'), findsOneWidget);
    expect(find.text('Start day one'), findsNothing);
  });

  testWidgets('the intro fits a phone-sized screen', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await _pumpToday(tester, _NotStartedPlan());

    expect(find.text('Start day one'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  testWidgets(
      'preview rows become readings and the book belongs to the finished day',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    const channel = MethodChannel('com.tekartik.sqflite');
    databaseFactory = databaseFactorySqflitePlugin;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      switch (call.method) {
        case 'getDatabasesPath':
          return 'test_database';
        case 'databaseExists':
          return true;
        case 'openDatabase':
          return 1;
        case 'execute':
          return null;
        case 'query':
          final sql = call.arguments['sql'] as String;
          if (sql == 'PRAGMA user_version') {
            return [
              {'user_version': 1}
            ];
          }
          if (sql.contains('MAX(day)')) {
            return [
              {'max': 365}
            ];
          }
          if (sql.contains('FROM reading_plan')) {
            final day = call.arguments['arguments'][0] as int;
            return [
              for (final stream in ['ot', 'nt', 'psalm'])
                {
                  'day': day,
                  'stream': stream,
                  'start_id': 1,
                  'end_id': 1,
                  'ref_en': '$stream passage $day',
                  'ref_hr': '$stream čitanje $day'
                }
            ];
          }
          if (sql.contains('FROM bible_table')) return [];
      }
      throw StateError('Unexpected SQL call: ${call.method} ${call.arguments}');
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    SharedPreferences.setMockInitialValues({});
    final plan = ReadingPlanProvider();
    await plan.init();
    await _pumpToday(tester, plan);
    await tester.pumpAndSettle();
    expect(find.text('psalm passage 1'), findsOneWidget);
    expect(plan.isEnabled, isFalse);

    await tester.tap(find.text('Start day one'));
    await tester.pumpAndSettle();
    for (final stream in ['ot', 'nt', 'psalm']) {
      final ref = find.text('$stream passage 1');
      await tester.ensureVisible(ref);
      await tester.tap(ref);
      await tester.pumpAndSettle();
      await tester.tap(find.text('MARK AS READ'));
      await tester.pumpAndSettle();
    }
    expect(plan.currentDay, 2);
    expect(find.text('DAY 1'), findsOneWidget);
    expect(tester.widget<DayCompleteNote>(find.byType(DayCompleteNote)).animate,
        isTrue);
    // The celebration sits above the readings, not below them.
    expect(
      tester.getTopLeft(find.byType(DayCompleteNote)).dy,
      lessThan(tester.getTopLeft(find.text('ot passage 1')).dy),
    );
    await tester.ensureVisible(find.byIcon(Icons.chevron_right));
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();
    expect(find.byType(DayCompleteNote), findsNothing);
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();
    expect(tester.widget<DayCompleteNote>(find.byType(DayCompleteNote)).animate,
        isFalse);
  });

  testWidgets('the finished-day note fades away and gives its space back',
      (tester) async {
    await tester.pumpWidget(_noteHost(animate: false));
    await tester.pump();

    expect(find.text('Današnja čitanja su završena.'), findsOneWidget);

    // It rests, fades out, then closes up so no gap is left behind.
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump(const Duration(milliseconds: 450));

    expect(find.text('Današnja čitanja su završena.'), findsNothing);
    expect(tester.getSize(find.byType(DayCompleteNote)).height, lessThan(1));
  });

  testWidgets('a tap ends the finished-day note early', (tester) async {
    await tester.pumpWidget(_noteHost(animate: true));
    await tester.pump(const Duration(milliseconds: 100));

    // Tapped while the book is still being drawn: it goes without waiting.
    await tester.tap(find.byType(DayCompleteNote));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));
    await tester.pump(const Duration(milliseconds: 450));

    expect(find.text('Današnja čitanja su završena.'), findsNothing);
    expect(tester.getSize(find.byType(DayCompleteNote)).height, lessThan(1));
  });
}

Widget _noteHost({required bool animate}) => MaterialApp(
      theme: AppTheme.lightTheme,
      home: Scaffold(
        body: Center(child: DayCompleteNote(hr: true, animate: animate)),
      ),
    );

/// A plan the reader has never started.
class _NotStartedPlan extends ReadingPlanProvider {
  bool _enabled = false;

  @override
  bool get isLoading => false;

  @override
  bool get isEnabled => _enabled;

  @override
  int get planLength => 365;

  @override
  int get latestAvailableDay => _enabled ? 1 : 0;

  @override
  int get currentDay => 1;

  @override
  int get daysAvailable => _enabled ? 1 : 0;

  @override
  bool get isBehind => false;

  @override
  bool get canReadToday => _enabled;

  @override
  bool get isCaughtUp => false;

  @override
  bool get isPlanComplete => false;

  @override
  int get completedDays => 0;

  @override
  int get streak => 0;

  @override
  bool isDayCompleted(int day) => false;

  @override
  bool isDayUnlocked(int day) => _enabled && day == 1;

  @override
  bool isStreamRead(int day, String stream) => false;

  @override
  void refresh() {}

  @override
  Future<void> enablePlan() async {
    _enabled = true;
    notifyListeners();
  }

  @override
  Future<void> disablePlan() async {
    _enabled = false;
    notifyListeners();
  }
}

class _EmptyPlan extends ReadingPlanProvider {
  @override
  bool get isLoading => false;

  @override
  int get planLength => 0;

  @override
  void refresh() {}
}
