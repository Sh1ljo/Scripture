import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/reading_plan_provider.dart';
import '../theme/app_theme.dart';

/// Asks before throwing plan progress away. Returns true when confirmed.
///
/// Starting over only touches the reading plan: saved verses, settings and the
/// Bible itself are kept, so this is a much smaller decision than the full app
/// reset in settings.
Future<bool> confirmRestartPlan(BuildContext context,
    {required bool hr}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      title: Text(
        hr ? 'POČNI PLAN IZNOVA?' : 'START THE PLAN OVER?',
        style: TextStyle(color: context.colors.ink, letterSpacing: 1.0),
      ),
      content: Text(
        hr
            ? 'Vraćaš se na dan 1. Napredak i niz se brišu, ali spremljeni stihovi i postavke ostaju.'
            : 'You go back to day 1. Progress and your streak are cleared; saved verses and settings stay.',
        style: TextStyle(color: context.colors.muted, height: 1.4),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(
            hr ? 'ODUSTANI' : 'CANCEL',
            style: TextStyle(color: context.colors.ink),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(
            hr ? 'IZNOVA' : 'START OVER',
            style: TextStyle(color: context.colors.danger),
          ),
        ),
      ],
    ),
  );
  return result ?? false;
}

/// Confirms the plan restart, performs it and reports the new state.
Future<void> showRestartPlanFlow(BuildContext context,
    {required bool hr}) async {
  final confirmed = await confirmRestartPlan(context, hr: hr);
  if (!confirmed || !context.mounted) return;

  final plan = context.read<ReadingPlanProvider>();
  await plan.restartPlan();
  if (!context.mounted) return;

  showPlanRestartedSnackBar(context, hr: hr);
}

/// The same explanation the intro page gives, for a reader who has already
/// started the plan and wants to remember how it works.
Future<void> showPlanAbout(BuildContext context, {required bool hr}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final theme = Theme.of(ctx);
      final rows = <List<String>>[
        [
          hr ? 'Tri čitanja dnevno' : 'Three readings a day',
          hr
              ? 'Stari zavjet, Novi zavjet i jedan psalam.'
              : 'Old Testament, New Testament and a Psalm.',
        ],
        [
          hr ? 'Dan po dan' : 'One day at a time',
          hr
              ? 'Sljedeći dan se otvara kad završiš prethodni.'
              : 'The next day opens once you finish the one before it.',
        ],
        [
          hr ? 'Pauza ne briše napredak' : 'A pause costs nothing',
          hr
              ? 'Propustiš dan? Otvoreni dani te čekaju i možeš ih nadoknaditi.'
              : 'Miss a day? It stays open, so you can catch up any time.',
        ],
      ];

      return AlertDialog(
        backgroundColor: ctx.colors.surface,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        title: Text(
          hr ? 'BIBLIJA U GODINU DANA' : 'THE BIBLE IN A YEAR',
          style: theme.textTheme.labelLarge?.copyWith(
            color: ctx.colors.ink,
            letterSpacing: 2.0,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      row[0],
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: ctx.colors.ink,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      row[1],
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: ctx.colors.muted,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              hr ? 'ZATVORI' : 'CLOSE',
              style: TextStyle(color: ctx.colors.ink),
            ),
          ),
        ],
      );
    },
  );
}

/// A short confirmation that the plan is back at day 1.
void showPlanRestartedSnackBar(BuildContext context, {required bool hr}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          hr ? 'Plan je ponovno pokrenut — dan 1.' : 'Plan restarted — day 1.',
          style: TextStyle(color: context.colors.bg),
        ),
        backgroundColor: context.colors.ink,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      ),
    );
}
