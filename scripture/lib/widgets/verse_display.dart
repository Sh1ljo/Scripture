import 'package:flutter/material.dart';
import '../database/models/verse.dart';
import '../theme/app_theme.dart';

class VerseDisplay extends StatelessWidget {
  final Verse verse;
  final String language;

  /// Optional small caption shown above the verse (e.g. "VERSE OF THE DAY").
  final String? caption;
  final String? greeting;

  /// Font size for the verse text. Defaults to 22 to match the theme default.
  final double fontSize;

  const VerseDisplay({
    super.key,
    required this.verse,
    required this.language,
    this.caption,
    this.greeting,
    this.fontSize = 22.0,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AnimatedSwitcher(
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 420),
      reverseDuration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 140),
      // The old verse is gone before the new one appears, so the two texts are
      // never readable on top of each other.
      switchInCurve: const Interval(0.3, 1, curve: Curves.easeOut),
      switchOutCurve: Curves.easeInCubic,
      child: Container(
        // A new verse or a language switch triggers the transition.
        key: ValueKey('${verse.id}-$language'),
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Optional caption (e.g. "VERSE OF THE DAY")
              if (caption != null) ...[
                Text(
                  caption!.toUpperCase(),
                  style: theme.textTheme.labelSmall?.copyWith(
                    letterSpacing: 3.0,
                    color: context.colors.muted,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: greeting == null ? 24 : 8),
              ],
              if (greeting != null) ...[
                Text(
                  greeting!,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: context.colors.muted,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 22),
              ],
              // Verse Text
              Text(
                verse.getDisplayText(language),
                style: theme.textTheme.bodyLarge?.copyWith(fontSize: fontSize),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32.0), // stack-md

              // Reference: —— JOHN 3:16 ——
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 32.0,
                    height: 1,
                    color: context.colors.accent,
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(
                      verse.getReference(language).toUpperCase(),
                      style: theme.textTheme.labelMedium?.copyWith(
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                  Container(
                    width: 32.0,
                    height: 1,
                    color: context.colors.accent,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
