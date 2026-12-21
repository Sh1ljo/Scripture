import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database_helper.dart';
import '../database/models/reading_segment.dart';
import '../providers/reading_plan_provider.dart';
import '../providers/verse_provider.dart';
import '../theme/app_theme.dart';
import 'reading_screen.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final plan = context.watch<ReadingPlanProvider>();
    final lang =
        context.select<VerseProvider, String>((v) => v.currentLanguage);
    final hr = lang == 'hr';
    final completedDays = plan.completedDayNumbers;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: context.colors.line, width: 0.5),
            ),
          ),
          child: AppBar(
            backgroundColor: context.colors.bg,
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: context.colors.ink),
              onPressed: () => Navigator.pop(context),
            ),
            centerTitle: true,
            title: Text(
              hr ? 'POVIJEST' : 'HISTORY',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 20,
                letterSpacing: 4.0,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: completedDays.isEmpty
            ? _EmptyState(hr: hr)
            : FutureBuilder<Map<int, List<ReadingSegment>>>(
                future:
                    DatabaseHelper.instance.getSegmentsForDays(completedDays),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return Center(
                      child:
                          CircularProgressIndicator(color: context.colors.ink),
                    );
                  }
                  final history = snapshot.data!;
                  final days = history.keys.toList()
                    ..sort((a, b) => b.compareTo(a));
                  return ListView.builder(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                    itemCount: days.length,
                    itemBuilder: (context, index) {
                      final day = days[index];
                      return RepaintBoundary(
                        child: _DayEntry(
                          day: day,
                          segments: history[day]!,
                          language: lang,
                          hr: hr,
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final bool hr;
  const _EmptyState({required this.hr});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Column(
        children: [
          Text(
            '✦',
            style: theme.textTheme.displayLarge?.copyWith(
              fontSize: 48,
              color: context.colors.outline,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            hr
                ? 'Još nisi završio nijedno čitanje.'
                : 'No completed readings yet.',
            style: theme.textTheme.labelMedium?.copyWith(
              color: context.colors.muted,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _DayEntry extends StatelessWidget {
  final int day;
  final List<ReadingSegment> segments;
  final String language;
  final bool hr;

  const _DayEntry({
    required this.day,
    required this.segments,
    required this.language,
    required this.hr,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                '${hr ? 'DAN' : 'DAY'} $day',
                style: theme.textTheme.labelMedium?.copyWith(
                  letterSpacing: 3.0,
                  color: context.colors.muted,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(child: Divider(color: context.colors.line)),
            ],
          ),
          const SizedBox(height: 10),
          ...segments.map(
            (s) => _SegmentRow(day: day, segment: s, language: language),
          ),
        ],
      ),
    );
  }
}

class _SegmentRow extends StatelessWidget {
  final int day;
  final ReadingSegment segment;
  final String language;

  const _SegmentRow({
    required this.day,
    required this.segment,
    required this.language,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => ReadingScreen(
            day: day,
            segment: segment,
            language: language,
            alreadyRead: true,
          ),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 72,
              child: Text(
                segment.title(language).toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  letterSpacing: 2.5,
                  color: context.colors.outline,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                segment.reference(language),
                style: theme.textTheme.bodyLarge?.copyWith(fontSize: 17),
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.arrow_forward, color: context.colors.outline, size: 16),
          ],
        ),
      ),
    );
  }
}
