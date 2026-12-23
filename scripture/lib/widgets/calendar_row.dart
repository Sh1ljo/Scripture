import 'package:flutter/material.dart';

import '../screens/calendar_screen.dart';
import '../services/calendar_text.dart';
import '../services/church_calendar.dart';
import '../services/name_days.dart';
import '../theme/app_theme.dart';

/// One line with today's date and its feast, or its name days. Opens the
/// calendar.
class CalendarRow extends StatefulWidget {
  final bool hr;
  const CalendarRow({super.key, required this.hr});

  @override
  State<CalendarRow> createState() => _CalendarRowState();
}

class _CalendarRowState extends State<CalendarRow>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // The app may come back on another day.
    if (state == AppLifecycleState.resumed) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = widget.hr;
    final today = DateTime.now();
    final feasts = ChurchCalendar.feastsOn(today);
    final what = feasts.isEmpty
        ? nameDaysOn(today).join(', ')
        : feasts.first.name.by(hr);

    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => CalendarScreen(hr: hr)),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: context.colors.line, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                '${dayAndMonth(today, hr: hr)} · $what',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: context.colors.ink,
                  letterSpacing: 1.0,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, size: 18, color: context.colors.muted),
          ],
        ),
      ),
    );
  }
}
