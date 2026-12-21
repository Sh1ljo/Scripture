import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/app.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/providers/favorites_provider.dart';
import 'package:scripture/providers/prayers_provider.dart';
import 'package:scripture/providers/reading_plan_provider.dart';
import 'package:scripture/providers/settings_provider.dart';

void main() {
  testWidgets('ScriptureApp smoke test', (WidgetTester tester) async {
    // Pump with un-initialized providers (no DB) to confirm the widget tree
    // builds without throwing.
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<VerseProvider>.value(value: VerseProvider()),
          ChangeNotifierProvider<FavoritesProvider>.value(
              value: FavoritesProvider()),
          ChangeNotifierProvider<ReadingPlanProvider>.value(
              value: ReadingPlanProvider()),
          ChangeNotifierProvider<PrayersProvider>.value(
              value: PrayersProvider()),
          ChangeNotifierProvider<SettingsProvider>.value(
              value: SettingsProvider()),
        ],
        child: const ScriptureApp(),
      ),
    );

    // Verify app starts
    expect(find.byType(ScriptureApp), findsOneWidget);
  });
}
