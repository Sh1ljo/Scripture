import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database_helper.dart';
import '../database/models/reading_segment.dart';
import '../providers/reading_plan_provider.dart';
import '../providers/settings_provider.dart';
import '../providers/verse_provider.dart';
import '../services/plan_text.dart';
import '../theme/app_theme.dart';
import '../widgets/day_complete_note.dart';
import '../widgets/focus_mode_button.dart';
import '../widgets/plan_actions.dart';
import '../widgets/plan_intro.dart';
import '../widgets/reading_card.dart';
import '../widgets/journal_button.dart';
import '../widgets/settings_dialog.dart';
import 'history_screen.dart';
import 'reading_screen.dart';

/// The daily reading plan home: shows a day's Old Testament, New Testament and
/// Psalm readings, with left/right arrows to step through any day of the plan.
/// The calendar suggests a pace but never locks a day, so reading ahead (or
/// catching up) is always one tap away. Progress through the year and the
/// user's streak sit at the top.
///
/// Before activation the reading cards preview the first available day.
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key});

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> with WidgetsBindingObserver {
  /// The day currently being viewed. Null until the plan has loaded.
  int? _viewedDay;

  /// When true, the view follows [ReadingPlanProvider.currentDay] (so finishing
  /// a day moves you to the next). Stepping away from that day turns it off.
  bool _followCurrent = true;

  /// Direction of the last day change: 1 = forward (right), -1 = back (left).
  /// Drives which way the readings slide when scrolling between days.
  int _navDirection = 1;

  /// The provider revision we last laid out. A plan restart bumps it, which
  /// drops the viewed day and the cached queries.
  int _planRevision = -1;

  int? _celebratedDay;
  final _scroll = ScrollController();
  String? _pendingStream;
  bool _starting = false;

  // Plan days never change, so a finished query can be reused for good. The
  // loaded readings are kept as well: a future needs a frame to deliver even
  // when it is done, and that frame showed as a flash between days.
  final Map<int, Future<List<ReadingSegment>>> _segmentsCache = {};
  final Map<int, List<ReadingSegment>> _loadedSegments = {};

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scroll.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Coming back on a new calendar day unlocks another reading.
    if (state == AppLifecycleState.resumed) {
      context.read<ReadingPlanProvider>().refresh();
    }
  }

  Future<void> _openReading(
      int day, ReadingSegment segment, String language) async {
    final plan = context.read<ReadingPlanProvider>();
    final alreadyRead = plan.isStreamRead(day, segment.stream);
    final route = MaterialPageRoute<bool>(
        builder: (_) => ReadingScreen(
            day: day,
            segment: segment,
            language: language,
            alreadyRead: alreadyRead));
    setState(() {
      _followCurrent = false;
      _celebratedDay = null;
      _pendingStream = alreadyRead ? null : segment.stream;
    });
    final changed = await Navigator.of(context).push(route);
    await route.completed;
    if (!mounted) return;
    setState(() {
      _pendingStream = null;
      if (changed == true && plan.isDayCompleted(day)) _celebratedDay = day;
      _followCurrent = _viewedDay == plan.currentDay;
    });
    if (_celebratedDay == day) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // The note sits above the readings, so bringing the list back to the
        // top is what puts the finished day in view.
        if (!mounted || _celebratedDay != day || !_scroll.hasClients) return;
        _scroll.animateTo(0,
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic);
      });
    }
  }

  Future<void> _startPlan() async {
    if (_starting) return;
    setState(() => _starting = true);
    try {
      await context.read<ReadingPlanProvider>().enablePlan();
    } finally {
      if (mounted) setState(() => _starting = false);
    }
  }

  Future<List<ReadingSegment>> _segmentsFor(int day) =>
      _segmentsCache.putIfAbsent(
        day,
        () async => _loadedSegments[day] =
            await DatabaseHelper.instance.getPlanForDay(day),
      );

  void _go(int delta, ReadingPlanProvider plan, int latest) {
    final target = ((_viewedDay ?? plan.currentDay) + delta).clamp(1, latest);
    if (target == _viewedDay) return;
    setState(() {
      _navDirection = delta.sign == 0 ? 1 : delta.sign;
      _viewedDay = target;
      _followCurrent = target == plan.currentDay;
      // Stepping to another day ends the celebration; the plain notes return.
      _celebratedDay = null;
    });
  }

  void _jumpTo(int day, ReadingPlanProvider plan) {
    final from = _viewedDay ?? day;
    setState(() {
      _navDirection = day >= from ? 1 : -1;
      _viewedDay = day;
      _followCurrent = day == plan.currentDay;
      _celebratedDay = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final plan = context.watch<ReadingPlanProvider>();
    final lang =
        context.select<VerseProvider, String>((v) => v.currentLanguage);
    final hr = lang == 'hr';

    return Scaffold(
      appBar: _appBar(theme, hr, plan),
      body: SafeArea(child: _body(context, plan, lang, hr)),
      bottomNavigationBar:
          plan.isLoading || plan.isEnabled || plan.planLength == 0
              ? null
              : SafeArea(
                  top: false,
                  child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
                      child: FilledButton(
                        onPressed: _starting ? null : _startPlan,
                        child: Text(plan.completedDays == 0
                            ? (hr ? 'Započni prvi dan' : 'Start day one')
                            : (hr ? 'Nastavi plan' : 'Resume plan')),
                      ))),
    );
  }

  Widget _body(
    BuildContext context,
    ReadingPlanProvider plan,
    String lang,
    bool hr,
  ) {
    if (plan.isLoading) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.ink),
      );
    }
    if (plan.planLength == 0) {
      return _planUnavailable(context, hr);
    }
    return _buildBody(context, plan, lang, hr);
  }

  Widget _buildBody(
    BuildContext context,
    ReadingPlanProvider plan,
    String lang,
    bool hr,
  ) {
    // A restart begins again at day 1 with no progress.
    if (_planRevision != plan.revision) {
      _planRevision = plan.revision;
      _viewedDay = null;
      _followCurrent = true;
      _segmentsCache.clear();
      _celebratedDay = null;
    }

    final preview = !plan.isEnabled;
    final latest = preview ? plan.currentDay : plan.latestAvailableDay;

    // Resolve which day we're showing this build: the next unfinished day,
    // unless the reader has stepped to another one.
    if (_viewedDay == null || _followCurrent) {
      _viewedDay = plan.currentDay;
    } else {
      _viewedDay = _viewedDay!.clamp(1, latest);
    }
    final day = _viewedDay!;

    // Have the neighbouring days ready before the reader steps to them. A
    // failure here is shown if that day is actually opened.
    for (final near in [day - 1, day + 1]) {
      if (near >= 1 && near <= latest) _segmentsFor(near).ignore();
    }

    final isDone = plan.isDayCompleted(day);
    final transition = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 350);

    // Sized so a normal day (header, navigator, three readings, actions)
    // fits on one phone screen; the list only scrolls on very short
    // screens or when extra notices (catch-up, celebration) are showing.
    return ListView(
      controller: _scroll,
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
      children: [
        AnimatedSize(
            duration: transition,
            alignment: Alignment.topCenter,
            curve: Curves.easeOutCubic,
            child: AnimatedSwitcher(
                duration: transition,
                child: preview
                    ? PlanIntro(hr: hr)
                    : Column(children: [
                        _Header(plan: plan, hr: hr),
                        const SizedBox(height: 12),
                        _dayNavigator(Theme.of(context), plan, day, latest, hr),
                        if (!plan.isPlanComplete && plan.isBehind)
                          _behindNotice(context, plan, hr),
                      ]))),
        const SizedBox(height: 12),
        if (!preview && isDone && _pendingStream == null)
          DayCompleteNote(
              key: ValueKey<int>(day), hr: hr, animate: _celebratedDay == day),
        _readings(context, plan, day, preview, lang),
        if (preview) ...[
          const SizedBox(height: 4),
          Text(
              hr
                  ? 'Ako preskočiš dan, nastavljaš gdje si stao.'
                  : 'If you miss a day, pick up where you left off.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontSize: 13,
                    color: context.colors.muted,
                    height: 1.5,
                  )),
        ],
        if (!preview && plan.isPlanComplete && day == plan.planLength) ...[
          const SizedBox(height: 12),
          _note(
            context,
            hr
                ? 'Pročitao si cijelu Bibliju. ✦'
                : "You've read the whole Bible. ✦",
            hr
                ? 'Svaka čast na ustrajnosti.'
                : 'A year of faithfulness. Well done.',
          ),
        ] else if (!preview &&
            !isDone &&
            plan.isCaughtUp &&
            day == plan.suggestedDay) ...[
          const SizedBox(height: 12),
          _note(
            context,
            hr ? 'Gotovo za danas.' : "You're all caught up.",
            hr
                ? 'Sljedeći dan se otvara kad završiš ovaj.'
                : 'The next day opens once you finish this one.',
          ),
        ],
        if (!preview) ...[
          const SizedBox(height: 8),
          // One row instead of two stacked buttons: saves a full button
          // height so the day fits without scrolling. A Wrap, so narrow
          // phones with the longer Croatian labels drop to two lines
          // instead of overflowing.
          Wrap(
            alignment: WrapAlignment.center,
            children: [
              FocusModeButton(hr: hr),
              _historyButton(context, hr),
            ],
          ),
        ],
      ],
    );
  }

  PreferredSizeWidget _appBar(
    ThemeData theme,
    bool hr,
    ReadingPlanProvider plan,
  ) {
    final focusOn = context.watch<SettingsProvider>().focusMode;
    return PreferredSize(
      preferredSize: const Size.fromHeight(64.0),
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: focusOn ? context.colors.ink : context.colors.line,
              width: focusOn ? 1.0 : 0.5,
            ),
          ),
        ),
        child: AppBar(
          elevation: 0,
          leading: JournalButton(hr: hr),
          centerTitle: true,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (focusOn) ...[
                Icon(
                  Icons.nightlight_round,
                  size: 16,
                  color: context.colors.ink,
                ),
                const SizedBox(width: 8),
              ],
              Text(
                hr ? 'DANAS' : 'TODAY',
                textHeightBehavior: const TextHeightBehavior(
                  applyHeightToFirstAscent: false,
                  applyHeightToLastDescent: false,
                ),
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 20,
                  letterSpacing: 4.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.settings, color: context.colors.muted),
              onPressed: () => showSettingsDialog(context, hr),
            ),
            PopupMenuButton<String>(
              tooltip: hr ? 'Više' : 'More',
              icon: Icon(Icons.more_vert, color: context.colors.muted),
              color: context.colors.surface,
              elevation: 2,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.zero,
              ),
              onSelected: (value) {
                if (value == 'about') {
                  showPlanAbout(context, hr: hr);
                } else if (value == 'restart') {
                  showRestartPlanFlow(context, hr: hr);
                }
              },
              itemBuilder: (context) => [
                if (plan.isEnabled)
                  PopupMenuItem<String>(
                    value: 'about',
                    child: Text(
                      hr ? 'O planu' : 'About the plan',
                      style: theme.textTheme.labelLarge
                          ?.copyWith(color: context.colors.ink),
                    ),
                  ),
                if (plan.isEnabled)
                  PopupMenuItem<String>(
                    value: 'restart',
                    child: Text(
                      hr ? 'Počni plan iznova' : 'Start plan over',
                      style: theme.textTheme.labelLarge
                          ?.copyWith(color: context.colors.ink),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Left/right day stepper: ‹  DAY n / total  ›
  ///
  /// The arrows walk the whole plan — reading ahead of the calendar is allowed,
  /// so nothing is greyed out except the two ends. Tapping the day label opens
  /// the day picker to jump anywhere.
  Widget _dayNavigator(
    ThemeData theme,
    ReadingPlanProvider plan,
    int day,
    int latest,
    bool hr,
  ) {
    Widget arrow(IconData icon, bool enabled, VoidCallback onTap) {
      return IconButton(
        onPressed: enabled ? onTap : null,
        icon: Icon(icon),
        color: context.colors.ink,
        disabledColor: context.colors.line,
        iconSize: 22,
        splashRadius: 22,
        visualDensity: VisualDensity.compact,
        padding: EdgeInsets.zero,
        constraints: const BoxConstraints(minWidth: 40, minHeight: 36),
      );
    }

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            arrow(Icons.chevron_left, day > 1, () => _go(-1, plan, latest)),
            InkWell(
              onTap: () => _openDayPicker(plan, hr),
              borderRadius: BorderRadius.zero,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: Column(
                  children: [
                    AnimatedSwitcher(
                      duration: MediaQuery.disableAnimationsOf(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 250),
                      transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                              position: Tween<Offset>(
                                      begin: Offset(
                                          (child.key == ValueKey(day)
                                                  ? _navDirection
                                                  : -_navDirection) *
                                              .12,
                                          0),
                                      end: Offset.zero)
                                  .animate(animation),
                              child: child)),
                      child: Text(
                        dayLabel(day, hr: hr),
                        key: ValueKey<int>(day),
                        style: theme.textTheme.labelLarge?.copyWith(
                          letterSpacing: 3.0,
                          color: context.colors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${hr ? 'od' : 'of'} ${plan.planLength}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        letterSpacing: 2.0,
                        color: context.colors.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            arrow(
                Icons.chevron_right, day < latest, () => _go(1, plan, latest)),
          ],
        ),
        if (day != plan.currentDay)
          TextButton(
            onPressed: () => _jumpTo(plan.currentDay, plan),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              hr
                  ? 'NASTAVI NA ${dayLabel(plan.currentDay, hr: true)}'
                  : 'CONTINUE ON ${dayLabel(plan.currentDay, hr: false)}',
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 2.0,
                color: context.colors.muted,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    );
  }

  /// Shown while there is a backlog: says how far behind you are and offers the
  /// day picker instead of the dead-end "read them one by one" nudge.
  Widget _behindNotice(
    BuildContext context,
    ReadingPlanProvider plan,
    bool hr,
  ) {
    final theme = Theme.of(context);
    // The calendar's suggestion is "today", so the backlog behind it is one less.
    final behind = plan.daysAvailable - 1;

    return Container(
      margin: const EdgeInsets.only(top: 4, bottom: 4),
      padding: const EdgeInsets.fromLTRB(16, 12, 10, 12),
      decoration: BoxDecoration(
        border: Border.all(color: context.colors.line, width: 0.5),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hr
                      ? 'Zaostaješ ${daysCount(behind, hr: true)}'
                      : "You're ${daysCount(behind, hr: false)} behind",
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: context.colors.ink,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  hr
                      ? 'Odaberi dan za nadoknadu ili nastavi redom.'
                      : 'Pick any day to catch up, or keep going in order.',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: context.colors.muted,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: () => _openDayPicker(plan, hr),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              hr ? 'NADOKNADI' : 'CATCH UP',
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 2.0,
                color: context.colors.ink,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Opens the day picker. Only unlocked days can be picked: the plan is
  /// sequential, so everything past the next unfinished day is shown locked.
  Future<void> _openDayPicker(ReadingPlanProvider plan, bool hr) async {
    final picked = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: context.colors.bg,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      builder: (_) => _DayPickerSheet(
        planLength: plan.planLength,
        latestAvailableDay: plan.latestAvailableDay,
        currentDay: plan.currentDay,
        isCompleted: plan.isDayCompleted,
        hr: hr,
      ),
    );
    if (picked == null || !mounted) return;
    _jumpTo(picked, plan);
  }

  /// The preview and active plan share reading rows and their references.
  Widget _readings(
    BuildContext context,
    ReadingPlanProvider plan,
    int day,
    bool preview,
    String lang,
  ) {
    return AnimatedSwitcher(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 250),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      // Slide incoming day in from the nav direction, outgoing out the other way.
      transitionBuilder: (child, animation) {
        final isIncoming = child.key == ValueKey<int>(day);
        final dx = (isIncoming ? _navDirection : -_navDirection) * 0.08;
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(begin: Offset(dx, 0), end: Offset.zero)
                .animate(animation),
            child: child,
          ),
        );
      },
      // Keep children top-aligned so heights of differing days don't jump.
      layoutBuilder: (currentChild, previousChildren) => Stack(
        alignment: Alignment.topCenter,
        children: [
          ...previousChildren,
          if (currentChild != null) currentChild,
        ],
      ),
      child: KeyedSubtree(
        key: ValueKey<int>(day),
        child: FutureBuilder<List<ReadingSegment>>(
          future: _segmentsFor(day),
          initialData: _loadedSegments[day],
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              if (snapshot.hasError) {
                return Padding(
                  padding: const EdgeInsets.only(top: 32),
                  child: Center(
                    child: Text(
                      lang == 'hr'
                          ? 'Čitanje se nije moglo učitati.'
                          : 'This reading could not be loaded.',
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(color: context.colors.muted),
                    ),
                  ),
                );
              }
              return Padding(
                padding: const EdgeInsets.only(top: 32),
                child: Center(
                  child: CircularProgressIndicator(color: context.colors.ink),
                ),
              );
            }
            final segments = snapshot.data!;
            if (segments.isEmpty) {
              return Padding(
                padding: const EdgeInsets.only(top: 32),
                child: Center(
                  child: Text(
                    lang == 'hr'
                        ? 'Za ovaj dan nema čitanja.'
                        : 'No readings for this day.',
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(color: context.colors.muted),
                  ),
                ),
              );
            }
            return Column(
              children: [
                for (final segment in segments)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RepaintBoundary(
                      child: ReadingCard(
                        segment: segment,
                        language: lang,
                        isRead: _pendingStream != segment.stream &&
                            plan.isStreamRead(day, segment.stream),
                        enabled: !preview,
                        onTap: () => _openReading(day, segment, lang),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _note(BuildContext context, String title, String subtitle) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          title,
          style: theme.textTheme.headlineMedium?.copyWith(fontSize: 18),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: theme.textTheme.labelMedium?.copyWith(
            color: context.colors.muted,
            height: 1.5,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _planUnavailable(BuildContext context, bool hr) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '✦',
            style: theme.textTheme.displayLarge?.copyWith(
              fontSize: 40,
              color: context.colors.outline,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            hr ? 'Plan čitanja nije dostupan.' : 'The reading plan is missing.',
            textAlign: TextAlign.center,
            style: theme.textTheme.labelLarge?.copyWith(
              color: context.colors.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            hr
                ? 'Baza se nije učitala. Zatvori i ponovno otvori aplikaciju.'
                : 'The Bible database did not load. Restart the app.',
            textAlign: TextAlign.center,
            style: theme.textTheme.labelMedium?.copyWith(
              color: context.colors.muted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _historyButton(BuildContext context, bool hr) {
    return Center(
      child: TextButton.icon(
        onPressed: () => Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const HistoryScreen()),
        ),
        icon: Icon(Icons.history, size: 18, color: context.colors.muted),
        label: Text(
          hr ? 'POVIJEST' : 'HISTORY',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                letterSpacing: 2.0,
                color: context.colors.muted,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}

/// Bottom sheet listing every day of the plan. Days unlock strictly in order,
/// so everything past the next unfinished day is shown locked — the sheet makes
/// the rule visible instead of silently refusing the tap.
class _DayPickerSheet extends StatelessWidget {
  final int planLength;

  /// The highest day that may be opened (the next unfinished one).
  final int latestAvailableDay;
  final int currentDay;
  final bool Function(int day) isCompleted;
  final bool hr;

  const _DayPickerSheet({
    required this.planLength,
    required this.latestAvailableDay,
    required this.currentDay,
    required this.isCompleted,
    required this.hr,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    var read = 0;
    for (var d = 1; d <= planLength; d++) {
      if (isCompleted(d)) read++;
    }

    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hr ? 'ODABERI DAN' : 'PICK A DAY',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 20,
                  letterSpacing: 3.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                hr
                    ? 'Dani se otvaraju redom — završi ${dayLabel(currentDay, hr: true).toLowerCase()} da otključaš sljedeći.'
                    : 'Days unlock in order — finish ${dayLabel(currentDay, hr: false).toLowerCase()} to open the next.',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: context.colors.muted,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                hr
                    ? 'Pročitano: $read / $planLength'
                    : 'Read: $read / $planLength',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: context.colors.muted,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 18),
              Flexible(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (var day = 1; day <= planLength; day++)
                        _DayChip(
                          day: day,
                          isNext: day == currentDay,
                          isLocked: day > latestAvailableDay,
                          isCompleted: isCompleted(day),
                          onTap: day > latestAvailableDay
                              ? null
                              : () => Navigator.of(context).pop(day),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DayChip extends StatelessWidget {
  final int day;

  /// The reader's next unfinished day.
  final bool isNext;

  /// Not yet unlocked: the reader must finish the current day first.
  final bool isLocked;
  final bool isCompleted;
  final VoidCallback? onTap;

  const _DayChip({
    required this.day,
    required this.isNext,
    required this.isLocked,
    required this.isCompleted,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Filled = where you are; locked = faded with a padlock.
    final filled = isNext;
    final Color border = isNext ? context.colors.ink : context.colors.outline;

    return Opacity(
      opacity: isLocked ? 0.35 : 1.0,
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 60,
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: filled ? context.colors.ink : Colors.transparent,
            border: Border.all(
              color: filled ? context.colors.ink : border,
              width: 0.5,
            ),
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Text(
                '$day',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: filled ? FontWeight.w700 : FontWeight.w400,
                  color: filled
                      ? context.colors.bg
                      : (isCompleted
                          ? context.colors.outline
                          : context.colors.ink),
                ),
              ),
              if (isLocked)
                Positioned(
                  right: 5,
                  top: 4,
                  child: Icon(
                    Icons.lock_outline,
                    size: 10,
                    color: context.colors.muted,
                  ),
                )
              else if (isCompleted)
                Positioned(
                  right: 5,
                  top: 5,
                  child: Icon(
                    Icons.check,
                    size: 10,
                    color: filled ? context.colors.bg : context.colors.outline,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final ReadingPlanProvider plan;
  final bool hr;
  const _Header({required this.plan, required this.hr});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress =
        plan.planLength == 0 ? 0.0 : plan.completedDays / plan.planLength;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${plan.completedDays} / ${plan.planLength} ${hr ? 'DANA' : 'DAYS'}',
              style: theme.textTheme.labelMedium?.copyWith(
                letterSpacing: 3.0,
                color: context.colors.muted,
              ),
            ),
            if (plan.streak > 0)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.local_fire_department,
                    color: context.colors.accent,
                    size: 18,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${plan.streak}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: context.colors.ink,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          hr ? 'Biblija u godinu dana' : 'The Bible in a year',
          style: theme.textTheme.headlineLarge?.copyWith(fontSize: 22),
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.zero,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress),
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => LinearProgressIndicator(
              value: value,
              minHeight: 2,
              backgroundColor: context.colors.line,
              valueColor: AlwaysStoppedAnimation<Color>(context.colors.accent),
            ),
          ),
        ),
      ],
    );
  }
}
