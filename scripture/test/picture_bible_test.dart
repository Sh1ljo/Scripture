import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/picture_bible_screen.dart';
import 'package:scripture/screens/picture_contents_screen.dart';
import 'package:scripture/services/picture_bible.dart';
import 'package:scripture/services/picture_bookmark.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/pen_drawing.dart';
import 'package:scripture/widgets/picture_bible_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pump(
  WidgetTester tester,
  Widget home, {
  Size size = const Size(390, 844),
  bool reduceMotion = false,
  String language = 'hr',
  double letters = 1,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ChangeNotifierProvider<VerseProvider>(
      create: (_) => VerseProvider(language: language),
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(
            disableAnimations: reduceMotion,
            textScaler: TextScaler.linear(letters),
          ),
          child: child!,
        ),
        home: home,
      ),
    ),
  );
}

/// The drawings never stop moving, so pumpAndSettle would never return.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 15; i++) {
    await tester.pump(const Duration(milliseconds: 60));
  }
}

Future<void> _pumpCard(WidgetTester tester) async {
  await _pump(tester,
      const Scaffold(body: Center(child: PictureBibleCard(hr: true))));
  await _settle(tester);
}

Future<void> _open(WidgetTester tester) async {
  await tester.tap(find.byType(PictureBibleCard));
  await _settle(tester);
  expect(find.byType(PictureBibleScreen), findsOneWidget);
}

Future<void> _next(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Sljedeća slika'));
  await _settle(tester);
}

void main() {
  // The real letters: the test font is much wider.
  setUpAll(() async {
    const fonts = {
      'CrimsonPro': ['Regular', 'SemiBold', 'Italic'],
      'Inter': ['Regular', 'Medium', 'SemiBold', 'Bold'],
    };
    for (final MapEntry(key: family, value: files) in fonts.entries) {
      final loader = FontLoader(family);
      for (final file in files) {
        loader.addFont(rootBundle.load('assets/fonts/$family-$file.ttf'));
      }
      await loader.load();
    }
  });
  setUp(() => SharedPreferences.setMockInitialValues({}));

  for (final slide in pictureSlides) {
    testWidgets('the picture ${slide.id} draws itself', (tester) async {
      await _pump(
          tester,
          Center(
              child: SizedBox(width: 300, child: PenDrawing(slide.drawing))));
      // Through every stroke, then on while its figures move.
      for (var step = 0; step < 14; step++) {
        await tester.pump(slide.drawing.duration ~/ 10);
        expect(tester.takeException(), isNull);
      }
      expect(tester.hasRunningAnimations, isTrue);
    });
  }

  test('every page is complete in both languages', () {
    final ids = {for (final slide in pictureSlides) slide.id};
    expect(ids.length, pictureSlides.length);
    expect(pictureChapters.length, pictureSlides.length);
    for (final chapter in pictureBible) {
      expect(chapter.slides, isNotEmpty);
      for (final text in [
        chapter.title,
        chapter.when,
        for (final slide in chapter.slides) ...[
          slide.title,
          slide.text,
          slide.quote,
          slide.reference,
        ],
      ]) {
        expect(text.hr.trim(), isNotEmpty);
        expect(text.en.trim(), isNotEmpty);
      }
    }
  });

  for (final (name, size, language, letters) in [
    ('a small phone', const Size(360, 640), 'hr', 1.0),
    ('a small phone in English', const Size(360, 640), 'en', 1.0),
    ('a very small phone with large letters', const Size(320, 568), 'hr', 1.6),
    ('a phone on its side', const Size(800, 360), 'hr', 1.0),
    ('a tablet', const Size(800, 1280), 'hr', 1.0),
  ]) {
    testWidgets('every page is whole on $name', (tester) async {
      final hr = language == 'hr';
      await _pump(tester, const PictureBibleScreen(),
          size: size,
          reduceMotion: true,
          language: language,
          letters: letters);
      await tester.pumpAndSettle();
      final pages = tester.widget<PageView>(find.byType(PageView)).controller!;
      final button = tester.getRect(find.byType(FilledButton));
      for (final (i, slide) in pictureSlides.indexed) {
        pages.jumpToPage(i);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: slide.id);
        final title = tester.getRect(find.text(slide.title.by(hr)).last);
        final reference = tester.getRect(find.text(slide.reference.by(hr)));
        final picture = tester.getRect(find.byType(PenDrawing));
        expect(reference.bottom, lessThan(button.top), reason: slide.id);
        expect(picture.top, greaterThanOrEqualTo(56), reason: slide.id);
        expect(picture.height, greaterThan(70), reason: slide.id);
        if (size.width < size.height) {
          expect(picture.bottom, lessThanOrEqualTo(title.top),
              reason: slide.id);
        }
      }
      // Nothing to pull up or down.
      expect(find.byType(SingleChildScrollView), findsNothing);
    });
  }

  testWidgets('saves the page and goes on from it', (tester) async {
    await _pumpCard(tester);
    expect(find.text('ZAPOČNI'), findsOneWidget);
    await _open(tester);
    await _next(tester);
    await tester.fling(find.byType(PageView), const Offset(-250, 0), 1200);
    await _settle(tester);
    expect(find.text(pictureSlides[2].text.hr), findsOneWidget);

    await tester.tap(find.text('Spremi i izađi'));
    await _settle(tester);
    expect(find.byType(PictureBibleScreen), findsNothing);
    expect(find.textContaining('NASTAVI'), findsOneWidget);
    expect(find.text(pictureSlides[2].title.hr), findsOneWidget);

    await _open(tester);
    expect(find.text(pictureSlides[2].text.hr), findsOneWidget);
  });

  testWidgets('leaving with the back button keeps the place', (tester) async {
    await PictureBookmark.save(20);
    await _pumpCard(tester);
    await _open(tester);
    await _next(tester);
    await tester.binding.handlePopRoute();
    await _settle(tester);
    expect((await PictureBookmark.load()).page, 21);

    // Looking at an earlier page does not lose it.
    await _open(tester);
    await tester.tap(find.byTooltip('Prethodna slika'));
    await _settle(tester);
    await tester.tap(find.byTooltip('Zatvori'));
    await _settle(tester);
    expect((await PictureBookmark.load()).page, 21);
  });

  testWidgets('the contents lead to any page and keep the bookmark',
      (tester) async {
    await PictureBookmark.save(3);
    await _pumpCard(tester);
    await _open(tester);
    await tester.tap(find.byTooltip('Sadržaj'));
    await _settle(tester);
    expect(find.byType(PictureContentsScreen), findsOneWidget);
    expect(find.byIcon(Icons.bookmark), findsOneWidget);

    final last = pictureBible.last;
    await tester.ensureVisible(find.text(last.title.hr));
    await _settle(tester);
    await tester.tap(find.text(last.title.hr));
    await _settle(tester);
    await tester.ensureVisible(find.text(last.slides.first.title.hr));
    await _settle(tester);
    await tester.tap(find.text(last.slides.first.title.hr));
    await _settle(tester);
    expect(find.text(last.slides.first.text.hr), findsOneWidget);
    expect((await PictureBookmark.load()).page, 3);

    await tester.tap(find.text('Spremi i izađi'));
    await _settle(tester);
    expect((await PictureBookmark.load()).page,
        pictureSlides.indexOf(last.slides.first));
  });

  testWidgets('begins again after the last page', (tester) async {
    await PictureBookmark.save(pictureSlides.length - 1);
    await _pumpCard(tester);
    await _open(tester);
    expect(
        tester
            .widget<IconButton>(find.ancestor(
                of: find.byIcon(Icons.arrow_forward),
                matching: find.byType(IconButton)))
            .onPressed,
        isNull);
    await tester.tap(find.text('Završi'));
    await _settle(tester);
    final bookmark = await PictureBookmark.load();
    expect(bookmark.page, 0);
    expect(bookmark.finished, isTrue);
    expect(find.text('ZAPOČNI'), findsOneWidget);
  });
}
