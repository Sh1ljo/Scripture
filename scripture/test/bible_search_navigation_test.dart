import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/providers/favorites_provider.dart';
import 'package:scripture/providers/settings_provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/bible_screen.dart';
import 'package:scripture/screens/reader_screen.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';

const _genesis = {
  'book_number': 1,
  'book_name_en': 'Genesis',
  'book_name_hr': 'Postanak',
};
const _targetText = 'Ponovno zače, rodi sina i nadjenu mu ime Juda.';

Map<String, Object> _verse(int number) => {
      ..._genesis,
      'id': number,
      'chapter': 29,
      'verse': number,
      'text_en': 'Verse $number',
      'text_hr': number == 35
          ? _targetText
          : List.filled(number % 4 + 1, 'Tekst retka $number.').join(' '),
    };

class _CroatianVerseProvider extends VerseProvider {
  @override
  String get currentLanguage => 'hr';
}

Future<void> _pumpApp(
  WidgetTester tester,
  Widget home, {
  bool reduceMotion = false,
}) async {
  tester.view.physicalSize = const Size(360, 740);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<VerseProvider>(
          create: (_) => _CroatianVerseProvider(),
        ),
        ChangeNotifierProvider<FavoritesProvider>(
          create: (_) => FavoritesProvider(),
        ),
        ChangeNotifierProvider<SettingsProvider>(
          create: (_) => SettingsProvider(),
        ),
      ],
      child: MaterialApp(
        theme: ThemeData(extensions: const [AppColors.light]),
        builder: (context, child) => MediaQuery(
          data:
              MediaQuery.of(context).copyWith(disableAnimations: reduceMotion),
          child: child!,
        ),
        home: home,
      ),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const databaseChannel = MethodChannel('com.tekartik.sqflite');

  setUpAll(() => databaseFactory = databaseFactorySqflitePlugin);

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(databaseChannel, (call) async {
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
          if (sql.contains('SELECT DISTINCT book_number')) return [_genesis];
          if (sql.contains('SELECT DISTINCT chapter')) {
            return [
              {'chapter': 29}
            ];
          }
          if (sql.contains(' LIKE ')) return [_verse(35)];
          if (sql.contains('chapter = ?')) {
            return [
              for (var number = 1; number <= 35; number++) _verse(number)
            ];
          }
      }
      throw StateError('Unexpected database call: ${call.method}');
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(databaseChannel, null);
  });

  testWidgets('tapping a search result scrolls to the last verse in a chapter',
      (tester) async {
    await _pumpApp(tester, const BibleScreen());
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'juda');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Postanak 29:35'));
    await tester.pump();
    await tester.pump();
    await tester.pump();

    final reader = find.byType(ReaderScreen);
    final scrollable = find.descendant(
      of: reader,
      matching: find.byType(Scrollable),
    );
    final position = tester.state<ScrollableState>(scrollable).position;
    final start = position.pixels;
    expect(start, greaterThan(0));

    await tester.pump(const Duration(milliseconds: 160));
    expect(position.pixels, greaterThan(start));
    expect(position.pixels, lessThan(position.maxScrollExtent));

    await tester.pumpAndSettle();
    final target = tester.getRect(find.descendant(
      of: reader,
      matching: find.text(_targetText),
    ));
    final viewport = tester.getRect(scrollable);
    expect(target.top, greaterThanOrEqualTo(viewport.top));
    expect(target.bottom, lessThanOrEqualTo(viewport.bottom));
    expect(position.pixels, position.maxScrollExtent);
  });

  testWidgets('reduced motion reveals the target without animated scrolling',
      (tester) async {
    await _pumpApp(
      tester,
      const ReaderScreen(
        bookNameEn: 'Genesis',
        bookNameHr: 'Postanak',
        chapter: 29,
        highlightVerse: 35,
      ),
      reduceMotion: true,
    );
    await tester.pumpAndSettle();
    final scrollable = find.byType(Scrollable);
    final viewport = tester.getRect(scrollable);
    final target = tester.getRect(find.text(_targetText));
    expect(target.top, greaterThanOrEqualTo(viewport.top));
    expect(target.bottom, lessThanOrEqualTo(viewport.bottom));
    expect(
        tester
            .state<ScrollableState>(scrollable)
            .position
            .isScrollingNotifier
            .value,
        isFalse);
  });
}
