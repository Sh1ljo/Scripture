import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/database/models/verse.dart';
import 'package:scripture/providers/favorites_provider.dart';
import 'package:scripture/providers/journal_provider.dart';
import 'package:scripture/providers/prayers_provider.dart';
import 'package:scripture/providers/reading_plan_provider.dart';
import 'package:scripture/providers/settings_provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/main_shell.dart';
import 'package:scripture/screens/onboarding_screen.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/app_tour.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

class _DailyVerseProvider extends VerseProvider {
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
}

/// The ambient background drift repeats forever by design, so
/// [WidgetTester.pumpAndSettle] never returns (it timed out on every test
/// here). Pump a fixed window instead — long enough to cover every finite
/// transition (step glide 1800 ms, entrance reveals 720 ms, routes 440 ms).
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _openOnboarding(
  WidgetTester tester,
  SettingsProvider settings, {
  Size size = const Size(390, 844),
  bool reduceMotion = false,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<SettingsProvider>.value(value: settings),
        ChangeNotifierProvider<VerseProvider>(
            create: (_) => _DailyVerseProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ReadingPlanProvider()),
        ChangeNotifierProvider(create: (_) => PrayersProvider()),
        ChangeNotifierProvider(create: (_) => JournalProvider()),
      ],
      child: MaterialApp(
        theme: ThemeData(extensions: const [AppColors.light]),
        builder: (context, child) => MediaQuery(
          data:
              MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
          child: child!,
        ),
        home: const OnboardingScreen(),
      ),
    ),
  );
  await settle(tester);
}

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await settle(tester);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const databaseChannel = MethodChannel('com.tekartik.sqflite');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUpAll(() => databaseFactory = databaseFactorySqflitePlugin);
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    messenger.setMockMethodCallHandler(databaseChannel, (call) async {
      return switch (call.method) {
        'getDatabasesPath' => 'test_database',
        'databaseExists' => true,
        'openDatabase' => 1,
        'query' => call.arguments['sql'] == 'PRAGMA user_version'
            ? [
                {'user_version': 1}
              ]
            : [],
        'execute' || 'closeDatabase' => null,
        _ => throw UnsupportedError(call.method),
      };
    });
  });
  tearDown(() => messenger.setMockMethodCallHandler(databaseChannel, null));

  testWidgets('saves the name and language only after the final step',
      (tester) async {
    final settings = SettingsProvider();
    addTearDown(settings.dispose);
    await _openOnboarding(tester, settings);

    // First launch now defaults to Croatian; switch away and back to
    // exercise the picker the way a reader choosing a language would.
    await tester.tap(find.byTooltip('Jezik'));
    await settle(tester);
    await _tapText(tester, 'English');
    expect(find.text('What should we call you?'), findsOneWidget);
    await tester.tap(find.byTooltip('Language'));
    await settle(tester);
    await _tapText(tester, 'Hrvatski');
    await tester.enterText(find.byType(TextField), '  Željka  ');
    await tester.pump();
    await _tapText(tester, 'Nastavi');
    expect(find.textContaining('Bok, Željka.'), findsOneWidget);
    await _tapText(tester, 'Natrag');
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text,
        '  Željka  ');

    await _tapText(tester, 'Nastavi');
    await _tapText(tester, 'Nastavi');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(OnboardingScreen.completedPreference), isNull);
    expect(settings.displayName, isEmpty);

    await _tapText(tester, 'Otvori Scripture');
    expect(find.byType(MainShell), findsOneWidget);
    expect(prefs.getBool(AppTour.pendingPreference), isTrue);
    expect(find.text('Bok, Željka.'), findsOneWidget);
    expect(prefs.getBool(OnboardingScreen.completedPreference), isTrue);
    expect(prefs.getString('current_language'), 'hr');

    final reloaded = SettingsProvider();
    addTearDown(reloaded.dispose);
    await reloaded.init();
    expect(reloaded.displayName, 'Željka');
  });

  testWidgets('supports the keyboard and skipping on a small screen',
      (tester) async {
    final settings = SettingsProvider();
    addTearDown(settings.dispose);
    await _openOnboarding(tester, settings,
        size: const Size(320, 568), reduceMotion: true);

    final name = find.byType(TextField);
    await tester.ensureVisible(name);
    await tester.enterText(name, '  ');
    tester.view.viewInsets = const FakeViewPadding(bottom: 280);
    await settle(tester);
    expect(tester.testTextInput.isVisible, isTrue);
    expect(tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
        isNull);

    tester.view.resetViewInsets();
    await settle(tester);
    await _tapText(tester, 'Preskoči');
    expect(find.text('Riječ za danas.'), findsOneWidget);
    expect(find.textContaining('Bok,'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'existing readers can add, change, and remove their name in settings',
      (tester) async {
    final settings = SettingsProvider();
    addTearDown(settings.dispose);
    await _openOnboarding(tester, settings);

    await _tapText(tester, 'Preskoči');
    await _tapText(tester, 'Nastavi');
    await _tapText(tester, 'Otvori Scripture');
    // The tour of the app begins; it is tested in app_tour_test.dart.
    expect(find.text('Prošećimo aplikacijom'), findsOneWidget);
    await _tapText(tester, 'Preskoči');
    expect(find.text('STIH DANA'), findsOneWidget);

    final verseScreen = find.byType(MainShell);
    final settingsButton =
        find.descendant(of: verseScreen, matching: find.byIcon(Icons.settings));
    await tester.tap(settingsButton.first);
    await settle(tester);
    await _tapText(tester, 'Dodaj ime');
    final name = find.descendant(
        of: find.byType(AlertDialog), matching: find.byType(TextField));
    await tester.enterText(name, 'Ana');
    await _tapText(tester, 'Spremi');
    expect(find.text('Bok, Ana.'), findsOneWidget);

    await _tapText(tester, 'Ana');
    await tester.enterText(name, 'Mia');
    await _tapText(tester, 'Spremi');
    expect(find.text('Bok, Mia.'), findsOneWidget);

    await _tapText(tester, 'Mia');
    await tester.enterText(name, '');
    await _tapText(tester, 'Spremi');
    expect(find.text('Bok, Mia.'), findsNothing);
    expect(find.text('Dodaj ime'), findsOneWidget);
    expect((await SharedPreferences.getInstance()).getString('display_name'),
        isNull);
  });

  // The name field must survive the keyboard opening: on device the IME
  // animates in over several frames, each rebuilding with new view insets.
  // Losing focus (or restarting the entrance reveal) here reads as the
  // screen jumping back to "What should we call you?" with no keyboard.
  testWidgets('opening the keyboard keeps the name field focused',
      (tester) async {
    final settings = SettingsProvider();
    addTearDown(settings.dispose);
    await _openOnboarding(tester, settings);

    final nameField = find.byType(TextField);
    await tester.tap(nameField);
    await tester.pump();
    expect(tester.testTextInput.isVisible, isTrue);

    for (final bottom in [80.0, 160.0, 240.0, 300.0]) {
      tester.view.viewInsets = FakeViewPadding(bottom: bottom);
      await tester.pump();
    }
    await settle(tester);

    final editable =
        tester.widget<EditableText>(find.byType(EditableText).first);
    expect(editable.focusNode.hasFocus, isTrue,
        reason: 'name field lost focus while the keyboard opened');
    expect(tester.testTextInput.isVisible, isTrue);
    expect(find.text('Kako da te oslovljavamo?'), findsOneWidget);

    // Typing right after the keyboard settles must land in the field.
    await tester.enterText(nameField, 'Ana');
    await tester.pump();
    expect(tester.widget<TextField>(nameField).controller!.text, 'Ana');

    // A further rebuild (keyboard still resizing) must not restart the
    // field's entrance reveal.
    final revealOpacity = tester
        .widget<Opacity>(
            find.ancestor(of: nameField, matching: find.byType(Opacity)).first)
        .opacity;
    expect(revealOpacity, 1.0);
    tester.view.viewInsets = const FakeViewPadding(bottom: 320);
    await tester.pump(const Duration(milliseconds: 100));
    final afterRebuild = tester
        .widget<Opacity>(
            find.ancestor(of: nameField, matching: find.byType(Opacity)).first)
        .opacity;
    expect(afterRebuild, greaterThan(0.8),
        reason: 'entrance reveal restarted on rebuild');
    expect(tester.takeException(), isNull);
  });

  // Same flow, but the tap lands while the entrance animations are still
  // running — as when the reader taps the field right after the splash.
  testWidgets('tapping the name field during the entrance keeps focus',
      (tester) async {
    final settings = SettingsProvider();
    addTearDown(settings.dispose);
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsProvider>.value(value: settings),
          ChangeNotifierProvider<VerseProvider>(
              create: (_) => _DailyVerseProvider()),
          ChangeNotifierProvider(create: (_) => FavoritesProvider()),
          ChangeNotifierProvider(create: (_) => ReadingPlanProvider()),
          ChangeNotifierProvider(create: (_) => PrayersProvider()),
          ChangeNotifierProvider(create: (_) => JournalProvider()),
        ],
        child: MaterialApp(
          theme: ThemeData(extensions: const [AppColors.light]),
          home: const OnboardingScreen(),
        ),
      ),
    );
    // Tap mid-entrance, before the reveal/switch animations settle.
    await tester.pump(const Duration(milliseconds: 150));

    final nameField = find.byType(TextField);
    await tester.tap(nameField);
    await tester.pump();
    for (final bottom in [100.0, 200.0, 280.0]) {
      tester.view.viewInsets = FakeViewPadding(bottom: bottom);
      await tester.pump();
    }
    await settle(tester);

    final editable =
        tester.widget<EditableText>(find.byType(EditableText).first);
    expect(editable.focusNode.hasFocus, isTrue);
    await tester.enterText(nameField, 'Ana');
    await tester.pump();
    expect(tester.widget<TextField>(nameField).controller!.text, 'Ana');
    expect(tester.takeException(), isNull);
  });

  // System back with the keyboard open must only dismiss the keyboard:
  // the reader stays on the name step, field still focused afterwards.
  testWidgets('system back with keyboard open stays on the name step',
      (tester) async {
    final settings = SettingsProvider();
    addTearDown(settings.dispose);
    await _openOnboarding(tester, settings);

    final nameField = find.byType(TextField);
    await tester.tap(nameField);
    await tester.pump();
    tester.view.viewInsets = const FakeViewPadding(bottom: 280);
    await settle(tester);

    await tester.binding.handlePopRoute();
    await settle(tester);

    expect(find.text('Kako da te oslovljavamo?'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('first launch defaults to Croatian', (tester) async {
    final settings = SettingsProvider();
    addTearDown(settings.dispose);
    await _openOnboarding(tester, settings);

    expect(find.byTooltip('Jezik'), findsOneWidget);
    expect(find.text('Kako da te oslovljavamo?'), findsOneWidget);
    expect(find.text('HR'), findsOneWidget);
  });

  test('init defaults the language to Croatian without a saved value',
      () async {
    final verses = VerseProvider();
    addTearDown(verses.dispose);
    await verses.init();
    expect(verses.currentLanguage, 'hr');
  });
}
