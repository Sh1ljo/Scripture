import 'package:flutter/material.dart';

import '../services/calendar_text.dart';
import '../services/church_calendar.dart';
import '../services/name_days.dart';
import '../theme/app_theme.dart';
import '../widgets/tour_target.dart';

/// A month of the Church year, with the feasts and name days of the chosen day.
class CalendarScreen extends StatefulWidget {
  final bool hr;

  /// Tests set the date; the app leaves it to the clock.
  final DateTime? today;

  const CalendarScreen({super.key, required this.hr, this.today});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late final DateTime _today = () {
    final now = widget.today ?? DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }();
  late DateTime _selected = _today;

  /// Steps [delta] months, landing on today in its own month and on the first
  /// day of any other.
  void _step(int delta) {
    final month = DateTime(_selected.year, _selected.month + delta);
    final isThisMonth =
        month.year == _today.year && month.month == _today.month;
    setState(() => _selected = isThisMonth ? _today : month);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = widget.hr;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          hr ? 'KALENDAR' : 'CALENDAR',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            letterSpacing: 4.0,
            fontWeight: FontWeight.w400,
          ),
        ),
        actions: [
          if (_selected != _today)
            TextButton(
              onPressed: () => setState(() => _selected = _today),
              child: Text(hr ? 'DANAS' : 'TODAY'),
            ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            TourTarget(
              spot: TourSpot.calendarMonth,
              child: Column(
                children: [
                  _monthHeader(theme, hr),
                  const SizedBox(height: 8),
                  _month(theme, hr),
                ],
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: _dayDetails(theme, hr),
            ),
          ],
        ),
      ),
    );
  }

  Widget _monthHeader(ThemeData theme, bool hr) => Row(
        children: [
          IconButton(
            tooltip: hr ? 'Prethodni mjesec' : 'Previous month',
            onPressed: () => _step(-1),
            icon: Icon(Icons.chevron_left, color: context.colors.ink),
          ),
          Expanded(
            child: Text(
              monthTitle(_selected, hr: hr).toUpperCase(),
              textAlign: TextAlign.center,
              style: theme.textTheme.labelLarge?.copyWith(
                letterSpacing: 3.0,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          IconButton(
            tooltip: hr ? 'Sljedeći mjesec' : 'Next month',
            onPressed: () => _step(1),
            icon: Icon(Icons.chevron_right, color: context.colors.ink),
          ),
        ],
      );

  Widget _month(ThemeData theme, bool hr) {
    final year = _selected.year;
    final month = _selected.month;
    final blanks = DateTime(year, month).weekday - DateTime.monday;
    final length = DateTime(year, month + 1, 0).day;
    final weeks = (blanks + length + 6) ~/ 7;

    Widget cell(int number) {
      if (number < 1 || number > length) return const SizedBox(height: 46);
      return _dayCell(theme, DateTime(year, month, number), hr);
    }

    return Column(
      children: [
        Row(
          children: [
            for (final letter in weekdayLetters(hr))
              Expanded(
                child: Text(
                  letter,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.labelSmall,
                ),
              ),
          ],
        ),
        const SizedBox(height: 4),
        for (var week = 0; week < weeks; week++)
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(child: cell(week * 7 + i - blanks + 1)),
            ],
          ),
      ],
    );
  }

  Widget _dayCell(ThemeData theme, DateTime day, bool hr) {
    final colors = context.colors;
    final feasts = ChurchCalendar.feastsOn(day);
    final selected = day == _selected;
    final solemn =
        feasts.isNotEmpty && feasts.first.rank == FeastRank.solemnity;

    return Semantics(
      button: true,
      selected: selected,
      label: [
        dayAndMonth(day, hr: hr),
        for (final feast in feasts) feast.name.by(hr),
      ].join(', '),
      excludeSemantics: true,
      child: InkWell(
        key: ValueKey('day-${day.day}'),
        onTap: () => setState(() => _selected = day),
        child: Container(
          height: 46,
          margin: const EdgeInsets.all(1),
          decoration: BoxDecoration(
            color: selected ? colors.ink : null,
            border: Border.all(
              color: day == _today ? colors.ink : Colors.transparent,
              width: 0.8,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '${day.day}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: selected ? colors.bg : colors.ink,
                  fontWeight: solemn ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
              const SizedBox(height: 3),
              Container(
                width: solemn ? 6 : 4,
                height: solemn ? 6 : 4,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: feasts.isEmpty
                      ? Colors.transparent
                      : selected
                          ? colors.bg
                          : solemn
                              ? colors.accent
                              : colors.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dayDetails(ThemeData theme, bool hr) {
    final muted = theme.textTheme.labelMedium?.copyWith(
      color: context.colors.muted,
      height: 1.5,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${weekdayName(_selected, hr: hr)}, '
          '${dayAndMonth(_selected, hr: hr)}',
          style: theme.textTheme.headlineMedium?.copyWith(fontSize: 22),
        ),
        const SizedBox(height: 4),
        Text(
          seasonName(ChurchCalendar.seasonOn(_selected), hr: hr),
          style: muted,
        ),
        const SizedBox(height: 8),
        Text(
          '${hr ? 'Imendan' : 'Name day'}: ${nameDaysOn(_selected).join(', ')}',
          style: theme.textTheme.labelLarge?.copyWith(height: 1.5),
        ),
        for (final feast in ChurchCalendar.feastsOn(_selected)) ...[
          const SizedBox(height: 24),
          Text(
            feast.name.by(hr),
            style: theme.textTheme.headlineMedium?.copyWith(
              fontSize: 20,
              color: feast.rank == FeastRank.solemnity
                  ? context.colors.accent
                  : context.colors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            feast.about.by(hr),
            style: theme.textTheme.bodyLarge?.copyWith(
              fontSize: 18,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }
}
