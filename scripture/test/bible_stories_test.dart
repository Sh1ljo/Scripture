import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/story_screen.dart';
import 'package:scripture/services/bible_stories.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/pen_drawing.dart';
import 'package:scripture/widgets/story_card.dart';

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

void main() {
  for (final story in bibleStories) {
    for (final (i, scene) in story.scenes.indexed) {
      testWidgets('${story.title.en}, picture ${i + 1}, draws itself',
          (tester) async {
        await _pump(tester,
            Center(child: SizedBox(width: 300, child: PenDrawing(scene.drawing))));
        // Through every stroke, then on while its figures move.
        for (var step = 0; step < 14; step++) {
          await tester.pump(scene.drawing.duration ~/ 10);
          expect(tester.takeException(), isNull);
        }
        expect(tester.hasRunningAnimations, isTrue);
      });
    }
  }

  testWidgets('a story leads from the first picture to the last and closes',
      (tester) async {
    final story = bibleStories.first;
    for (final size in const [Size(390, 844), Size(320, 568)]) {
      await _pump(tester, const Scaffold(body: Text('home')), size: size);
      tester.state<NavigatorState>(find.byType(Navigator)).push(
          MaterialPageRoute<void>(builder: (_) => StoryScreen(story: story)));
      for (final (i, scene) in story.scenes.indexed) {
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
        expect(find.text(scene.text.hr), findsOneWidget);
        expect(find.text(scene.reference(true)), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester
            .tap(find.text(i == story.scenes.length - 1 ? 'Završi' : 'Dalje'));
      }
      await tester.pumpAndSettle();
      expect(find.byType(StoryScreen), findsNothing);
      expect(find.text('home'), findsOneWidget);
    }
  });

  testWidgets('without animations every picture stands still', (tester) async {
    await _pump(tester, StoryScreen(story: bibleStories.last),
        reduceMotion: true);
    await tester.pumpAndSettle();
    expect(tester.hasRunningAnimations, isFalse);
    await tester.tap(find.text('Dalje'));
    await tester.pumpAndSettle();
    expect(find.text(bibleStories.last.scenes[1].text.hr), findsOneWidget);
  });

  testWidgets('a story card shows its finished picture and opens the story',
      (tester) async {
    var opened = false;
    final story = bibleStories[1];
    await _pump(
      tester,
      Scaffold(
        body: Center(
          child: StoryCard(
            story: story,
            hr: true,
            seed: 1,
            onTap: () => opened = true,
          ),
        ),
      ),
    );
    expect(tester.hasRunningAnimations, isFalse);
    await tester.tap(find.text(story.title.hr));
    expect(opened, isTrue);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
