import 'package:flutter/material.dart';

import '../database/models/reading_segment.dart';

import '../theme/app_theme.dart';

/// A single tappable reading on the Today screen (OT / NT / Psalm).
///
/// Minimalist motion: a subtle scale-down on press, and a gentle transition of
/// the border + trailing icon when the reading flips to "read".
class ReadingCard extends StatefulWidget {
  final ReadingSegment segment;
  final String language;
  final bool isRead;
  final bool enabled;
  final VoidCallback onTap;

  const ReadingCard({
    super.key,
    required this.segment,
    required this.language,
    required this.isRead,
    required this.enabled,
    required this.onTap,
  });

  @override
  State<ReadingCard> createState() => _ReadingCardState();
}

class _ReadingCardState extends State<ReadingCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final Color accent =
        widget.isRead ? context.colors.accent : context.colors.outline;

    return InkWell(
      onTap: widget.enabled ? widget.onTap : null,
      onHighlightChanged: (v) {
        if (widget.enabled) setState(() => _pressed = v);
      },
      child: AnimatedScale(
        scale:
            _pressed && !MediaQuery.disableAnimationsOf(context) ? 0.97 : 1.0,
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 130),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 300),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(
              color: accent,
              width: widget.isRead ? 1.0 : 0.5,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.segment.title(widget.language).toUpperCase(),
                      style: theme.textTheme.labelSmall?.copyWith(
                        letterSpacing: 3.0,
                        color: context.colors.muted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    // 19 matches the list titles on the Prayers screen.
                    Text(
                      widget.segment.reference(widget.language),
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 19,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              AnimatedSwitcher(
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) => ScaleTransition(
                  scale: animation,
                  child: FadeTransition(opacity: animation, child: child),
                ),
                child: !widget.enabled
                    ? const SizedBox(width: 18, height: 18)
                    : Icon(
                        widget.isRead ? Icons.check : Icons.arrow_forward,
                        key: ValueKey<bool>(widget.isRead),
                        color: accent,
                        size: 18,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
