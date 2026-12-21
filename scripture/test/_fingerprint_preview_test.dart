// Design-preview generator, not a regression test: it has no committed
// goldens, so it is skipped by default (see dart_test.yaml). To render the
// previews into test/goldens_preview/:
//   flutter test --tags preview --run-skipped --update-goldens
//
// Everything lives in ONE test on purpose: in this Flutter version the
// mocked asset channel only answers in the first test of a file, while
// repeated loads inside a single test work fine.
@Tags(['preview'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/fingerprint_loader.dart';

// Plain themes with just the AppColors extension: the loader paints no
// text, and AppTheme's GoogleFonts text theme would try to download fonts
// over HTTP, which widget tests block.
ThemeData _theme(bool dark) => ThemeData(
      brightness: dark ? Brightness.dark : Brightness.light,
      scaffoldBackgroundColor: dark ? AppColors.dark.bg : AppColors.light.bg,
      extensions: [dark ? AppColors.dark : AppColors.light],
    );

Future<void> _open(WidgetTester tester, {required bool dark}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: _theme(dark),
      home: Scaffold(
        body: Center(
          // A fresh key per theme so the second pump inflates a new State
          // (and restarts the draw controller) instead of reusing the old.
          child: FingerprintLoader(key: ValueKey(dark), height: 300),
        ),
      ),
    ),
  );
  // The mocked asset channel reads synchronously, so the JSON load
  // completes in microtasks; one frame is enough to apply its setState.
  await tester.pump(const Duration(milliseconds: 50));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('drawing stages, light and dark', (tester) async {
    await _open(tester, dark: false);
    await tester.pump(const Duration(milliseconds: 700));
    await expectLater(find.byType(FingerprintLoader),
        matchesGoldenFile('goldens_preview/fp_light_early.png'));
    await tester.pump(const Duration(milliseconds: 800));
    await expectLater(find.byType(FingerprintLoader),
        matchesGoldenFile('goldens_preview/fp_light_mid.png'));
    await tester.pump(const Duration(milliseconds: 1200));
    await expectLater(find.byType(FingerprintLoader),
        matchesGoldenFile('goldens_preview/fp_light_full.png'));

    await _open(tester, dark: true);
    await tester.pump(const Duration(milliseconds: 800));
    await expectLater(find.byType(FingerprintLoader),
        matchesGoldenFile('goldens_preview/fp_dark_mid.png'));
    await tester.pump(const Duration(milliseconds: 1500));
    await expectLater(find.byType(FingerprintLoader),
        matchesGoldenFile('goldens_preview/fp_dark_full.png'));

    expect(tester.takeException(), isNull);
  });
}
