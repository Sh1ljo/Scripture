import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/providers/prayers_provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/novena_detail_screen.dart';
import 'package:scripture/screens/prayer_detail_screen.dart';
import 'package:scripture/screens/prayers_screen.dart';
import 'package:scripture/services/prayers_data.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/completion_art.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _novenaEntrance = find.byWidgetPredicate(
  (widget) =>
      widget is CompletionArt && widget.motif == CompletionMotif.beadsEntrance,
);

/// A PrayersProvider with a scripted state so the screens can be tested
/// without shared preferences.
class _FakePrayersProvider extends PrayersProvider {
  int prayers = 0;
  final List<int> completedDaysTapped = [];
  bool started = false;
  final done = <int>{1};

  @override
  int countFor(String id) => id == 'francis' ? 3 : 0;

  @override
  bool isStarted(String id) => started && id == 'holy_spirit';

  @override
  int releasedDays(String id, int dayCount) => isStarted(id) ? 3 : 0;

  @override
  bool isDayCompleted(String id, int day) => done.contains(day);

  @override
  int completedDays(String id) => done.length;

  @override
  int currentDay(String id, int dayCount) => 2;

  @override
  Future<int> markPrayed(String id) async {
    prayers++;
    notifyListeners();
    return prayers;
  }

  @override
  Future<bool> completeNovenaDay(String id, int day, int dayCount) async {
    if (!done.add(day)) return false;
    completedDaysTapped.add(day);
    notifyListeners();
    return true;
  }
}

Future<void> _pump(
  WidgetTester tester, {
  required PrayersProvider provider,
  required Widget child,
}) async {
  // These scenarios assert the English UI; opt out of the Croatian default.
  final verses = VerseProvider(language: 'en');
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<PrayersProvider>.value(value: provider),
        ChangeNotifierProvider<VerseProvider>.value(value: verses),
      ],
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        home: child,
      ),
    ),
  );
}

void main() {
  testWidgets('prayers list shows counts and novena progress', (tester) async {
    // A tall surface keeps both list sections built on screen: the search
    // bar costs some height, so the default 600px viewport would lazily
    // drop the novenas section below the fold.
    tester.view.physicalSize = const Size(800, 6000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await _pump(
      tester,
      provider: _FakePrayersProvider()..started = true,
      child: const PrayersScreen(),
    );

    expect(find.text('PRAYERS'), findsNWidgets(2)); // app bar + section
    expect(find.text('NOVENAS'), findsOneWidget);
    expect(find.text('Novena to the Holy Spirit'), findsOneWidget);
    expect(find.text('Prayer of St. Francis'), findsOneWidget);
    expect(find.text('Prayed 3 times'), findsOneWidget);
    expect(find.text('Day 2 · 1/9'), findsOneWidget);
  });

  testWidgets('search filters prayers and folds diacritics', (tester) async {
    await _pump(
      tester,
      provider: _FakePrayersProvider()..started = true,
      child: const PrayersScreen(),
    );

    // Matching by title narrows the list and shows a count.
    await tester.enterText(find.byType(TextField), 'prayer of st francis');
    await tester.pump();
    expect(find.text('PRAYERS (1)'), findsOneWidget);
    expect(find.text('Prayer of St. Francis'), findsOneWidget);
    expect(find.text('NOVENAS'), findsNothing);

    // A diacritic-free query still matches Croatian text ("Oče naš").
    await tester.enterText(find.byType(TextField), 'oce');
    await tester.pump();
    expect(find.text('Our Father'), findsOneWidget);

    // A novena day theme is searchable too.
    await tester.enterText(find.byType(TextField), 'light of the church');
    await tester.pump();
    expect(find.text('NOVENAS (1)'), findsOneWidget);
    expect(find.text('PRAYERS'), findsOneWidget); // app bar only

    // No matches at all shows the empty state.
    await tester.enterText(find.byType(TextField), 'qqqxyz');
    await tester.pump();
    expect(find.text('No results.'), findsOneWidget);

    // Clearing the query returns the full list.
    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(find.text('Prayer of St. Francis'), findsOneWidget);
  });

  testWidgets('litanies can be filtered, searched and opened', (tester) async {
    await _pump(
      tester,
      provider: _FakePrayersProvider(),
      child: const PrayersScreen(),
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Litanies'));
    await tester.pumpAndSettle();
    expect(find.text('LITANIES'), findsOneWidget);
    expect(find.text('Prayer of St. Francis'), findsNothing);

    await tester.enterText(find.byType(TextField), 'lauretanske');
    await tester.pump();
    expect(find.text('LITANIES (1)'), findsOneWidget);
    await tester.tap(find.text('Litany of Loreto'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('LITANY'), findsOneWidget);
    expect(find.textContaining('Queen of peace, pray for us.'), findsOneWidget);
  });

  testWidgets('the novena filter finds a new entry without accents',
      (tester) async {
    await _pump(
      tester,
      provider: _FakePrayersProvider(),
      child: const PrayersScreen(),
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Novenas'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'therese');
    await tester.pump();

    expect(find.text('NOVENAS (1)'), findsOneWidget);
    expect(find.text('Novena to Saint Thérèse of Lisieux'), findsOneWidget);
  });

  test('catalogue uses unique progress IDs and complete bilingual novenas', () {
    final ids = [
      ...PrayersContent.prayers.map((entry) => entry.id),
      ...PrayersContent.litanies.map((entry) => entry.id),
      ...PrayersContent.novenas.map((entry) => entry.id),
    ];
    expect(ids.toSet(), hasLength(ids.length));

    for (final novena in PrayersContent.novenas) {
      // The Pompeian novena is six nine-day blocks (54 days) by tradition.
      expect(novena.days, hasLength(novena.id == 'pompeian_rosary' ? 54 : 9),
          reason: novena.id);
      for (final day in novena.days) {
        expect(day.theme.hr.trim(), isNotEmpty);
        expect(day.theme.en.trim(), isNotEmpty);
        expect(day.body.hr.trim(), isNotEmpty);
        expect(day.body.en.trim(), isNotEmpty);
      }
    }
  });

  test('new litanies and novenas are catalogued with their litanies', () {
    final litanyIds = PrayersContent.litanies.map((entry) => entry.id);
    expect(
      litanyIds,
      containsAll(
          ['litany_precious_blood', 'litany_holy_name', 'litany_all_saints']),
    );

    final novenas = {
      for (final novena in PrayersContent.novenas) novena.id: novena,
    };
    expect(
      novenas.keys,
      containsAll([
        'pompeian_rosary',
        'souls_purgatory',
        'padre_pio',
        'infant_jesus',
        'our_lady_of_health',
        'assumption',
      ]),
    );

    // Novenas whose tradition joins a litany carry its text in the frame
    // prayed around each day, not only in the standalone litanies list.
    String frame(NovenaData novena) =>
        '${novena.opening?.hr ?? ''}\n${novena.closing?.hr ?? ''}';
    expect(frame(novenas['st_joseph']!), contains('LITANIJE SVETOM JOSIPU'));
    expect(frame(novenas['st_anthony']!), contains('LITANIJE SVETOM ANTUNU'));
    expect(frame(novenas['st_jude']!), contains('LITANIJE SVETOM JUDI TADEJU'));
    expect(frame(novenas['infant_jesus']!), contains('LITANIJE DJETETU ISUSU'));
    expect(frame(novenas['our_lady_of_health']!),
        contains('LITANIJE GOSPI OD ZDRAVLJA'));
    expect(frame(novenas['assumption']!), contains('LITANIJE BLAŽENOJ'));
  });

  testWidgets('finishing a prayer counts it and plays the overlay',
      (tester) async {
    final provider = _FakePrayersProvider();
    await _pump(
      tester,
      provider: provider,
      child: PrayerDetailScreen(
        prayer: PrayersContent.prayers.first,
      ),
    );

    expect(find.text('Prayed 3 times'), findsOneWidget);
    await tester.tap(find.text('FINISH'));
    await tester.pump();
    await tester.pump();

    expect(provider.prayers, 1);
    expect(find.text('Amen.'), findsOneWidget);

    // Wait for the overlay to dismiss itself and finish its exit animation.
    await tester.pump(const Duration(seconds: 3));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Amen.'), findsNothing);
  });

  testWidgets('starting a novena reveals the nine beads and opens day one',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    final provider = PrayersProvider();
    addTearDown(provider.dispose);
    final novena = PrayersContent.novenas.first;
    await _pump(
      tester,
      provider: provider,
      child: NovenaDetailScreen(novena: novena),
    );

    expect(find.text('START NOVENA'), findsOneWidget);
    expect(find.text('FINISH DAY'), findsNothing);

    // The test font is much wider than the real one, so the page scrolls.
    await tester.ensureVisible(find.text('START NOVENA'));
    await tester.pump();
    await tester.tap(find.text('START NOVENA'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 240));
    expect(provider.isStarted(novena.id), isTrue);
    expect(provider.completedDays(novena.id), isZero);
    expect(_novenaEntrance, findsOneWidget);
    expect(tester.widget<CompletionArt>(_novenaEntrance).dayCount, 9);

    await tester.pumpAndSettle();
    expect(_novenaEntrance, findsNothing);
    expect(find.text('DAY 1'), findsOneWidget);
    expect(find.text('FINISH DAY'), findsOneWidget);
  });

  testWidgets('reduced motion opens day one without the entrance overlay',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    final provider = PrayersProvider();
    addTearDown(provider.dispose);
    await _pump(
      tester,
      provider: provider,
      child: NovenaDetailScreen(novena: PrayersContent.novenas.first),
    );

    // The test font is much wider than the real one, so the page scrolls.
    await tester.ensureVisible(find.text('START NOVENA'));
    await tester.pump();
    await tester.tap(find.text('START NOVENA'));
    await tester.pump();
    await tester.pump();

    expect(_novenaEntrance, findsNothing);
    expect(find.text('DAY 1'), findsOneWidget);
  });

  testWidgets('a started novena finishes the current day', (tester) async {
    final provider = _FakePrayersProvider()..started = true;
    await _pump(
      tester,
      provider: provider,
      child: NovenaDetailScreen(novena: PrayersContent.novenas.first),
    );

    // Continues on day 2 (day 1 is already finished).
    expect(_novenaEntrance, findsNothing);
    expect(find.text('DAY 2'), findsOneWidget);
    expect(find.text('DAY 2 · 1 of 9 days'), findsOneWidget);

    await tester.tap(find.text('FINISH DAY'));
    await tester.pump();
    await tester.pump();

    expect(provider.completedDaysTapped, [2]);
    expect(find.text('Day 2 complete.'), findsOneWidget);
    expect(find.text('FINISH DAY'), findsNothing);

    // The next bead fills in the middle of the screen.
    expect(find.text('Day 2'), findsOneWidget);
    expect(find.text('2 of 9 days'), findsOneWidget);

    // The moment steps aside on its own; the day stays finished.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Day 2'), findsNothing);
    expect(find.text('Day 2 complete.'), findsOneWidget);
  });

  testWidgets('filling the last missing bead celebrates the named novena once',
      (tester) async {
    final provider = _FakePrayersProvider()..started = true;
    provider.done.addAll([3, 4, 5, 6, 7, 8, 9]);
    final novena = PrayersContent.novenas.first;
    await _pump(tester,
        provider: provider, child: NovenaDetailScreen(novena: novena));
    await tester.tap(find.text('FINISH DAY'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text(novena.title.en), findsOneWidget);
    await tester.tap(find.text(novena.title.en));
    await tester.pumpAndSettle();
    expect(find.text(novena.title.en), findsNothing);
    expect(find.text('NOVENA COMPLETED'), findsOneWidget);
    expect(provider.completedDaysTapped, [2]);
  });
}
