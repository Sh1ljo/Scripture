import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/verse_provider.dart';
import '../services/picture_bible.dart';
import '../theme/app_theme.dart';

/// All chapters of the picture Bible and their pages. Closes with the page that
/// was tapped, as an index in [pictureSlides].
class PictureContentsScreen extends StatefulWidget {
  /// The open page and the bookmarked one.
  final int page, bookmark;

  const PictureContentsScreen({
    super.key,
    required this.page,
    required this.bookmark,
  });

  @override
  State<PictureContentsScreen> createState() => _PictureContentsScreenState();
}

class _PictureContentsScreenState extends State<PictureContentsScreen> {
  final _openChapter = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final chapter = _openChapter.currentContext;
      if (chapter != null) Scrollable.ensureVisible(chapter, alignment: .1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = context.select<VerseProvider, bool>(
        (verses) => verses.currentLanguage == 'hr');

    final rows = <Widget>[];
    var first = 0;
    Testament? testament;
    for (final chapter in pictureBible) {
      if (chapter.testament != testament) {
        testament = chapter.testament;
        rows.add(_heading(theme, colors, testament, hr));
      }
      rows.add(_chapter(theme, colors, chapter, first, hr));
      first += chapter.slides.length;
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: hr ? 'Natrag' : 'Back',
          icon: Icon(Icons.arrow_back, color: colors.ink),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          hr ? 'Sadržaj' : 'Contents',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            letterSpacing: .5,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: rows,
          ),
        ),
      ),
    );
  }

  Widget _heading(
      ThemeData theme, AppColors colors, Testament? testament, bool hr) {
    final old = testament == Testament.old;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
      child: Text(
        old
            ? (hr ? 'STARI ZAVJET' : 'OLD TESTAMENT')
            : (hr ? 'NOVI ZAVJET' : 'NEW TESTAMENT'),
        style: theme.textTheme.labelSmall
            ?.copyWith(letterSpacing: 3, color: colors.muted),
      ),
    );
  }

  Widget _chapter(ThemeData theme, AppColors colors, PictureChapter chapter,
      int first, bool hr) {
    final open = widget.page >= first &&
        widget.page < first + chapter.slides.length;
    return ExpansionTile(
      key: open ? _openChapter : null,
      initiallyExpanded: open,
      tilePadding: const EdgeInsets.symmetric(horizontal: 24),
      childrenPadding: const EdgeInsets.only(bottom: 12),
      shape: Border(bottom: BorderSide(color: colors.line, width: .5)),
      collapsedShape: Border(bottom: BorderSide(color: colors.line, width: .5)),
      iconColor: colors.accent,
      collapsedIconColor: colors.muted,
      title: Text(
        chapter.title.by(hr),
        style: theme.textTheme.headlineMedium
            ?.copyWith(fontSize: 20, fontWeight: FontWeight.w400),
      ),
      subtitle: Text(chapter.when.by(hr), style: theme.textTheme.labelMedium),
      children: [
        for (final (i, slide) in chapter.slides.indexed)
          _slide(theme, colors, slide, first + i, hr),
      ],
    );
  }

  Widget _slide(ThemeData theme, AppColors colors, PictureSlide slide,
      int page, bool hr) {
    final open = page == widget.page;
    return InkWell(
      onTap: () => Navigator.pop(context, page),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
        child: Row(
          children: [
            SizedBox(
              width: 40,
              child: Text('${page + 1}', style: theme.textTheme.labelMedium),
            ),
            Expanded(
              child: Text(
                slide.title.by(hr),
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: 18,
                  height: 1.3,
                  color: open ? colors.accent : null,
                ),
              ),
            ),
            if (page == widget.bookmark)
              Icon(Icons.bookmark,
                  size: 18,
                  color: colors.accent,
                  semanticLabel: hr ? 'Ovdje si stao' : 'You stopped here'),
          ],
        ),
      ),
    );
  }
}
