import 'package:flutter/material.dart';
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
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ChangeNotifierProvider<VerseProvider>(
      create: (_) => VerseProvider(language: 'hr'),
      child: MaterialApp(
        theme: AppTheme.lightTheme,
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

  testWidgets('every page fits on small and large screens', (tester) async {
    for (final size in const [Size(320, 568), Size(390, 844), Size(1024, 768)]) {
      for (var page = 0; page < pictureSlides.length; page += 9) {
        await PictureBookmark.save(page);
        // A new app each time, so nothing is left of the page before.
        await tester.pumpWidget(const SizedBox());
        await _pump(tester, const PictureBibleScreen(),
            size: size, reduceMotion: true);
        await tester.pumpAndSettle();
        expect(find.text(pictureSlides[page].text.hr), findsOneWidget);
        expect(find.text(pictureSlides[page].reference.hr), findsOneWidget);
        expect(find.text('Spremi i izađi'), findsOneWidget);
        expect(tester.hasRunningAnimations, isFalse);
        expect(tester.takeException(), isNull);
      }
    }
  });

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
