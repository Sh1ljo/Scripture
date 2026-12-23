import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/pen_drawing.dart';
import 'package:scripture/widgets/pen_drawings.dart';

void main() {
  for (final (name, data) in [
    ('journal desk', journalDesk),
    ('novena dove', novenaDove),
    ('hill prayer', hillPrayer),
  ]) {
    testWidgets('the $name draws itself once and then rests', (tester) async {
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.lightTheme,
        home: Center(child: SizedBox(width: 300, child: PenDrawing(data))),
      ));
      expect(tester.getSize(find.byType(PenDrawing)).aspectRatio,
          moreOrLessEquals(data.size.aspectRatio, epsilon: .01));
      // Through every stroke, half drawn and finished.
      for (var i = 0; i < 12; i++) {
        await tester.pump(data.duration ~/ 10);
        expect(tester.takeException(), isNull);
      }
      expect(tester.hasRunningAnimations, isFalse);
    });
  }

  testWidgets('a drawing waits while another page covers it', (tester) async {
    final navigator = GlobalKey<NavigatorState>();
    final shown = ValueNotifier(false);
    addTearDown(shown.dispose);
    await tester.pumpWidget(MaterialApp(
      navigatorKey: navigator,
      theme: AppTheme.lightTheme,
      home: ValueListenableBuilder(
        valueListenable: shown,
        builder: (_, show, __) => Center(
          child: SizedBox(
              width: 300, child: show ? const PenDrawing(novenaDove) : null),
        ),
      ),
    ));
    navigator.currentState!.push(PageRouteBuilder<void>(
        opaque: false, pageBuilder: (_, __, ___) => const SizedBox.expand()));
    await tester.pumpAndSettle();
    shown.value = true;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.hasRunningAnimations, isFalse);

    navigator.currentState!.pop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(tester.hasRunningAnimations, isTrue);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
