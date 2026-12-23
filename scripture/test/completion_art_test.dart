import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/completion_art.dart';

void main() {
  const duration = Duration(seconds: 1);

  for (final motif in CompletionMotif.values) {
    // Full size on its own page, and tiny beside the novena's days.
    for (final width in [244.0, 64.0]) {
      testWidgets('${motif.name} draws itself at $width', (tester) async {
        await tester.pumpWidget(MaterialApp(
          theme: AppTheme.lightTheme,
          home: Center(
            child: CompletionArt(
              motif: motif,
              duration: duration,
              completed: const {1, 2, 3},
              freshDay: 3,
              width: width,
            ),
          ),
        ));
        // Through every stage, including the shapes that turn and fold.
        for (var i = 0; i < 42; i++) {
          await tester.pump(duration ~/ 40);
          expect(tester.takeException(), isNull);
        }
        expect(tester.hasRunningAnimations, isFalse);
      });
    }
  }
}
