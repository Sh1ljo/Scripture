import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/milestones_provider.dart';
import '../providers/verse_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/hill_prayer_art.dart';
import 'journal_editor_screen.dart' show journalDate;

/// The quiet landmarks of a life of prayer, listed over a drawing of Jesus
/// praying on a hill.
class MilestonesScreen extends StatefulWidget {
  const MilestonesScreen({super.key});

  @override
  State<MilestonesScreen> createState() => _MilestonesScreenState();
}

class _MilestonesScreenState extends State<MilestonesScreen> {
  final _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = context.select<VerseProvider, String>(
          (v) => v.currentLanguage,
        ) ==
        'hr';
    final milestones = context.watch<MilestonesProvider>();
    final artWidth = math.min(MediaQuery.sizeOf(context).width, 520.0);
    final artHeight = HillPrayerArt.heightFor(artWidth);

    return Scaffold(
      appBar: AppBar(
        // The moonlight reaches up behind the title.
        backgroundColor: Colors.transparent,
        toolbarHeight: 64,
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.arrow_back, color: colors.ink),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          hr ? 'PREKRETNICE' : 'MILESTONES',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            letterSpacing: 4.0,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // The drawing stays in place and steps back as the list comes over
            // it, so the text is always easy to read.
            Align(
              alignment: Alignment.topCenter,
              child: AnimatedBuilder(
                animation: _scroll,
                child: HillPrayerArt(width: artWidth),
                builder: (context, child) {
                  final offset = _scroll.hasClients ? _scroll.offset : 0.0;
                  return Opacity(
                    opacity: 1 - .85 * (offset / (artHeight * .6)).clamp(0, 1),
                    child: child,
                  );
                },
              ),
            ),
            ListView(
              controller: _scroll,
              padding: EdgeInsets.fromLTRB(32, artHeight + 8, 32, 32),
              children: [
                for (final milestone in Milestone.values)
                  _MilestoneRow(
                    title: milestone.title.by(hr),
                    reached: milestones.isReached(milestone),
                    date: milestones.dateOf(milestone),
                    hr: hr,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MilestoneRow extends StatelessWidget {
  final String title;
  final bool reached;
  final DateTime? date;
  final bool hr;

  const _MilestoneRow({
    required this.title,
    required this.reached,
    required this.date,
    required this.hr,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final date = this.date;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        children: [
          // A bead, as on the novena ring: full once it is reached.
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: reached ? colors.accent : null,
              border: Border.all(
                  color: reached ? colors.accent : colors.outline, width: 1.3),
            ),
          ),
          const SizedBox(width: 18),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontSize: 19,
                    fontWeight: FontWeight.w400,
                    color: reached ? colors.ink : colors.muted,
                  ),
                ),
                if (reached) ...[
                  const SizedBox(height: 3),
                  Text(
                    date != null
                        ? journalDate(date, hr)
                        : (hr ? 'Od ranije' : 'From before'),
                    style: theme.textTheme.labelMedium,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
