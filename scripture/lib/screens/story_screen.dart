import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/verse_provider.dart';
import '../services/bible_stories.dart';
import '../services/haptics.dart';
import '../theme/app_theme.dart';
import '../widgets/pen_drawing.dart';
import '../widgets/sketch_border.dart';
import '../widgets/tour_target.dart';
import 'reader_screen.dart';

/// Tells a story one drawing at a time. Each drawing makes itself when its page
/// comes up.
class StoryScreen extends StatefulWidget {
  final BibleStory story;

  const StoryScreen({super.key, required this.story});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  final _pages = PageController();
  int _page = 0;

  List<StoryScene> get _scenes => widget.story.scenes;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int page) {
    Haptics.light();
    if (page >= _scenes.length) {
      Navigator.pop(context);
    } else if (MediaQuery.disableAnimationsOf(context)) {
      _pages.jumpToPage(page);
    } else {
      _pages.animateToPage(page,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeInOutCubic);
    }
  }

  void _openBible(StoryScene scene) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ReaderScreen(
          bookNameEn: scene.book.en,
          bookNameHr: scene.book.hr,
          chapter: scene.chapter,
          highlightVerse: scene.verse,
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

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: hr ? 'Zatvori' : 'Close',
          icon: Icon(Icons.close, color: colors.ink),
          onPressed: () => Navigator.pop(context),
        ),
        centerTitle: true,
        title: Text(
          widget.story.title.by(hr),
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 20,
            letterSpacing: 1,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: TourTarget(
                spot: TourSpot.storyPictures,
                child: PageView.builder(
                  controller: _pages,
                  itemCount: _scenes.length,
                  onPageChanged: (page) => setState(() => _page = page),
                  itemBuilder: (_, i) => _ScenePage(
                    scene: _scenes[i],
                    hr: hr,
                    onRead: () => _openBible(_scenes[i]),
                  ),
                ),
              ),
            ),
            _controls(theme, colors, hr),
          ],
        ),
      ),
    );
  }

  Widget _controls(ThemeData theme, AppColors colors, bool hr) {
    final last = _page == _scenes.length - 1;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 24, 16),
      child: Row(
        children: [
          IconButton(
            tooltip: hr ? 'Prethodna slika' : 'Previous picture',
            onPressed: _page == 0 ? null : () => _go(_page - 1),
            icon: const Icon(Icons.arrow_back),
            color: colors.ink,
            disabledColor: colors.outline,
          ),
          Expanded(
            child: Semantics(
              label: hr
                  ? 'Slika ${_page + 1} od ${_scenes.length}'
                  : 'Picture ${_page + 1} of ${_scenes.length}',
              child: Center(
                child: CustomPaint(
                  size: Size(_scenes.length * 18.0, 18),
                  painter: _BeadsPainter(_page, _scenes.length, colors),
                ),
              ),
            ),
          ),
          FilledButton(
            onPressed: () => _go(_page + 1),
            style: FilledButton.styleFrom(
              shape: SketchBorder(
                side: BorderSide(color: colors.ink, width: 1.3),
                seed: 50,
              ),
              minimumSize: const Size(96, 48),
              elevation: 0,
              backgroundColor: colors.ink,
              foregroundColor: colors.bg,
            ),
            child: Text(
              last ? (hr ? 'Završi' : 'Finish') : (hr ? 'Dalje' : 'Next'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScenePage extends StatelessWidget {
  final StoryScene scene;
  final bool hr;
  final VoidCallback onRead;

  const _ScenePage({
    required this.scene,
    required this.hr,
    required this.onRead,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    return LayoutBuilder(
      builder: (context, space) => SingleChildScrollView(
        child: Column(
          children: [
            // Leaves room for the text on a short screen.
            SizedBox(
              width: math.min(space.maxWidth,
                  space.maxHeight * .6 * scene.drawing.size.aspectRatio),
              child: Stack(
                children: [
                  PenDrawing(scene.drawing),
                  // The light ends softly below the title.
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: 36,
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
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 20, 32, 8),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Column(
                  children: [
                    Text(
                      scene.text.by(hr),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(fontSize: 20, height: 1.5),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: onRead,
                      child: Text(
                        scene.reference(hr),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.accent,
                          letterSpacing: 1,
                          decoration: TextDecoration.underline,
                          decorationColor: colors.accent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A row of small beads, one for each picture. Those already seen are filled.
class _BeadsPainter extends CustomPainter {
  final int page, count;
  final AppColors colors;

  _BeadsPainter(this.page, this.count, this.colors);

  @override
  void paint(Canvas canvas, Size size) {
    final pen = HandPen(canvas, colors);
    final step = size.width / count;
    for (var i = 0; i < count; i++) {
      final bead = HandPen.circle(
          Offset(step * (i + .5), size.height / 2), i == page ? 4.6 : 3.4, i + 2);
      final seen = i <= page;
      if (seen) pen.fill(bead, colors.accent.withValues(alpha: .35));
      pen.line(bead,
          width: 1.1,
          alpha: seen ? .95 : .5,
          accent: seen,
          single: true,
          seed: i + 2);
    }
  }

  @override
  bool shouldRepaint(_BeadsPainter old) =>
      old.page != page || old.count != count || old.colors != colors;
}
