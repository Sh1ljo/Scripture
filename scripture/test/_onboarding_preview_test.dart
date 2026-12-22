// Design-preview generator, not a regression test: it has no committed
// goldens, so it is skipped by default (see dart_test.yaml). To render the
// previews into test/goldens_preview/:
//   flutter test --tags preview --run-skipped --update-goldens
@Tags(['preview'])
library;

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
import 'package:scripture/screens/onboarding_screen.dart';
import 'package:scripture/theme/app_theme.dart';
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
/// [WidgetTester.pumpAndSettle] never returns. Pump a fixed window instead —
/// long enough to cover every finite transition (step glide 1800 ms,
/// entrance reveals 720 ms).
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _open(WidgetTester tester,
    {required bool dark, Size size = const Size(390, 844)}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider<VerseProvider>(
            create: (_) => _DailyVerseProvider()),
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => ReadingPlanProvider()),
        ChangeNotifierProvider(create: (_) => PrayersProvider()),
        ChangeNotifierProvider(create: (_) => JournalProvider()),
      ],
      child: MaterialApp(
        theme: dark ? AppTheme.darkTheme : AppTheme.lightTheme,
        home: const OnboardingScreen(),
      ),
    ),
  );
  await settle(tester);
}

Future<void> _tap(WidgetTester tester, String text) async {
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

  testWidgets('light pages', (tester) async {
    await _open(tester, dark: false);
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/light_p1.png'));
    await _tap(tester, 'Preskoči');
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/light_p2.png'));
    await _tap(tester, 'Nastavi');
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/light_p3.png'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('dark pages', (tester) async {
    await _open(tester, dark: true);
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/dark_p1.png'));
    await _tap(tester, 'Preskoči');
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/dark_p2.png'));
    await _tap(tester, 'Nastavi');
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/dark_p3.png'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('small screen pages', (tester) async {
    await _open(tester, dark: false, size: const Size(320, 568));
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/small_p1.png'));
    await _tap(tester, 'Preskoči');
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/small_p2.png'));
    await _tap(tester, 'Nastavi');
    await expectLater(find.byType(OnboardingScreen),
        matchesGoldenFile('goldens_preview/small_p3.png'));
    expect(tester.takeException(), isNull);
  });
}
