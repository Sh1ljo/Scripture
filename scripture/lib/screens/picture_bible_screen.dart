import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/verse_provider.dart';
import '../services/haptics.dart';
import '../services/picture_bible.dart';
import '../services/picture_bookmark.dart';
import '../theme/app_theme.dart';
import '../widgets/pen_drawing.dart';
import '../widgets/reading_line.dart';
import '../widgets/sketch_border.dart';
import '../widgets/tour_target.dart';
import 'picture_contents_screen.dart';
import 'reader_screen.dart';

/// The Bible in pictures, one page at a time. It opens where the reader stopped.
/// Each drawing makes itself when its page comes up.
class PictureBibleScreen extends StatefulWidget {
  const PictureBibleScreen({super.key});

  @override
  State<PictureBibleScreen> createState() => _PictureBibleScreenState();
}

class _PictureBibleScreenState extends State<PictureBibleScreen> {
  /// Null until the bookmark is known.
  PageController? _pages;
  int _page = 0;

  /// Moves along while the reader turns page by page, so leaving in any way
  /// keeps the place. Looking around in the contents does not move it.
  int _bookmark = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final bookmark = await PictureBookmark.load();
    if (!mounted) return;
    setState(() {
      _page = _bookmark = bookmark.page;
      _pages = PageController(initialPage: _page);
    });
  }

  @override
  void dispose() {
    _pages?.dispose();
    super.dispose();
  }

  void _turned(int page) {
    setState(() => _page = page);
    if (page != _bookmark + 1) return;
    _bookmark = page;
    PictureBookmark.save(page);
  }

  void _go(int page) {
    Haptics.light();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pages?.jumpToPage(page);
    } else {
      _pages?.animateToPage(page,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeInOutCubic);
    }
  }

  Future<void> _leave({required bool finished}) async {
    Haptics.light();
    final navigator = Navigator.of(context);
    if (finished) {
      await PictureBookmark.finish();
    } else {
      await PictureBookmark.save(_page);
    }
    if (mounted) navigator.pop();
  }

  Future<void> _openContents() async {
    final page = await Navigator.of(context).push(
      MaterialPageRoute<int>(
        builder: (_) => PictureContentsScreen(page: _page, bookmark: _bookmark),
      ),
    );
    if (page != null && mounted) _pages?.jumpToPage(page);
  }

  void _openBible(BiblePlace place, bool hr) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ReaderScreen(
          bookNameEn: place.bookEn,
          bookNameHr: place.bookHr,
          chapter: place.chapterIn(hr),
          highlightVerse: place.verseIn(hr),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = context.select<VerseProvider, bool>(
        (verses) => verses.currentLanguage == 'hr');
    final pages = _pages;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: hr ? 'Zatvori' : 'Close',
          icon: Icon(Icons.close, color: colors.ink),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: pages == null
            ? null
            : FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  pictureChapters[_page].title.by(hr),
                  style: theme.textTheme.headlineMedium?.copyWith(
                    fontSize: 20,
                    letterSpacing: .5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
        actions: [
          IconButton(
            tooltip: hr ? 'Sadržaj' : 'Contents',
            icon: Icon(Icons.toc, color: colors.ink),
            onPressed: pages == null ? null : _openContents,
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: TourTarget(
                spot: TourSpot.biblePictures,
                child: pages == null
                    ? const SizedBox.expand()
                    : Stack(
                        children: [
                          PageView.builder(
                            controller: pages,
                            itemCount: pictureSlides.length,
                            onPageChanged: _turned,
                            itemBuilder: (_, i) => _SlidePage(
                              slide: pictureSlides[i],
                              when: pictureChapters[i].when.by(hr),
                              hr: hr,
                              onRead: _openBible,
                            ),
                          ),
                          // Longer texts fade out where they go on.
                          _Fade(colors.bg, top: false, height: 20),
                        ],
                      ),
              ),
            ),
            if (pages != null) _controls(theme, colors, hr),
          ],
        ),
      ),
    );
  }

  Widget _controls(ThemeData theme, AppColors colors, bool hr) {
    final count = pictureSlides.length;
    final last = _page == count - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(child: ReadingLine(_page / (count - 1))),
                const SizedBox(width: 12),
                Text(
                  '${_page + 1} / $count',
                  semanticsLabel: hr
                      ? 'Slika ${_page + 1} od $count'
                      : 'Picture ${_page + 1} of $count',
                  style: theme.textTheme.labelMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              IconButton(
                tooltip: hr ? 'Prethodna slika' : 'Previous picture',
                onPressed: _page == 0 ? null : () => _go(_page - 1),
                icon: const Icon(Icons.arrow_back),
                color: colors.ink,
                disabledColor: colors.outline,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Center(
                  child: FilledButton(
                    onPressed: () => _leave(finished: last),
                    style: FilledButton.styleFrom(
                      shape: SketchBorder(
                        side: BorderSide(color: colors.ink, width: 1.3),
                        seed: 50,
                      ),
                      minimumSize: const Size(180, 48),
                      elevation: 0,
                      backgroundColor: colors.ink,
                      foregroundColor: colors.bg,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(last
                          ? (hr ? 'Završi' : 'Finish')
                          : (hr ? 'Spremi i izađi' : 'Save and exit')),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: hr ? 'Sljedeća slika' : 'Next picture',
                onPressed: last ? null : () => _go(_page + 1),
                icon: const Icon(Icons.arrow_forward),
                color: colors.ink,
                disabledColor: colors.outline,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Lets what lies at one edge of a [Stack] fade into the paper.
class _Fade extends StatelessWidget {
  final Color paper;
  final bool top;
  final double height;

  const _Fade(this.paper, {required this.top, required this.height});

  @override
  Widget build(BuildContext context) => Positioned(
        top: top ? 0 : null,
        bottom: top ? null : 0,
        left: 0,
        right: 0,
        height: height,
        child: IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: top ? Alignment.topCenter : Alignment.bottomCenter,
                end: top ? Alignment.bottomCenter : Alignment.topCenter,
                colors: [paper, paper.withValues(alpha: 0)],
              ),
            ),
          ),
        ),
      );
}

class _SlidePage extends StatelessWidget {
  final PictureSlide slide;
  final String when;
  final bool hr;
  final void Function(BiblePlace place, bool hr) onRead;

  const _SlidePage({
    required this.slide,
    required this.when,
    required this.hr,
    required this.onRead,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return LayoutBuilder(
      builder: (context, space) => SingleChildScrollView(
        child: Column(
          children: [
            // Leaves room for the text, so the quote is usually in sight.
            SizedBox(
              width: math.min(space.maxWidth,
                  space.maxHeight * .45 * slide.drawing.size.aspectRatio),
              child: Stack(
                children: [
                  PenDrawing(slide.drawing),
                  // The light ends softly below the title.
                  _Fade(colors.bg, top: true, height: 36),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 10, 28, 16),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: _words(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _words(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final place = slide.place;
    final reference = Text(
      slide.reference.by(hr),
      style: theme.textTheme.labelMedium?.copyWith(
        color: colors.accent,
        letterSpacing: 1,
        decoration: place == null ? null : TextDecoration.underline,
        decorationColor: colors.accent,
      ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          when,
          style: theme.textTheme.labelMedium?.copyWith(letterSpacing: .6),
        ),
        const SizedBox(height: 4),
        Text(
          slide.title.by(hr),
          style: theme.textTheme.headlineMedium
              ?.copyWith(fontSize: 26, height: 1.15),
        ),
        const SizedBox(height: 10),
        Text(
          slide.text.by(hr),
          style: theme.textTheme.bodyLarge
              ?.copyWith(fontSize: 18, height: 1.4, letterSpacing: .1),
        ),
        const SizedBox(height: 14),
        DecoratedBox(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: colors.accent, width: 2)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  slide.quote.by(hr),
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: 18,
                    height: 1.35,
                    letterSpacing: .1,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                if (place == null)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: reference,
                  )
                else
                  TextButton(
                    onPressed: () => onRead(place, hr),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(48, 48),
                      alignment: Alignment.centerLeft,
                    ),
                    child: reference,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
