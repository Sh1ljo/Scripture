import 'package:flutter/material.dart';
import '../screens/picture_bible_screen.dart';
import '../services/picture_bible.dart';
import '../services/picture_bookmark.dart';
import '../theme/app_theme.dart';
import 'fade_page_route.dart';
import 'pen_drawing.dart';
import 'reading_line.dart';
import 'sketch_border.dart';

/// The way into the picture Bible. It shows the page where the reader stopped.
class PictureBibleCard extends StatefulWidget {
  final bool hr;

  const PictureBibleCard({super.key, required this.hr});

  @override
  State<PictureBibleCard> createState() => _PictureBibleCardState();
}

class _PictureBibleCardState extends State<PictureBibleCard> {
  PictureBookmark _bookmark = const PictureBookmark(0);

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final bookmark = await PictureBookmark.load();
    if (mounted) setState(() => _bookmark = bookmark);
  }

  Future<void> _open() async {
    FocusManager.instance.primaryFocus?.unfocus();
    await Navigator.of(context).push(
        FadePageRoute<void>(builder: (_) => const PictureBibleScreen()));
    FocusManager.instance.primaryFocus?.unfocus();
    await _load();
  }

  String _about(PictureSlide slide) {
    final hr = widget.hr;
    if (_bookmark.page > 0) return slide.title.by(hr);
    if (_bookmark.finished) {
      return hr
          ? 'Stigao si do kraja. Kreni ispočetka.'
          : 'You reached the end. Begin again.';
    }
    return hr
        ? 'Od stvaranja svijeta do Otkrivenja, u slikama.'
        : 'From the creation to Revelation, in pictures.';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = widget.hr;
    final page = _bookmark.page;
    final slide = pictureSlides[page];
    return Material(
      color: colors.bg,
      shape: SketchBorder(
        side: BorderSide(color: colors.ink.withValues(alpha: .75), width: 1.2),
        seed: 4,
        shadow: true,
      ),
      // Keeps the light in the picture inside the card.
      child: ClipRect(
        child: InkWell(
          onTap: _open,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 12, 16, 12),
            child: Row(
              children: [
                Expanded(
                  flex: 9,
                  child: PenDrawing(slide.drawing,
                      key: ValueKey(slide.id), drawn: true),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 10,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hr ? 'Ilustrirana Biblija' : 'The Bible in Pictures',
                        style: theme.textTheme.headlineMedium
                            ?.copyWith(fontSize: 23, height: 1.1),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _about(slide),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodyLarge
                            ?.copyWith(fontSize: 16, height: 1.3),
                      ),
                      const SizedBox(height: 10),
                      ReadingLine(page / (pictureSlides.length - 1)),
                      const SizedBox(height: 8),
                      Text(
                        page > 0
                            ? '${hr ? 'NASTAVI' : 'CONTINUE'} · ${page + 1}/${pictureSlides.length}'
                            : (hr ? 'ZAPOČNI' : 'BEGIN'),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: colors.accent,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
