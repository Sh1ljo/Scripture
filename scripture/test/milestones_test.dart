import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/providers/favorites_provider.dart';
import 'package:scripture/providers/journal_provider.dart';
import 'package:scripture/providers/milestones_provider.dart';
import 'package:scripture/providers/prayers_provider.dart';
import 'package:scripture/providers/reading_plan_provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/milestones_screen.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestPlan extends ReadingPlanProvider {
  @override
  Future<int> readPlanLength() async => 365;
}

class _TestJournal extends JournalProvider {
  List<JournalEntry> visible = const [];

  @override
  List<JournalEntry> get entries => visible;

  void open(List<JournalEntry> entries) {
    visible = entries;
    notifyListeners();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late PrayersProvider prayers;
  late _TestJournal journal;

  /// Starts the app's providers from whatever is in storage.
  Future<MilestonesProvider> start() async {
    prayers = PrayersProvider();
    await prayers.load();
    final plan = _TestPlan();
    await plan.init();
    journal = _TestJournal();
    final milestones = MilestonesProvider(
      prayers: prayers,
      favorites: FavoritesProvider(),
      plan: plan,
      journal: journal,
    );
    await milestones.load();
    return milestones;
  }

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('a fresh install has no milestones', () async {
    final milestones = await start();
    expect(Milestone.values.where(milestones.isReached), isEmpty);
  });

  test('a milestone is dated when it happens and kept after a restart',
      () async {
    var milestones = await start();
    await prayers.markPrayed('francis');
    await pumpEventQueue();
    final date = milestones.dateOf(Milestone.firstPrayer);
    expect(date, isNotNull);
    expect(milestones.isReached(Milestone.hundredPrayers), isFalse);

    milestones = await start();
    expect(milestones.dateOf(Milestone.firstPrayer)!.millisecondsSinceEpoch,
        date!.millisecondsSinceEpoch);
  });

  test('progress from before the update counts, without a made-up date',
      () async {
    SharedPreferences.setMockInitialValues({
      'prayer_count_francis': 60,
      'prayer_count_our_father': 40,
      'plan_completed_days': [for (var day = 1; day <= 30; day++) '$day'],
      'novena_start_holy_spirit': 1,
      'novena_done_holy_spirit': [for (var day = 1; day <= 9; day++) '$day'],
    });
    var milestones = await start();
    const earlier = {
      Milestone.firstPrayer,
      Milestone.firstDay,
      Milestone.firstNovena,
      Milestone.thirtyDays,
      Milestone.hundredPrayers,
    };
    expect(Milestone.values.where(milestones.isReached).toSet(), earlier);
    expect(earlier.map(milestones.dateOf), everyElement(isNull));

    // Starting the novena over does not take the milestone away.
    await prayers.restartNovena('holy_spirit');
    milestones = await start();
    expect(milestones.isReached(Milestone.firstNovena), isTrue);
    expect(milestones.dateOf(Milestone.firstNovena), isNull);
  });

  test('the first journal entry keeps its own date', () async {
    final milestones = await start();
    final first = DateTime(2026, 3, 4);
    journal.open([
      JournalEntry(id: 2, createdAt: DateTime(2026, 5, 6), text: 'b'),
      JournalEntry(id: 1, createdAt: first, text: 'a'),
    ]);
    expect(milestones.dateOf(Milestone.firstEntry), first);
    await pumpEventQueue();
  });

  for (final still in [false, true]) {
    testWidgets('the page lists every milestone${still ? ', motion off' : ''}',
        (tester) async {
      tester.view.physicalSize = const Size(390, 1200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      if (still) {
        tester.platformDispatcher.accessibilityFeaturesTestValue =
            const FakeAccessibilityFeatures(disableAnimations: true);
        addTearDown(
            tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
      }
      SharedPreferences.setMockInitialValues({'prayer_count_francis': 1});
      final milestones = await start();
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider<MilestonesProvider>.value(value: milestones),
          ChangeNotifierProvider(create: (_) => VerseProvider(language: 'en')),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const MilestonesScreen(),
        ),
      ));
      // The light never stops moving, so this can't wait for it to settle.
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(seconds: 2));

      for (final milestone in Milestone.values) {
        expect(find.text(milestone.title.en), findsOneWidget);
      }
      expect(find.text('From before'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
