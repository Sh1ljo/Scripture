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
                    : PageView.builder(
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

/// A picture and its words, always whole on the screen. The picture gets the
/// room that the words leave, and long words are set a little smaller.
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

  static const _side = 24.0, _bottom = 6.0;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return LayoutBuilder(builder: (context, space) {
      final height = space.maxHeight - _bottom;
      // On a screen that lies on its side the words go beside the picture.
      final beside = space.maxWidth > space.maxHeight * 1.25;
      final aspect = slide.drawing.size.aspectRatio;
      final pictureWidth = math.min(
          space.maxWidth * (beside ? .45 : 1), space.maxHeight * aspect);
      final width = math.min(
          520.0, space.maxWidth - 2 * _side - (beside ? pictureWidth : 0));
      final words = _Words.fitting(context, this, width, height, beside);

      final picture = Center(child: PenDrawing(slide.drawing));
      // Only a very large system font still has to be shrunk here.
      final text = FittedBox(
        fit: BoxFit.scaleDown,
        child: SizedBox(width: width, child: words),
      );
      return Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: _bottom),
            child: beside
                ? Row(
                    children: [
                      SizedBox(width: pictureWidth, child: picture),
                      Expanded(child: Center(child: text)),
                    ],
                  )
                : Column(
                    children: [
                      Expanded(child: picture),
                      const SizedBox(height: 6),
                      ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: height * .78),
                        child: text,
                      ),
                    ],
                  ),
          ),
          // The light ends softly below the title.
          Positioned(
            top: 0,
            left: 0,
            width: beside ? pictureWidth : space.maxWidth,
            height: 36,
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [colors.bg, colors.bg.withValues(alpha: 0)],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    });
  }
}

/// The words of a page, with all letters and gaps multiplied by [scale].
class _Words extends StatelessWidget {
  final _SlidePage page;
  final double scale;

  const _Words(this.page, this.scale);

  /// The rule beside the quote and the gap after it.
  static const _indent = 16.0;

  /// The largest words that leave enough room for the picture.
  factory _Words.fitting(BuildContext context, _SlidePage page, double width,
      double height, bool beside) {
    const steps = 25;
    // From .5 to 1. The picture gives way before the letters get really small.
    var best = 0, tooLarge = steps + 1;
    while (tooLarge - best > 1) {
      final step = (best + tooLarge) ~/ 2;
      final words = _Words(page, .5 + step * .02);
      final picture = beside ? 0.0 : (words.scale > .87 ? .36 : .24);
      if (words._height(context, width) <= height * (1 - picture)) {
        best = step;
      } else {
        tooLarge = step;
      }
    }
    return _Words(page, .5 + best * .02);
  }

  double _height(BuildContext context, double width) {
    final styles = _Styles(context, scale, page.slide.place != null);
    final slide = page.slide;
    final hr = page.hr;
    double of(String text, TextStyle? style, double width) {
      final painter = TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: Directionality.of(context),
        textScaler: MediaQuery.textScalerOf(context),
      )..layout(maxWidth: width);
      final height = painter.height;
      painter.dispose();
      return height;
    }

    return of(page.when, styles.when, width) +
        of(slide.title.by(hr), styles.title, width) +
        of(slide.text.by(hr), styles.text, width) +
        of(slide.quote.by(hr), styles.quote, width - _indent) +
        of(slide.reference.by(hr), styles.reference, width - _indent) +
        (3 + 8 + 12 + 8) * scale;
  }

  @override
  Widget build(BuildContext context) {
    final slide = page.slide;
    final place = slide.place;
    final hr = page.hr;
    final styles = _Styles(context, scale, place != null);
    final quote = Container(
      decoration: BoxDecoration(
        border: Border(
            left: BorderSide(color: context.colors.accent, width: 2)),
      ),
      padding: const EdgeInsets.only(left: _indent - 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(slide.quote.by(hr), style: styles.quote),
          SizedBox(height: 8 * scale),
          Text(slide.reference.by(hr), style: styles.reference),
        ],
      ),
    );
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(page.when, style: styles.when),
        SizedBox(height: 3 * scale),
        Text(slide.title.by(hr), style: styles.title),
        SizedBox(height: 8 * scale),
        Text(slide.text.by(hr), style: styles.text),
        SizedBox(height: 12 * scale),
        if (place == null)
          quote
        else
          // The whole quote opens the Bible, not only the small reference.
          Semantics(
            button: true,
            child: InkWell(onTap: () => page.onRead(place, hr), child: quote),
          ),
      ],
    );
  }
}

class _Styles {
  final TextStyle? when, title, text, quote, reference;

  factory _Styles(BuildContext context, double scale, bool opens) {
    final theme = Theme.of(context).textTheme;
    final accent = context.colors.accent;
    return _Styles._(
      when: theme.labelMedium
          ?.copyWith(fontSize: 12 * scale, letterSpacing: .6),
      title: theme.headlineMedium?.copyWith(fontSize: 25 * scale, height: 1.15),
      text: theme.bodyLarge
          ?.copyWith(fontSize: 18 * scale, height: 1.38, letterSpacing: .1),
      quote: theme.bodyLarge?.copyWith(
        fontSize: 18 * scale,
        height: 1.32,
        letterSpacing: .1,
        fontStyle: FontStyle.italic,
      ),
      reference: theme.labelMedium?.copyWith(
        fontSize: 12.5 * scale,
        color: accent,
        letterSpacing: 1,
        decoration: opens ? TextDecoration.underline : null,
        decorationColor: accent,
      ),
    );
  }

  const _Styles._({
    required this.when,
    required this.title,
    required this.text,
    required this.quote,
    required this.reference,
  });
}
