import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';
import '../database/database_helper.dart';
import '../database/models/verse.dart';
import '../providers/verse_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import '../services/haptics.dart';

/// Full-chapter reader for a Bible book and chapter.
class ReaderScreen extends StatefulWidget {
  final String bookNameEn;
  final String bookNameHr;
  final int chapter;

  /// If set, the reader scrolls to and highlights this verse.
  final int? highlightVerse;

  const ReaderScreen({
    super.key,
    required this.bookNameEn,
    required this.bookNameHr,
    required this.chapter,
    this.highlightVerse,
  });

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen> {
  late int _chapter = widget.chapter;
  List<Verse> _verses = [];
  List<int> _chapters = [];
  int _currentChapterIndex = 0;
  bool _loading = true;
  final _scrollController = ScrollController();
  final _highlightKey = GlobalKey();
  int _highlightIndex = -1;
  bool _revealPending = false;

  @override
  void initState() {
    super.initState();
    _loadVerses();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadVerses() async {
    final results = await Future.wait([
      DatabaseHelper.instance
          .getChapterVerses(widget.bookNameEn, _chapter),
      DatabaseHelper.instance.getChapters(widget.bookNameEn),
    ]);
    final verses = results[0] as List<Verse>;
    final chapters = results[1] as List<int>;
    final index = chapters.indexOf(_chapter);
    final highlightIndex =
        verses.indexWhere((verse) => verse.verse == widget.highlightVerse);
    if (!mounted) return;
    setState(() {
      _verses = verses;
      _chapters = chapters;
      _currentChapterIndex = index >= 0 ? index : 0;
      _highlightIndex = highlightIndex;
      _revealPending = highlightIndex >= 0;
      _loading = false;
    });
    if (_revealPending) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _revealVerse());
    }
  }

  void _revealVerse() {
    if (!mounted) return;
    final target = _highlightKey.currentContext?.findRenderObject();
    if (target is RenderBox && _scrollController.hasClients) {
      final position = _scrollController.position;
      final viewport = RenderAbstractViewport.of(target);
      final alignment =
          target.size.height >= position.viewportDimension ? 0.0 : 0.18;
      final destination = viewport
          .getOffsetToReveal(target, alignment)
          .offset
          .clamp(position.minScrollExtent, position.maxScrollExtent);

      if (MediaQuery.disableAnimationsOf(context)) {
        position.jumpTo(destination);
      } else {
        // Skip the distant part of the chapter while the reader is hidden,
        // then animate the remaining distance to the selected verse.
        final start = math.max(
          position.minScrollExtent,
          destination - position.viewportDimension * 0.55,
        );
        if (position.pixels != start) position.jumpTo(start);
        if (start != destination) {
          position.animateTo(
            destination,
            duration: const Duration(milliseconds: 360),
            curve: Curves.easeOutCubic,
          );
        }
      }
    }
    setState(() => _revealPending = false);
  }

  /// Swaps the chapter in place. The current one stays on screen until the new
  /// text is ready, then the new text fades in from the top.
  Future<void> _showChapter(int chapter) async {
    if (chapter == _chapter) return;
    final verses = await DatabaseHelper.instance
        .getChapterVerses(widget.bookNameEn, chapter);
    if (!mounted) return;
    setState(() {
      _chapter = chapter;
      _verses = verses;
      _currentChapterIndex = math.max(0, _chapters.indexOf(chapter));
      _highlightIndex = -1;
      _revealPending = false;
    });
  }

  Future<void> _goToChapter() async {
    final chapters =
        await DatabaseHelper.instance.getChapters(widget.bookNameEn);

    if (!mounted) return;

    final picked = await showDialog<int>(
      context: context,
      builder: (ctx) => _ChapterPickerDialog(
        chapters: chapters,
        currentChapter: _chapter,
        bookNameEn: widget.bookNameEn,
        bookNameHr: widget.bookNameHr,
      ),
    );

    if (picked != null && mounted) await _showChapter(picked);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = context.watch<VerseProvider>().currentLanguage == 'hr';
    final bookName = hr ? widget.bookNameHr : widget.bookNameEn;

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
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              '$bookName $_chapter',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 18,
                letterSpacing: 1.5,
                fontWeight: FontWeight.w400,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(Icons.list, color: context.colors.muted),
                onPressed: _goToChapter,
                tooltip: hr ? 'Idi na poglavlje' : 'Go to chapter',
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        // Loading takes a few milliseconds, so the page stays empty for that
        // moment instead of flashing a spinner.
        child: _loading
            ? const SizedBox.shrink()
            : Column(
                children: [
                  Expanded(
                    child: TweenAnimationBuilder<double>(
                      key: ValueKey(_chapter),
                      tween: Tween(begin: 0, end: 1),
                      duration: MediaQuery.disableAnimationsOf(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      builder: (_, opacity, child) =>
                          Opacity(opacity: opacity, child: child),
                      child: _buildVerses(hr ? 'hr' : 'en'),
                    ),
                  ),
                  _buildChapterNav(theme, hr),
                ],
              ),
      ),
    );
  }

  Widget _buildVerses(String language) {
    const padding = EdgeInsets.symmetric(horizontal: 24, vertical: 16);
    Widget verseAt(int index) => _VerseItem(
          key: index == _highlightIndex ? _highlightKey : null,
          verse: _verses[index],
          language: language,
          highlighted: index == _highlightIndex && !_revealPending,
        );

    if (_highlightIndex < 0) {
      return ListView.builder(
        controller: _scrollController,
        padding: padding,
        itemCount: _verses.length,
        itemBuilder: (_, index) => verseAt(index),
      );
    }

    // Lay out this chapter before revealing a search result. Its rows have
    // variable heights, and the selected row can be outside the lazy list.
    return Visibility(
      visible: !_revealPending,
      maintainState: true,
      maintainAnimation: true,
      maintainSize: true,
      child: SingleChildScrollView(
        controller: _scrollController,
        padding: padding,
        child: Column(
          children: List.generate(_verses.length, verseAt),
        ),
      ),
    );
  }

  Widget _buildChapterNav(ThemeData theme, bool hr) {
    final hasPrev = _currentChapterIndex > 0;
    final hasNext = _currentChapterIndex < _chapters.length - 1;
    final prevChapter = hasPrev ? _chapters[_currentChapterIndex - 1] : null;
    final nextChapter = hasNext ? _chapters[_currentChapterIndex + 1] : null;
    final bookName = hr ? widget.bookNameHr : widget.bookNameEn;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: context.colors.line, width: 0.5),
        ),
      ),
      child: Row(
        children: [
          // Previous chapter
          Expanded(
            child: InkWell(
              onTap: hasPrev ? () => _showChapter(prevChapter!) : null,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                color: Colors.transparent,
                child: Column(
                  children: [
                    Text(
                      hr ? 'PREĐAŠNJE' : 'PREVIOUS',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: hasPrev
                            ? context.colors.muted
                            : context.colors.line,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      prevChapter != null ? '$bookName $prevChapter' : '—',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color:
                            hasPrev ? context.colors.ink : context.colors.line,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Divider between buttons
          Container(
            width: 0.5,
            color: context.colors.line,
            height: 48,
          ),
          // Next chapter
          Expanded(
            child: InkWell(
              onTap: hasNext ? () => _showChapter(nextChapter!) : null,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 14),
                color: Colors.transparent,
                child: Column(
                  children: [
                    Text(
                      hr ? 'SLJEDEĆE' : 'NEXT',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: hasNext
                            ? context.colors.muted
                            : context.colors.line,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      nextChapter != null ? '$bookName $nextChapter' : '—',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color:
                            hasNext ? context.colors.ink : context.colors.line,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A single verse row within a chapter reader.
class _VerseItem extends StatelessWidget {
  final Verse verse;
  final String language;
  final bool highlighted;

  const _VerseItem({
    super.key,
    required this.verse,
    required this.language,
    required this.highlighted,
  });

  static final _highlightPulse = TweenSequence<double>([
    TweenSequenceItem(
      tween:
          Tween(begin: 0.0, end: 1.0).chain(CurveTween(curve: Curves.easeOut)),
      weight: 15,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 1.0, end: 0.3)
          .chain(CurveTween(curve: Curves.easeInOut)),
      weight: 20,
    ),
    TweenSequenceItem(
      tween: Tween(begin: 0.3, end: 1.0)
          .chain(CurveTween(curve: Curves.easeInOut)),
      weight: 20,
    ),
    TweenSequenceItem(
      tween:
          Tween(begin: 1.0, end: 0.0).chain(CurveTween(curve: Curves.easeOut)),
      weight: 45,
    ),
  ]);

  BoxDecoration _decoration(BuildContext context, double intensity) {
    final colors = context.colors;
    if (intensity <= 0) {
      return BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: colors.line.withValues(alpha: 0.4),
            width: 0.5,
          ),
        ),
      );
    }

    return BoxDecoration(
      color: colors.surface.withValues(alpha: intensity * 0.5),
      border: Border.all(
        color: colors.ink.withValues(alpha: intensity * 0.6),
        width: 0.5 + intensity * 1.5,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final isFavorite = context.select<FavoritesProvider, bool>(
      (provider) => provider.isFavorite(verse.id),
    );
    final fontSize = context.select<SettingsProvider, double>(
      (settings) => settings.verseFontSize,
    );
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 32,
            child: Text(
              '${verse.verse}',
              style: theme.textTheme.labelMedium?.copyWith(
                color: highlighted ? colors.ink : colors.muted,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              verse.getTextWithFallback(language),
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: fontSize,
                height: 1.7,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              if (!isFavorite) Haptics.select();
              context.read<FavoritesProvider>().toggleFavorite(verse);
            },
            child: Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                size: 14,
                color: isFavorite ? colors.accent : colors.outline,
              ),
            ),
          ),
        ],
      ),
    );

    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (!highlighted || reduceMotion) {
      return DecoratedBox(
        decoration: _decoration(context, highlighted ? 0.65 : 0),
        child: row,
      );
    }

    // Paint the pulse without changing the measured height of the verse.
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1800),
      child: row,
      builder: (context, progress, child) => DecoratedBox(
        decoration: _decoration(context, _highlightPulse.transform(progress)),
        child: child,
      ),
    );
  }
}

/// A dialog that shows all chapters in a grid for quick navigation.
class _ChapterPickerDialog extends StatefulWidget {
  final List<int> chapters;
  final int currentChapter;
  final String bookNameEn;
  final String bookNameHr;

  const _ChapterPickerDialog({
    required this.chapters,
    required this.currentChapter,
    required this.bookNameEn,
    required this.bookNameHr,
  });

  @override
  State<_ChapterPickerDialog> createState() => _ChapterPickerDialogState();
}

class _ChapterPickerDialogState extends State<_ChapterPickerDialog> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = context.watch<VerseProvider>().currentLanguage == 'hr';
    final bookName = hr ? widget.bookNameHr : widget.bookNameEn;

    return AlertDialog(
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      title: Text(
        bookName,
        style: theme.textTheme.labelLarge?.copyWith(
          fontSize: 16,
          letterSpacing: 2.0,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SizedBox(
        width: double.maxFinite,
        child: GridView.builder(
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 6,
            mainAxisSpacing: 6,
            crossAxisSpacing: 6,
            childAspectRatio: 1.0,
          ),
          itemCount: widget.chapters.length,
          itemBuilder: (context, index) {
            final ch = widget.chapters[index];
            final isCurrent = ch == widget.currentChapter;
            return InkWell(
              onTap: () => Navigator.pop(context, ch),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color:
                        isCurrent ? context.colors.ink : context.colors.outline,
                  ),
                  color: isCurrent ? context.colors.ink : null,
                ),
                child: Center(
                  child: Text(
                    '$ch',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: isCurrent ? context.colors.bg : context.colors.ink,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            hr ? 'ODUSTANI' : 'CANCEL',
            style: TextStyle(color: context.colors.ink),
          ),
        ),
      ],
    );
  }
}
