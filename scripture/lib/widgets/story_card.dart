import 'package:flutter/material.dart';
import '../services/bible_stories.dart';
import '../theme/app_theme.dart';
import 'pen_drawing.dart';
import 'sketch_border.dart';

/// One drawn story in the list: a picture from it, its name and its place in
/// the Bible.
class StoryCard extends StatelessWidget {
  final BibleStory story;
  final bool hr;

  /// Neighbouring cards get different outlines.
  final int seed;
  final VoidCallback onTap;

  const StoryCard({
    super.key,
    required this.story,
    required this.hr,
    required this.seed,
    required this.onTap,
  });

  static const _width = 196.0;

  /// The height of a card at the reader's font size, for a list that has to
  /// know it before it builds the cards.
  static double heightOf(BuildContext context) {
    final text = MediaQuery.textScalerOf(context);
    final picture = (_width - 20) / bibleStories.first.cover.size.aspectRatio;
    return picture + 35 + (text.scale(19) + text.scale(12)) * 1.4;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    return SizedBox(
      width: _width,
      child: Material(
        color: colors.bg,
        shape: SketchBorder(
          side: BorderSide(color: colors.ink.withValues(alpha: .75), width: 1.2),
          seed: seed,
          shadow: true,
        ),
        // Keeps the light in the picture inside the card.
        child: ClipRect(
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  PenDrawing(story.cover, drawn: true),
                  const SizedBox(height: 10),
                  Text(
                    story.title.by(hr),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.headlineMedium?.copyWith(fontSize: 19),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    story.source.by(hr),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
