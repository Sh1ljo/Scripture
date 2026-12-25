import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import '../providers/verse_provider.dart';
import '../services/secure_screen.dart';
import '../theme/app_theme.dart';
import '../widgets/current_pin_entry.dart';
import '../widgets/fade_page_route.dart';
import '../widgets/pen_drawing.dart';
import '../widgets/pen_drawings.dart';
import '../widgets/pin_entry.dart';
import '../widgets/privacy_cover.dart';
import 'journal_editor_screen.dart';
import 'journal_recovery_view.dart';
import 'journal_setup_view.dart';
import '../widgets/tour_target.dart';

enum _View { loading, setup, locked, recovery, journal }

/// The private journal: first-time setup, the lock, and the list of entries.
class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen>
    with WidgetsBindingObserver {
  late final JournalProvider _journal = context.read<JournalProvider>();
  _View _view = _View.loading;
  bool _loadFailed = false;

  /// Gives every lock a fresh keypad.
  int _locks = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _journal.addListener(_onJournalChanged);
    unawaited(setSecureScreen(true));
    if (_journal.status == JournalStatus.loading) {
      _load();
    } else {
      _view = _journal.hasPassword ? _View.locked : _View.setup;
    }
  }

  @override
  void dispose() {
    unawaited(setSecureScreen(false));
    _journal.removeListener(_onJournalChanged);
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  Future<void> _load() async {
    setState(() => _loadFailed = false);
    try {
      await _journal.load();
      if (!mounted) return;
      setState(() =>
          _view = _journal.hasPassword ? _View.locked : _View.setup);
    } catch (e, st) {
      debugPrint('Loading the journal failed: $e\n$st');
      if (mounted) setState(() => _loadFailed = true);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused) {
      _journal.lock();
    }
  }

  void _onJournalChanged() {
    if (_view != _View.journal || _journal.isUnlocked) return;
    // Close an open entry (and any dialog over it) along with the journal.
    final route = ModalRoute.of(context);
    if (route != null && route.isActive) {
      Navigator.of(context).popUntil((r) => r == route);
    }
    _showLock();
  }

  void _showLock() => setState(() {
        _locks++;
        _view = _View.locked;
      });

  /// The password was right: the entries take the place of the lock.
  void _reveal() {
    // The app may have gone to the background, and locked, in the meantime.
    if (_journal.isUnlocked) {
      setState(() => _view = _View.journal);
    } else {
      _showLock();
    }
  }

  @override
  Widget build(BuildContext context) {
    final hr = context.select<VerseProvider, String>(
          (v) => v.currentLanguage,
        ) ==
        'hr';
    final theme = Theme.of(context);
    final colors = context.colors;

    return PopScope(
      canPop: _view != _View.recovery,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _showLock();
      },
      child: PrivacyCover(
        child: Scaffold(
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(64.0),
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: colors.line, width: 0.5),
                ),
              ),
              child: AppBar(
                backgroundColor: colors.bg,
                elevation: 0,
                centerTitle: true,
                leading: IconButton(
                  tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                  icon: Icon(Icons.arrow_back, color: colors.ink),
                  onPressed: () => Navigator.maybePop(context),
                ),
                title: Text(
                  hr ? 'DNEVNIK' : 'JOURNAL',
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
            child: TourTarget(
              spot: TourSpot.journalPage,
              child: AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 600),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: ScaleTransition(
                    scale: Tween(begin: .97, end: 1.0).animate(animation),
                    child: child,
                  ),
                ),
                child: KeyedSubtree(
                  key: ValueKey((_view, _locks)),
                  child: _buildView(context, hr),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildView(BuildContext context, bool hr) {
    switch (_view) {
      case _View.loading:
        if (!_loadFailed) return const SizedBox.expand();
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                hr
                    ? 'Dnevnik se nije mogao učitati.'
                    : 'Could not load the journal.',
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: _load,
                child: Text(hr ? 'POKUŠAJ PONOVNO' : 'TRY AGAIN'),
              ),
            ],
          ),
        );
      case _View.setup:
        return JournalSetupView(hr: hr, onDone: _reveal);
      case _View.locked:
        return CurrentPinEntry(
          hr: hr,
          title: hr ? 'Tvoj dnevnik' : 'Your journal',
          message: hr ? 'Unesi lozinku.' : 'Enter your password.',
          check: _journal.unlock,
          onCorrect: PinReply.open,
          onOpened: _reveal,
          footer: TextButton(
            onPressed: () => setState(() => _view = _View.recovery),
            child: Text(
              hr ? 'Zaboravljena lozinka?' : 'Forgot your password?',
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ),
        );
      case _View.recovery:
        return JournalRecoveryView(
          hr: hr,
          onRecovered: _reveal,
          onErased: () => setState(() => _view = _View.setup),
        );
      case _View.journal:
        return _EntryList(hr: hr);
    }
  }
}

class _EntryList extends StatefulWidget {
  final bool hr;

  const _EntryList({required this.hr});

  @override
  State<_EntryList> createState() => _EntryListState();
}

class _EntryListState extends State<_EntryList> {
  bool get hr => widget.hr;

  /// The desk is drawn once after each unlock; a later one (the first entry
  /// written, or the last one deleted) appears finished.
  bool _drawn = false;

  void _openEditor(BuildContext context, [JournalEntry? entry]) {
    Navigator.push(
      context,
      FadePageRoute<void>(
        builder: (_) => JournalEditorScreen(hr: hr, entry: entry),
      ),
    );
  }

  /// One entry, under its date if it is the first of that day.
  Widget _buildEntry(
      BuildContext context, List<JournalEntry> entries, int i) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final entry = entries[i];
    final ref = entry.ref;
    final newDay = i == 0 ||
        !DateUtils.isSameDay(entry.createdAt, entries[i - 1].createdAt);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (newDay)
          Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 4),
            child: Text(
              journalDate(entry.createdAt, hr),
              style:
                  theme.textTheme.labelMedium?.copyWith(color: colors.accent),
            ),
          ),
        InkWell(
          onTap: () => _openEditor(context, entry),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: colors.line, width: 0.5),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (ref != null) ...[
                  Text(
                    ref.label(hr),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: colors.accent,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
                if (entry.text.isNotEmpty)
                  Text(
                    entry.text,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyLarge
                        ?.copyWith(fontSize: 18, height: 1.5),
                  ),
                const SizedBox(height: 6),
                Text(
                  journalTime(entry.createdAt),
                  style: theme.textTheme.labelSmall,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final journal = context.watch<JournalProvider>();
    final entries = journal.entries;
    final unreadable = journal.unreadableEntries;
    final drawn = _drawn;
    _drawn = true;

    return Column(
      children: [
        if (unreadable > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
            child: Text(
              hr
                  ? 'Oštećeni zapisi koji se ne mogu pročitati: $unreadable.'
                  : 'Damaged entries that cannot be read: $unreadable.',
              style:
                  theme.textTheme.labelMedium?.copyWith(color: colors.danger),
            ),
          ),
        Expanded(
          child: entries.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Gives way to the text on a short screen.
                        Flexible(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 326),
                            child: PenDrawing(journalDesk, drawn: drawn),
                          ),
                        ),
                        const SizedBox(height: 28),
                        Text(
                          hr
                              ? 'Zapiši današnju molitvu ili misao.'
                              : "Write down today's prayer or a thought.",
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontStyle: FontStyle.italic,
                            color: colors.muted,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              // The drawing stays on top of the page once there are entries,
              // and scrolls away with them.
              : CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Center(
                          child: SizedBox(
                            width: 260,
                            child: PenDrawing(journalDesk, drawn: drawn),
                          ),
                        ),
                      ),
                    ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                      sliver: SliverList.builder(
                        itemCount: entries.length,
                        itemBuilder: (context, i) =>
                            _buildEntry(context, entries, i),
                      ),
                    ),
                  ],
                ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: colors.line, width: 0.5)),
          ),
          child: OutlinedButton(
            onPressed: () => _openEditor(context),
            child: Text(
              hr ? 'NOVI ZAPIS' : 'NEW ENTRY',
              style: const TextStyle(letterSpacing: 3.0),
            ),
          ),
        ),
      ],
    );
  }
}
