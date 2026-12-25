import 'package:flutter/material.dart';
import '../services/haptics.dart';
import '../theme/app_theme.dart';
import 'tour_target.dart';

class BottomControls extends StatefulWidget {
  final String currentLanguage;
  final bool isFavorite;
  final VoidCallback onLanguageToggle;
  final VoidCallback onFavoriteToggle;
  final VoidCallback onShareTap;
  final VoidCallback onNextVerse;

  const BottomControls({
    super.key,
    required this.currentLanguage,
    required this.isFavorite,
    required this.onLanguageToggle,
    required this.onFavoriteToggle,
    required this.onShareTap,
    required this.onNextVerse,
  });

  @override
  State<BottomControls> createState() => _BottomControlsState();
}

class _BottomControlsState extends State<BottomControls>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse;
  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.15)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 40),
    TweenSequenceItem(
        tween: Tween(begin: 1.15, end: 1.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 60),
  ]).animate(_pulse);

  @override
  void initState() {
    super.initState();
    // Not lazily: with animations off, dispose would be the first to use it.
    _pulse = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 260));
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.only(bottom: 32.0, top: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Language Button (EN | HR)
          TourTarget(
            spot: TourSpot.language,
            child: TextButton(
              onPressed: widget.onLanguageToggle,
              style: TextButton.styleFrom(
                foregroundColor: context.colors.muted,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              child: Text(
                'EN | HR',
                style: theme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2.0,
                  // Highlight active language style if desired, or keep it clean
                  color: context.colors.muted,
                ),
              ),
            ),
          ),

          // Favorite Button (♡ / ♥)
          TourTarget(
            spot: TourSpot.heart,
            child: IconButton(
              onPressed: () {
                // Buzz only when liking (not when un-liking).
                if (!widget.isFavorite) {
                  Haptics.select();
                  if (!MediaQuery.disableAnimationsOf(context)) {
                    _pulse.forward(from: 0);
                  }
                }
                widget.onFavoriteToggle();
              },
              padding: const EdgeInsets.all(12),
              icon: ScaleTransition(
                  scale: MediaQuery.disableAnimationsOf(context)
                      ? const AlwaysStoppedAnimation(1.0)
                      : _scale,
                  child: Icon(
                    widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                    color: widget.isFavorite
                        ? context.colors.accent
                        : context.colors.muted,
                    size: 24,
                  )),
            ),
          ),

          // Share Button
          TourTarget(
            spot: TourSpot.share,
            child: IconButton(
              onPressed: widget.onShareTap,
              padding: const EdgeInsets.all(12),
              icon: Icon(
                Icons.ios_share,
                color: context.colors.muted,
                size: 24,
              ),
            ),
          ),

          // Next Button (next →)
          TourTarget(
            spot: TourSpot.nextVerse,
            child: TextButton(
              onPressed: widget.onNextVerse,
              style: TextButton.styleFrom(
                foregroundColor: context.colors.ink,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'next',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: context.colors.ink,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.arrow_forward,
                    color: context.colors.ink,
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
