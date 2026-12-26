import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/database/models/verse.dart';
import 'package:scripture/providers/favorites_provider.dart';
import 'package:scripture/providers/journal_provider.dart';
import 'package:scripture/providers/milestones_provider.dart';
import 'package:scripture/providers/prayers_provider.dart';
import 'package:scripture/providers/reading_plan_provider.dart';
import 'package:scripture/providers/settings_provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/bible_screen.dart';
import 'package:scripture/screens/calendar_screen.dart';
import 'package:scripture/screens/main_shell.dart';
import 'package:scripture/screens/prayers_screen.dart';
import 'package:scripture/screens/story_screen.dart';
import 'package:scripture/services/tour_steps.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/app_tour.dart';
import 'package:scripture/widgets/tour_target.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class _Verses extends VerseProvider {
  _Verses(String language) : super(language: language);

  int asked = 0;

  @override
  final currentVerse = Verse(
    id: 1,
    bookNameEn: 'Psalms',
    bookNameHr: 'Psalmi',
    chapter: 121,
    verse: 2,
    textEn: 'My help comes from the Lord.',
    textHr: 'Pomoć je moja od Jahve.',
  );

  @override
  bool get currentIsDaily => true;

  @override
  Future<void> fetchNextVerse() async => asked++;
}

class _Favorites extends FavoritesProvider {
  final saved = <int>{};

  @override
  Future<void> loadFavorites() async {}

  @override
  bool isFavorite(int verseId) => saved.contains(verseId);

  @override
  Future<void> toggleFavorite(Verse verse) async {
    if (!saved.remove(verse.id)) saved.add(verse.id);
    notifyListeners();
  }
}

class _Plan extends ReadingPlanProvider {
  @override
  Future<int> readPlanLength() async => 365;
}

/// The tour never stops moving, so pumpAndSettle would never return. This is
/// long enough for any step to find its place and show its card.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const database = MethodChannel('com.tekartik.sqflite');
  const secureScreen = MethodChannel('scripture/secure_screen');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  late _Verses verses;
  late _Favorites favorites;
  late List<Map<String, Object>> books;

  // The real letters: the test font is much wider and would not fit a small
  // screen.
  setUpAll(() async {
    const weights = {
      'CrimsonPro': ['Regular', 'SemiBold', 'Italic'],
      'Inter': ['Regular', 'Medium', 'SemiBold', 'Bold'],
    };
    for (final MapEntry(key: family, value: files) in weights.entries) {
      final loader = FontLoader(family);
      for (final file in files) {
        loader.addFont(rootBundle.load('assets/fonts/$family-$file.ttf'));
      }
      await loader.load();
    }
  });
  setUpAll(() => databaseFactory = databaseFactorySqflitePlugin);
  setUp(() {
    SharedPreferences.setMockInitialValues({AppTour.pendingPreference: true});
    books = [
      for (var i = 1; i <= 66; i++)
        {
          'book_number': i,
          'book_name_en': 'Book $i',
          'book_name_hr': 'Knjiga $i',
        },
    ];
    messenger.setMockMethodCallHandler(secureScreen, (_) async => null);
    messenger.setMockMethodCallHandler(database, (call) async {
      return switch (call.method) {
        'getDatabasesPath' => 'test_database',
        'databaseExists' => true,
        'openDatabase' => 1,
        'query' => switch (call.arguments['sql'] as String) {
            'PRAGMA user_version' => [
                {'user_version': 1}
              ],
            final sql when sql.contains('SELECT DISTINCT book_number') => books,
            _ => [],
          },
        'execute' || 'closeDatabase' => null,
        _ => throw UnsupportedError(call.method),
      };
    });
  });
  tearDown(() {
    messenger.setMockMethodCallHandler(database, null);
    messenger.setMockMethodCallHandler(secureScreen, null);
  });

  Future<void> open(
    WidgetTester tester, {
    Size size = const Size(390, 844),
    String language = 'hr',
    bool withTour = true,
    bool reduceMotion = false,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    verses = _Verses(language);
    favorites = _Favorites();
    final plan = _Plan();
    await plan.init();
    final prayers = PrayersProvider();
    final journal = JournalProvider();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingsProvider()),
          ChangeNotifierProvider<VerseProvider>(create: (_) => verses),
          ChangeNotifierProvider<FavoritesProvider>(create: (_) => favorites),
          ChangeNotifierProvider<ReadingPlanProvider>(create: (_) => plan),
          ChangeNotifierProvider(create: (_) => prayers),
          ChangeNotifierProvider(create: (_) => journal),
          ChangeNotifierProvider(
            create: (_) => MilestonesProvider(
              prayers: prayers,
              favorites: favorites,
              plan: plan,
              journal: journal,
            ),
          ),
        ],
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context)
                .copyWith(disableAnimations: reduceMotion),
            child: child!,
          ),
          home: MainShell(withTour: withTour),
        ),
      ),
    );
    await _settle(tester);
  }

  /// The middle of the place that [step] lights up.
  Offset placeOf(TourStep step) {
    final rect = TourTarget.rectOf(step.spots.first)!;
    final tab = step.opensTab;
    if (tab == null) return rect.center;
    return Offset(
        rect.left + rect.width * (tab + .5) / AppTab.count, rect.center.dy);
  }

  /// Does what the card asks and waits for the next one.
  Future<void> follow(WidgetTester tester, TourStep step) async {
    if (step.action == TourAction.read) {
      await tester.tap(find.descendant(
          of: find.byType(AppTour), matching: find.byType(FilledButton)));
    } else {
      await tester.tapAt(placeOf(step));
    }
    await _settle(tester);
  }

  Future<void> walk(WidgetTester tester, {required bool hr}) async {
    for (final step in tourSteps) {
      final title = step.title.by(hr);
      expect(find.text(title), findsOneWidget, reason: 'card "$title"');
      for (final spot in step.spots) {
        expect(TourTarget.rectOf(spot), isNotNull,
            reason: '"$title" has nothing to light up');
      }
      // A step that needs a tap offers no way around it but skipping.
      final needsTap = step.action == TourAction.openTab ||
          step.action == TourAction.openPage;
      expect(
          find.descendant(
              of: find.byType(AppTour), matching: find.byType(FilledButton)),
          needsTap ? findsNothing : findsOneWidget,
          reason: title);
      expect(tester.takeException(), isNull, reason: title);
      await follow(tester, step);
    }
  }

  Future<void> expectFinished(WidgetTester tester) async {
    expect(find.byType(AppTour), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(AppTour.pendingPreference), isNull);
    expect(tester.takeException(), isNull);
  }

  testWidgets('leads through the whole app in Croatian', (tester) async {
    await open(tester);
    await walk(tester, hr: true);
    await expectFinished(tester);
    // The taps reached the real buttons.
    expect(verses.asked, 1);
    expect(favorites.saved, {1});
  });

  testWidgets('leads through the whole app in English on a small screen',
      (tester) async {
    await open(tester, size: const Size(320, 568), language: 'en');
    await walk(tester, hr: false);
    await expectFinished(tester);
  });

  testWidgets('works without animations', (tester) async {
    await open(tester, reduceMotion: true);
    await walk(tester, hr: true);
    await expectFinished(tester);
  });

  testWidgets('only the lit place takes taps', (tester) async {
    await open(tester);
    final heart = tourSteps.indexWhere((s) => s.spots.contains(TourSpot.heart));
    for (final step in tourSteps.take(heart)) {
      await follow(tester, step);
    }
    // The calendar row is dark during this step.
    await tester.tapAt(TourTarget.rectOf(TourSpot.calendarRow)!.center);
    await _settle(tester);
    expect(find.byType(CalendarScreen), findsNothing);
    expect(find.text(tourSteps[heart].title.hr), findsOneWidget);
  });

  testWidgets('never takes a saved verse out of the favourites',
      (tester) async {
    await open(tester);
    favorites.saved.add(1);
    final heart = tourSteps.indexWhere((s) => s.spots.contains(TourSpot.heart));
    for (final step in tourSteps.take(heart)) {
      await follow(tester, step);
    }
    await tester.tapAt(placeOf(tourSteps[heart]));
    await _settle(tester);
    expect(favorites.saved, {1});
  });

  testWidgets('can be skipped with the button or the back button',
      (tester) async {
    await open(tester);
    await tester.tap(find.text('Preskoči'));
    await _settle(tester);
    await expectFinished(tester);

    await tester.pumpWidget(const SizedBox());
    await open(tester);
    await tester.binding.handlePopRoute();
    await _settle(tester);
    await expectFinished(tester);
    expect(find.byType(MainShell), findsOneWidget);
  });

  testWidgets('back on an opened page goes on with the next part',
      (tester) async {
    await open(tester);
    final calendar =
        tourSteps.indexWhere((s) => s.spots.contains(TourSpot.calendarMonth));
    for (final step in tourSteps.take(calendar)) {
      await follow(tester, step);
    }
    expect(find.byType(CalendarScreen), findsOneWidget);
    await tester.binding.handlePopRoute();
    await _settle(tester);
    expect(find.byType(CalendarScreen), findsNothing);
    expect(find.text(tourSteps[calendar + 1].title.hr), findsOneWidget);
  });

  testWidgets('opens a drawn story and closes it again', (tester) async {
    await open(tester);
    final stories =
        tourSteps.indexWhere((s) => s.spots.contains(TourSpot.bibleStories));
    for (final step in tourSteps.take(stories)) {
      await follow(tester, step);
    }
    // Dragging down or up must not carry the lit stories away.
    final place = TourTarget.rectOf(TourSpot.bibleStories);
    await tester.dragFrom(placeOf(tourSteps[stories]), const Offset(0, -200));
    await _settle(tester);
    expect(TourTarget.rectOf(TourSpot.bibleStories), place);
    expect(find.byType(StoryScreen), findsNothing);

    await follow(tester, tourSteps[stories]);
    expect(find.byType(StoryScreen), findsOneWidget);
    await follow(tester, tourSteps[stories + 1]);
    expect(find.byType(StoryScreen), findsNothing);
    expect(find.text(tourSteps[stories + 2].title.hr), findsOneWidget);
  });

  testWidgets('finds the stories even if the list was scrolled before',
      (tester) async {
    await open(tester, withTour: false);
    await tester.tap(find.text('BIBLIJA').last);
    await _settle(tester);
    await tester.dragFrom(const Offset(195, 700), const Offset(0, -600));
    await _settle(tester);

    MainShell.startTour(tester.element(find.byType(BibleScreen)));
    await _settle(tester);
    await walk(tester, hr: true);
    await expectFinished(tester);
  });

  testWidgets('starts again from the settings', (tester) async {
    await open(tester, withTour: false);
    expect(find.byType(AppTour), findsNothing);
    await tester.tapAt(TourTarget.rectOf(TourSpot.settingsButton)!.center);
    await _settle(tester);
    await tester.ensureVisible(find.text('POKRENI VODIČ'));
    await tester.pump();
    await tester.tap(find.text('POKRENI VODIČ'));
    await _settle(tester);
    expect(find.text(tourSteps.first.title.hr), findsOneWidget);
  });

  testWidgets('the light glides without jumps, even after a slow frame',
      (tester) async {
    await open(tester);
    await tester.tap(find.text('Krenimo'));

    final tour = tester.state<AppTourState>(find.byType(AppTour));
    var last = tour.light;
    var moved = false;
    for (var i = 0; i < 90; i++) {
      // One frame in the middle takes a fifth of a second.
      await tester.pump(Duration(milliseconds: i == 6 ? 200 : 16));
      final light = tour.light;
      if (last != null && light != null) {
        final step = (light.left - last.left).abs();
        if (step > 0) moved = true;
        expect(step, lessThan(45), reason: 'frame $i');
      }
      last = light;
    }
    expect(moved, isTrue);
    // It comes to rest exactly on its place.
    expect(last!.center.dx,
        moreOrLessEquals(TourTarget.rectOf(TourSpot.verse)!.center.dx));
  });

  testWidgets('waits until the page has finished opening', (tester) async {
    await open(tester, withTour: false);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.pushReplacement(PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 440),
      pageBuilder: (_, __, ___) => const MainShell(withTour: true),
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: animation, child: child),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.text(tourSteps.first.title.hr), findsNothing);
    await _settle(tester);
    expect(find.text(tourSteps.first.title.hr), findsOneWidget);
  });

  testWidgets('swiping sideways turns to the next tab', (tester) async {
    // Without books there is no row of stories, which takes the swipe itself.
    books = [];
    await open(tester, withTour: false);
    int tab() => tester
        .widget<BottomNavigationBar>(find.byType(BottomNavigationBar))
        .currentIndex;
    Future<void> swipe(double dx) async {
      await tester.fling(find.byType(PageView), Offset(dx, 0), 1200);
      await _settle(tester);
    }

    expect(tab(), AppTab.verse);
    await swipe(-250);
    expect(tab(), AppTab.bible);
    expect(find.byType(BibleScreen), findsOneWidget);
    await swipe(250);
    await swipe(250);
    expect(tab(), AppTab.today);
    await swipe(250);
    expect(tab(), AppTab.today);

    // The bar and the pages stay together.
    await tester.tap(find.text('MOLITVE').last);
    await _settle(tester);
    expect(tab(), AppTab.prayers);
    expect(find.byType(PrayersScreen), findsOneWidget);
    await swipe(250);
    expect(tab(), AppTab.saved);
    expect(tester.takeException(), isNull);
  });
}
