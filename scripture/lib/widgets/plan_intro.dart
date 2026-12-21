import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The preview header on the Today screen before the plan is started. Sized
/// to match the active plan's header (title 22) and the app's other screens,
/// so the whole preview fits on one screen without scrolling.
class PlanIntro extends StatelessWidget {
  final bool hr;
  const PlanIntro({super.key, required this.hr});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
        padding: const EdgeInsets.only(top: 4, bottom: 4),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(hr ? 'Biblija u godinu dana' : 'The Bible in a year',
              style: theme.textTheme.headlineLarge?.copyWith(fontSize: 22)),
          const SizedBox(height: 8),
          Text(
              hr
                  ? 'Svaki dan čitaš odlomak iz Starog zavjeta, odlomak iz Novog zavjeta i jedan psalam.'
                  : 'Each day, read a passage from the Old Testament, a passage from the New Testament, and a psalm.',
              style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: 16, color: context.colors.muted, height: 1.45)),
        ]));
  }
}
