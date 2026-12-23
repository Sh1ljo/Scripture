import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:scripture/screens/calendar_screen.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/calendar_row.dart';

void main() {
  testWidgets('shows today, another day and another month', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.lightTheme,
      home: CalendarScreen(hr: true, today: DateTime(2026, 12, 23)),
    ));
    expect(find.text('PROSINAC 2026'), findsOneWidget);
    expect(find.text('Srijeda, 23. prosinca'), findsOneWidget);
    expect(find.text('Imendan: Viktorija, Ivan'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('day-25')));
    await tester.pump();
    expect(find.text('Božić'), findsOneWidget);

    await tester.tap(find.byTooltip('Sljedeći mjesec'));
    await tester.pump();
    expect(find.text('SIJEČANJ 2027'), findsOneWidget);
    expect(find.text('Marija Bogorodica'), findsOneWidget);

    await tester.tap(find.text('DANAS'));
    await tester.pump();
    expect(find.text('Srijeda, 23. prosinca'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the row opens the calendar', (tester) async {
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.lightTheme,
      home: const Scaffold(body: CalendarRow(hr: false)),
    ));
    await tester.tap(find.byType(CalendarRow));
    await tester.pumpAndSettle();
    expect(find.text('CALENDAR'), findsOneWidget);
  });
}
