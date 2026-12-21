import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database_helper.dart';
import '../database/models/reading_segment.dart';
import '../database/models/verse.dart';
import '../providers/reading_plan_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';

/// Full-passage reader for one of the day's readings. Shows the verses with
/// small superscript numbers, then a "Mark as read" action that records
/// progress and returns to the Today screen.
class ReadingScreen extends StatefulWidget {
  /// The plan-day this reading belongs to.
  final int day;
  final ReadingSegment segment;
  final String language;
  final bool alreadyRead;

  const ReadingScreen({
    super.key,
    required this.day,
    required this.segment,
    required this.language,
    required this.alreadyRead,
  });

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  late Future<List<Verse>> _versesFuture;

  @override
  void initState() {
    super.initState();
    _versesFuture = DatabaseHelper.instance.getPassageVerses(widget.segment);
  }

  bool _saving = false;

  Future<void> _markRead() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      final changed = await context
          .read<ReadingPlanProvider>()
          .markStreamRead(widget.day, widget.segment.stream);
      if (!mounted || ModalRoute.of(context)?.isCurrent != true) return;
      FocusManager.instance.primaryFocus?.unfocus();
      Navigator.of(context).pop(changed);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lang = widget.language;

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
            elevation: 0,
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: context.colors.ink),
              onPressed: () {
                FocusManager.instance.primaryFocus?.unfocus();
                Navigator.pop(context);
              },
            ),
            title: Text(
              widget.segment.title(lang).toUpperCase(),
              style: theme.textTheme.labelLarge?.copyWith(
                fontSize: 13,
                letterSpacing: 2.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: false,
            titleSpacing: 0,
          ),
        ),
      ),
      body: SafeArea(
        child: FutureBuilder<List<Verse>>(
          future: _versesFuture,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Center(
                child: CircularProgressIndicator(color: context.colors.ink),
              );
            }
            final verses = snapshot.data!;
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                    children: [
                      Text(
                        widget.segment.reference(lang),
                        style: theme.textTheme.headlineLarge?.copyWith(
                          fontSize: 28,
                        ),
                      ),
                      const SizedBox(height: 24),
                      _PassageText(verses: verses, language: lang),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
                _buildMarkButton(theme),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildMarkButton(ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
      child: SizedBox(
        width: double.infinity,
        child: widget.alreadyRead
            ? OutlinedButton(
                onPressed: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: context.colors.outline),
                  foregroundColor: context.colors.muted,
                ),
                child:
                    Text(widget.language == 'hr' ? 'PROČITANO  ✓' : 'READ  ✓'),
              )
            : OutlinedButton(
                onPressed: _saving ? null : _markRead,
                child: Text(
                  widget.language == 'hr' ? 'OZNAČI PROČITANO' : 'MARK AS READ',
                  style: theme.textTheme.labelLarge?.copyWith(
                    letterSpacing: 2.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
      ),
    );
  }
}

/// Renders the passage as flowing text with superscript verse numbers, and a
/// chapter heading whenever the chapter changes.
class _PassageText extends StatelessWidget {
  final List<Verse> verses;
  final String language;

  const _PassageText({required this.verses, required this.language});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fontSize = context.watch<SettingsProvider>().verseFontSize;
    final bodyStyle = theme.textTheme.bodyLarge?.copyWith(fontSize: fontSize);
    final numberStyle = theme.textTheme.labelSmall?.copyWith(
      color: context.colors.muted,
      fontFeatures: const [FontFeature.superscripts()],
    );

    final children = <Widget>[];
    String? lastKey;

    for (final v in verses) {
      final key = '${v.bookNameEn}:${v.chapter}';
      if (key != lastKey) {
        children.add(Padding(
          padding: EdgeInsets.only(top: children.isEmpty ? 0 : 28, bottom: 12),
          child: Text(
            '${v.getBookName(language)} ${v.chapter}',
            style: theme.textTheme.labelMedium?.copyWith(
              letterSpacing: 2.0,
              color: context.colors.muted,
              fontWeight: FontWeight.w600,
            ),
          ),
        ));
        lastKey = key;
      }

      children.add(
        Text.rich(
          TextSpan(
            children: [
              TextSpan(text: '${v.verse} ', style: numberStyle),
              TextSpan(text: v.getTextWithFallback(language), style: bodyStyle),
            ],
          ),
          textAlign: TextAlign.left,
        ),
      );
      children.add(const SizedBox(height: 10));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: children,
    );
  }
}
