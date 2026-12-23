import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/prayers_provider.dart';
import '../providers/verse_provider.dart';
import '../services/haptics.dart';
import '../services/prayers_data.dart';
import '../theme/app_theme.dart';
import '../widgets/completion_overlay.dart';
import '../widgets/pen_drawing.dart';
import '../widgets/pen_drawings.dart';
import '../widgets/completion_art.dart';

/// One novena, day by day. A day unlocks on each calendar day of prayer;
/// released days can be finished in any order, and finished days stay open
/// so the reader can always go back to them.
class NovenaDetailScreen extends StatefulWidget {
  final NovenaData novena;

  const NovenaDetailScreen({super.key, required this.novena});

  @override
  State<NovenaDetailScreen> createState() => _NovenaDetailScreenState();
}

class _NovenaDetailScreenState extends State<NovenaDetailScreen> {
  int? _selectedDay;
  bool _finishing = false;
  int? _freshDay;

  Future<void> _startNovena(bool hr) async {
    final provider = context.read<PrayersProvider>();
    final novena = widget.novena;
    if (provider.isStarted(novena.id)) return;

    await provider.startNovena(novena.id);
    if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;

    await showNovenaStartOverlay(context, hr: hr, dayCount: novena.days.length);
  }

  void _selectDay(int day) {
    if (day != _selectedDay) Haptics.select();
    setState(() {
      _selectedDay = day;
      _freshDay = null;
    });
  }

  Future<void> _finishDay(int day) async {
    if (_finishing) return;
    setState(() => _finishing = true);
    Haptics.light();

    final hr = context.read<VerseProvider>().currentLanguage == 'hr';
    final provider = context.read<PrayersProvider>();
    final changed = await provider.completeNovenaDay(
      widget.novena.id,
      day,
      widget.novena.days.length,
    );
    if (!mounted) return;
    setState(() {
      _finishing = false;
      if (changed) {
        _selectedDay = day;
        _freshDay = day;
      }
    });
    if (!changed || ModalRoute.of(context)?.isCurrent != true) return;

    final totalDays = widget.novena.days.length;
    if (provider.isComplete(widget.novena.id, totalDays)) {
      await showCompletionOverlay(context,
          novenaTitle: widget.novena.title.by(hr),
          dayCount: totalDays,
          freshDay: day);
      return;
    }

    // One more bead on the ring, played in the middle of the page.
    final done = provider.completedDays(widget.novena.id);
    await showNovenaDayOverlay(
      context,
      title: hr ? 'Dan $day' : 'Day $day',
      subtitle: hr ? '$done od $totalDays dana' : '$done of $totalDays days',
      dayCount: totalDays,
      completed: {
        for (var i = 1; i <= totalDays; i++)
          if (provider.isDayCompleted(widget.novena.id, i)) i
      },
      freshDay: day,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = context.select<VerseProvider, String>(
          (v) => v.currentLanguage,
        ) ==
        'hr';
    final provider = context.watch<PrayersProvider>();
    final novena = widget.novena;
    final started = provider.isStarted(novena.id);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Navigator.of(context).canPop()
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: colors.ink),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        elevation: 0,
        centerTitle: true,
        title: Text(
          hr ? 'DEVETNICA' : 'NOVENA',
          style: theme.textTheme.labelSmall?.copyWith(
            letterSpacing: 4.0,
            fontSize: 12,
            color: colors.ink,
          ),
        ),
      ),
      body: SafeArea(
        child: !started ? _buildIntro(context, hr) : _buildDays(context, hr),
      ),
    );
  }

  // Before the first day: description + a single "start" action.
  Widget _buildIntro(BuildContext context, bool hr) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final novena = widget.novena;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          children: [
            ConstrainedBox(
              // Smaller on a short screen, to keep the button in reach.
              constraints: BoxConstraints(
                maxWidth: 290,
                maxHeight: MediaQuery.sizeOf(context).height * .2,
              ),
              child: const PenDrawing(novenaDove),
            ),
            const SizedBox(height: 22),
            Text(
              novena.title.by(hr),
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              novena.subtitle.by(hr),
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium,
            ),
            const SizedBox(height: 28),
            Text(
              novena.description.by(hr),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                fontStyle: FontStyle.italic,
                color: colors.muted,
              ),
            ),
            const SizedBox(height: 36),
            OutlinedButton(
              onPressed: () => _startNovena(hr),
              child: Text(
                hr ? 'ZAPOČNI DEVETNICU' : 'START NOVENA',
                style: theme.textTheme.labelLarge?.copyWith(
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              hr
                  ? 'Jedan dan molitve otključava se svaki dan.'
                  : 'One day of prayer unlocks each day.',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDays(BuildContext context, bool hr) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final provider = context.watch<PrayersProvider>();
    final novena = widget.novena;
    final totalDays = novena.days.length;
    final released = provider.releasedDays(novena.id, totalDays);
    final currentDay = provider.currentDay(novena.id, totalDays);
    // Defaults to "continue"; the reader can step back to any released day.
    final day = _selectedDay?.clamp(1, released) ?? currentDay;
    final dayData = novena.days[day - 1];
    final dayDone = provider.isDayCompleted(novena.id, day);
    final completedCount = provider.completedDays(novena.id);

    return Column(
      children: [
        // Day-by-day tracker.
        Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: colors.line, width: 0.5),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 12),
                child: Row(children: [
                  CompletionArt(
                      motif: CompletionMotif.beads,
                      duration: const Duration(milliseconds: 540),
                      animate: _freshDay != null,
                      freshDay: _freshDay,
                      dayCount: totalDays,
                      width: 64,
                      completed: {
                        for (var i = 1; i <= totalDays; i++)
                          if (provider.isDayCompleted(novena.id, i)) i
                      }),
                  const SizedBox(width: 12),
                  Expanded(
                      child: Text(
                    provider.isComplete(novena.id, totalDays)
                        ? (hr ? 'DEVETNICA ZAVRŠENA' : 'NOVENA COMPLETED')
                        : hr
                            ? 'DAN $currentDay · $completedCount/$totalDays dana'
                            : 'DAY $currentDay · $completedCount of $totalDays days',
                    style: theme.textTheme.labelMedium?.copyWith(
                      letterSpacing: 1,
                      color: colors.ink,
                    ),
                  )),
                ]),
              ),
              Row(
                children: [
                  for (var d = 1; d <= totalDays; d++)
                    Expanded(child: _dayDot(context, d, day)),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 320),
            reverseDuration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 100),
            switchInCurve: const Interval(0.3, 1, curve: Curves.easeOut),
            switchOutCurve: Curves.easeInCubic,
            layoutBuilder: (current, previous) => Stack(
              fit: StackFit.expand,
              children: [...previous, if (current != null) current],
            ),
            child: SingleChildScrollView(
              key: ValueKey('novena_day_$day'),
              padding: const EdgeInsets.fromLTRB(32, 28, 32, 32),
              child: Column(
                children: [
                  Text(
                    hr ? '$day. DAN' : 'DAY $day',
                    style: theme.textTheme.labelSmall?.copyWith(
                      letterSpacing: 3,
                      color: colors.ink,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    dayData.theme.by(hr),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  if (novena.opening != null) ...[
                    const SizedBox(height: 28),
                    Text(
                      novena.opening!.by(hr),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.muted,
                        fontSize: 17,
                        height: 1.8,
                      ),
                    ),
                  ],
                  const SizedBox(height: 28),
                  Text(
                    dayData.body.by(hr),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(height: 1.9),
                  ),
                  if (novena.closing != null) ...[
                    const SizedBox(height: 28),
                    Text(
                      novena.closing!.by(hr),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: colors.muted,
                        fontSize: 17,
                        height: 1.8,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        // Per-day action bar.
        Container(
          decoration: BoxDecoration(
            border: Border(
              top: BorderSide(color: colors.line, width: 0.5),
            ),
          ),
          padding: const EdgeInsets.fromLTRB(32, 12, 32, 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  dayDone
                      ? (hr ? '$day. dan izmoljen.' : 'Day $day complete.')
                      : hr
                          ? 'Dan $day od $totalDays'
                          : 'Day $day of $totalDays',
                  style: dayDone
                      ? theme.textTheme.labelMedium?.copyWith(
                          color: colors.ink,
                        )
                      : theme.textTheme.labelMedium,
                ),
              ),
              if (dayDone)
                Icon(Icons.check, size: 18, color: colors.accent)
              else
                TextButton(
                  onPressed: _finishing ? null : () => _finishDay(day),
                  child: Text(
                    hr ? 'ZAVRŠI DAN' : 'FINISH DAY',
                    style: theme.textTheme.labelLarge?.copyWith(
                      letterSpacing: 2,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  /// One segment of the progress strip: done / current / ahead.
  Widget _dayDot(BuildContext context, int d, int selected) {
    final colors = context.colors;
    final provider = context.watch<PrayersProvider>();
    final novena = widget.novena;
    final dayCount = novena.days.length;
    final released = provider.releasedDays(novena.id, dayCount);
    final done = provider.isDayCompleted(novena.id, d);
    final unlocked = d <= released;

    final isCurrent = d == selected;

    Color color;
    if (done) {
      color = colors.accent;
    } else if (unlocked) {
      color = isCurrent ? colors.ink : colors.outline;
    } else {
      color = colors.line;
    }

    return GestureDetector(
      onTap: unlocked ? () => _selectDay(d) : null,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
        child: AnimatedContainer(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          height: 4,
          decoration: BoxDecoration(
            color: color,
            border: isCurrent && !done
                ? Border.all(color: colors.ink, width: 1.5)
                : null,
          ),
        ),
      ),
    );
  }
}
