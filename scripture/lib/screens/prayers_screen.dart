import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/prayers_provider.dart';
import '../providers/verse_provider.dart';
import '../services/haptics.dart';
import '../services/prayers_data.dart';
import '../theme/app_theme.dart';
import '../widgets/fade_page_route.dart';
import '../widgets/journal_button.dart';
import 'milestones_screen.dart';
import 'novena_detail_screen.dart';
import 'prayer_detail_screen.dart';
import '../widgets/tour_target.dart';

enum _PrayerCategory {
  all(L10nText('Sve', 'All')),
  prayers(L10nText('Molitve', 'Prayers')),
  novenas(L10nText('Devetnice', 'Novenas')),
  litanies(L10nText('Litanije', 'Litanies'));

  const _PrayerCategory(this.label);

  final L10nText label;
}

/// A searchable library of prayers, novenas and litanies.
class PrayersScreen extends StatefulWidget {
  const PrayersScreen({super.key});

  @override
  State<PrayersScreen> createState() => _PrayersScreenState();
}

class _PrayersScreenState extends State<PrayersScreen> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  _PrayerCategory _category = _PrayerCategory.all;

  @override
  void initState() {
    super.initState();
    // Rebuild on every keystroke (also fires for controller.clear(), so the
    // suffix clear button resets the results without extra plumbing).
    _searchController.addListener(() {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  static final _wordSeparators = RegExp(r'[^a-z0-9]+');

  /// Accepts plain spellings such as "oce nas" and "therese".
  static String _normalize(String input) {
    const from = 'čćžšđéè';
    const to = 'cczsdee';
    final buffer = StringBuffer();
    for (final code in input.toLowerCase().runes) {
      final ch = String.fromCharCode(code);
      final idx = from.indexOf(ch);
      buffer.write(idx >= 0 ? to[idx] : ch);
    }
    return buffer.toString().replaceAll(_wordSeparators, ' ').trim();
  }

  bool _matches(L10nText text, String query) =>
      _normalize(text.hr).contains(query) ||
      _normalize(text.en).contains(query);

  bool _prayerMatches(PrayerTextData prayer, String query) =>
      _matches(prayer.title, query) ||
      _matches(prayer.subtitle, query) ||
      _matches(prayer.body, query);

  bool _novenaMatches(NovenaData novena, String query) =>
      _matches(novena.title, query) ||
      _matches(novena.subtitle, query) ||
      _matches(novena.description, query) ||
      novena.days.any((day) => _matches(day.theme, query));

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = context.select<VerseProvider, String>(
          (v) => v.currentLanguage,
        ) ==
        'hr';
    final provider = context.watch<PrayersProvider>();

    return Scaffold(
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
            leading: JournalButton(hr: hr),
            centerTitle: true,
            title: Text(
              hr ? 'MOLITVE' : 'PRAYERS',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 20,
                letterSpacing: 4.0,
                fontWeight: FontWeight.w400,
              ),
            ),
            actions: [
              TourTarget(
                spot: TourSpot.milestonesButton,
                child: IconButton(
                  tooltip: hr ? 'Prekretnice' : 'Milestones',
                  icon: Icon(Icons.landscape_outlined, color: colors.muted),
                  onPressed: () {
                    _searchFocusNode.unfocus();
                    Navigator.of(context).push(FadePageRoute<void>(
                      builder: (_) => const MilestonesScreen(),
                    ));
                  },
                ),
              ),
              const SizedBox(width: 4),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search bar, styled the same as the Bible screen.
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colors.ink,
                ),
                decoration: InputDecoration(
                  hintText: hr ? 'Pretraži…' : 'Search…',
                  hintStyle: theme.textTheme.labelLarge?.copyWith(
                    color: colors.muted,
                  ),
                  prefixIcon: Icon(Icons.search, color: colors.muted, size: 20),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon:
                              Icon(Icons.clear, color: colors.muted, size: 18),
                          onPressed: _searchController.clear,
                        )
                      : null,
                  filled: true,
                  fillColor: colors.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.zero,
                    borderSide: BorderSide(color: colors.outline),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.zero,
                    borderSide: BorderSide(color: colors.outline),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.zero,
                    borderSide: BorderSide(color: colors.ink),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 16,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TourTarget(
                  spot: TourSpot.prayerKinds,
                  child: Wrap(
                    spacing: 6,
                    children: [
                      for (final category in _PrayerCategory.values)
                        ChoiceChip(
                          selected: category == _category,
                          showCheckmark: false,
                          labelPadding: const EdgeInsets.symmetric(horizontal: 2),
                          label: Text(category.label.by(hr)),
                          labelStyle: theme.textTheme.labelMedium?.copyWith(
                            color: category == _category ? colors.bg : colors.ink,
                          ),
                          backgroundColor: colors.bg,
                          selectedColor: colors.ink,
                          side: BorderSide(color: colors.outline),
                          shape: const StadiumBorder(),
                          onSelected: (_) {
                            if (category == _category) return;
                            _searchFocusNode.unfocus();
                            setState(() => _category = category);
                          },
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Expanded(
              child: TourTarget(
                spot: TourSpot.prayerList,
                child: _buildList(context, provider, hr),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    PrayersProvider provider,
    bool hr,
  ) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final query = _normalize(_searchController.text.trim());
    final searching = query.isNotEmpty;

    final prayers = _filter(
      _PrayerCategory.prayers,
      PrayersContent.prayers,
      query,
      _prayerMatches,
    );
    final novenas = _filter(
      _PrayerCategory.novenas,
      PrayersContent.novenas,
      query,
      _novenaMatches,
    );
    final litanies = _filter(
      _PrayerCategory.litanies,
      PrayersContent.litanies,
      query,
      _prayerMatches,
    );

    if (prayers.isEmpty && novenas.isEmpty && litanies.isEmpty) {
      return Center(
        child: Text(
          hr ? 'Nema rezultata.' : 'No results.',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontStyle: FontStyle.italic,
            color: colors.muted,
            fontSize: 16,
          ),
        ),
      );
    }

    return CustomScrollView(
      key: ValueKey((_category, query)),
      slivers: [
        if (prayers.isNotEmpty)
          ..._section(
            context,
            label: _PrayerCategory.prayers.label.by(hr),
            count: prayers.length,
            searching: searching,
            buildRow: (index) =>
                _prayerRow(context, prayers[index], provider, hr),
          ),
        if (novenas.isNotEmpty)
          ..._section(
            context,
            label: _PrayerCategory.novenas.label.by(hr),
            count: novenas.length,
            searching: searching,
            buildRow: (index) =>
                _novenaRow(context, novenas[index], provider, hr),
          ),
        if (litanies.isNotEmpty)
          ..._section(
            context,
            label: _PrayerCategory.litanies.label.by(hr),
            count: litanies.length,
            searching: searching,
            buildRow: (index) => _prayerRow(
                context, litanies[index], provider, hr,
                isLitany: true),
          ),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }

  List<T> _filter<T>(
    _PrayerCategory category,
    List<T> entries,
    String query,
    bool Function(T, String) matches,
  ) {
    if (_category != _PrayerCategory.all && _category != category) return [];
    if (query.isEmpty) return entries;
    return entries.where((entry) => matches(entry, query)).toList();
  }

  List<Widget> _section(
    BuildContext context, {
    required String label,
    required int count,
    required bool searching,
    required Widget Function(int) buildRow,
  }) {
    final title = label.toUpperCase();
    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        sliver: SliverToBoxAdapter(
          child: _sectionLabel(context, searching ? '$title ($count)' : title),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => buildRow(index),
            childCount: count,
          ),
        ),
      ),
    ];
  }

  Widget _sectionLabel(BuildContext context, String text) {
    final theme = Theme.of(context);
    final colors = context.colors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 36, 8, 8),
      child: Text(
        text,
        style: theme.textTheme.labelSmall?.copyWith(
          color: colors.muted,
          letterSpacing: 2,
        ),
      ),
    );
  }

  Widget _prayerRow(
    BuildContext context,
    PrayerTextData prayer,
    PrayersProvider provider,
    bool hr, {
    bool isLitany = false,
  }) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final count = provider.countFor(prayer.id);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colors.line, width: 0.5),
        ),
      ),
      child: InkWell(
        onTap: () {
          Haptics.light();
          _searchFocusNode.unfocus();
          Navigator.of(context)
              .push(
                MaterialPageRoute<void>(
                  builder: (context) =>
                      PrayerDetailScreen(prayer: prayer, isLitany: isLitany),
                ),
              )
              .then((_) => _searchFocusNode.unfocus());
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      prayer.title.by(hr),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 19,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      count == 0
                          ? (hr ? 'Nije izmoljeno' : 'Not prayed yet')
                          : count == 1
                              ? (hr ? 'Izmoljeno 1 put' : 'Prayed once')
                              : hr
                                  ? 'Izmoljeno $count puta'
                                  : 'Prayed $count times',
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, size: 20, color: colors.muted),
            ],
          ),
        ),
      ),
    );
  }

  Widget _novenaRow(
    BuildContext context,
    NovenaData novena,
    PrayersProvider provider,
    bool hr,
  ) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final totalDays = novena.days.length;
    final started = provider.isStarted(novena.id);
    final completedCount = provider.completedDays(novena.id);
    final complete = provider.isComplete(novena.id, totalDays);
    final currentDay = started ? provider.currentDay(novena.id, totalDays) : 0;

    final status = !started
        ? (hr ? 'Nije započeta' : 'Not started')
        : complete
            ? (hr ? 'Završena' : 'Completed')
            : hr
                ? 'Dan $currentDay · $completedCount/$totalDays'
                : 'Day $currentDay · $completedCount/$totalDays';

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: colors.line, width: 0.5),
        ),
      ),
      child: InkWell(
        onTap: () {
          Haptics.light();
          _searchFocusNode.unfocus();
          Navigator.of(context)
              .push(
                MaterialPageRoute<void>(
                  builder: (context) => NovenaDetailScreen(novena: novena),
                ),
              )
              .then((_) => _searchFocusNode.unfocus());
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 18),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      novena.title.by(hr),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 19,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      novena.subtitle.by(hr),
                      style: theme.textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      status,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: complete || started ? colors.ink : colors.muted,
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Thin day-by-day progress line.
                    Row(
                      children: [
                        for (var d = 1; d <= totalDays; d++)
                          Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              height: 4,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              color: _dayColor(context, novena, d),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.chevron_right, size: 20, color: colors.muted),
            ],
          ),
        ),
      ),
    );
  }

  Color _dayColor(BuildContext context, NovenaData novena, int day) {
    final colors = context.colors;
    final provider = context.watch<PrayersProvider>();
    final totalDays = novena.days.length;
    if (provider.isDayCompleted(novena.id, day)) return colors.accent;
    if (provider.isDayUnlocked(novena.id, day, totalDays)) {
      return colors.outline;
    }
    return colors.line;
  }
}
