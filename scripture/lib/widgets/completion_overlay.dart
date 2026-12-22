import 'dart:async';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'completion_art.dart';

Widget _fadeRoute(BuildContext context, Animation<double> animation,
        Animation<double> _, Widget child) =>
    FadeTransition(
        opacity: animation.drive(CurveTween(curve: Curves.easeInOut)),
        child: child);

Future<void> showCompletionOverlay(BuildContext context,
    {String? novenaTitle, int dayCount = 9, int? freshDay}) {
  final finale = novenaTitle != null;
  final duration = Duration(milliseconds: finale ? 1630 : 950);
  final reduced = MediaQuery.disableAnimationsOf(context);
  final transition = Duration(milliseconds: reduced ? 0 : 240);
  return Navigator.of(context).push<void>(PageRouteBuilder<void>(
    opaque: finale,
    barrierColor: finale ? null : Colors.black26,
    transitionDuration: transition,
    reverseTransitionDuration: transition,
    pageBuilder: (context, _, __) => _CompletionMoment(
        title: novenaTitle,
        duration: duration,
        dayCount: dayCount,
        freshDay: freshDay),
    transitionsBuilder: _fadeRoute,
  ));
}

Future<void> showNovenaStartOverlay(
  BuildContext context, {
  required bool hr,
  required int dayCount,
}) async {
  if (MediaQuery.disableAnimationsOf(context)) return;

  await _showNovenaMoment(
    context,
    _NovenaMoment(
      title: hr ? 'Dan 1' : 'Day 1',
      duration: const Duration(milliseconds: 640),
      motif: CompletionMotif.beadsEntrance,
      dayCount: dayCount,
    ),
    transition: const Duration(milliseconds: 220),
  );
}

/// One finished day of a novena: the bead ring gains its next bead, centred
/// on a clean page for a moment, then steps aside.
Future<void> showNovenaDayOverlay(
  BuildContext context, {
  required String title,
  required String subtitle,
  required int dayCount,
  required Set<int> completed,
  required int freshDay,
}) {
  const duration = Duration(milliseconds: 1100);
  final reduced = MediaQuery.disableAnimationsOf(context);
  final transition = Duration(milliseconds: reduced ? 0 : 240);
  return _showNovenaMoment(
    context,
    _NovenaMoment(
      title: title,
      subtitle: subtitle,
      duration: duration,
      hold: const Duration(milliseconds: 220),
      dayCount: dayCount,
      completed: completed,
      freshDay: freshDay,
    ),
    transition: transition,
  );
}

Future<void> _showNovenaMoment(
  BuildContext context,
  _NovenaMoment moment, {
  required Duration transition,
}) {
  return Navigator.of(context).push<void>(PageRouteBuilder<void>(
    // Not opaque: the page below keeps its state and scroll position, while
    // the moment paints its own page over it.
    opaque: false,
    transitionDuration: transition,
    reverseTransitionDuration: transition,
    pageBuilder: (context, _, __) => moment,
    transitionsBuilder: _fadeRoute,
  ));
}

class _NovenaMoment extends StatefulWidget {
  final String title;
  final String? subtitle;
  final Duration duration, hold;
  final CompletionMotif motif;
  final int dayCount;
  final Set<int> completed;
  final int? freshDay;

  const _NovenaMoment({
    required this.title,
    required this.duration,
    required this.dayCount,
    this.subtitle,
    this.hold = Duration.zero,
    this.motif = CompletionMotif.beads,
    this.completed = const {},
    this.freshDay,
  });

  @override
  State<_NovenaMoment> createState() => _NovenaMomentState();
}

class _NovenaMomentState extends State<_NovenaMoment> {
  late final Timer timer;
  bool closing = false;

  @override
  void initState() {
    super.initState();
    timer = Timer(widget.duration + widget.hold, dismiss);
  }

  void dismiss() {
    if (closing || ModalRoute.of(context)?.isCurrent != true) return;
    closing = true;
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    return Material(
      type: MaterialType.transparency,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: dismiss,
        child: ColoredBox(
          color: colors.bg,
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  CompletionArt(
                      motif: widget.motif,
                      duration: widget.duration,
                      dayCount: widget.dayCount,
                      freshDay: widget.freshDay,
                      completed: widget.completed,
                      width: 220),
                  const SizedBox(height: 20),
                  Text(widget.title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w400)),
                  if (widget.subtitle case final subtitle?) ...[
                    const SizedBox(height: 10),
                    Text(subtitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelMedium?.copyWith(
                          letterSpacing: 1.5,
                          color: colors.muted,
                        )),
                  ],
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CompletionMoment extends StatefulWidget {
  final String? title;
  final Duration duration;
  final int dayCount;
  final int? freshDay;
  const _CompletionMoment(
      {this.title,
      required this.duration,
      required this.dayCount,
      this.freshDay});
  @override
  State<_CompletionMoment> createState() => _CompletionMomentState();
}

class _CompletionMomentState extends State<_CompletionMoment> {
  late final Timer timer;
  bool closing = false;
  @override
  void initState() {
    super.initState();
    timer = Timer(widget.duration + const Duration(milliseconds: 180), dismiss);
  }

  void dismiss() {
    if (closing || ModalRoute.of(context)?.isCurrent != true) return;
    closing = true;
    Navigator.of(context).pop();
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final finale = widget.title != null;
    final content = Padding(
      padding: const EdgeInsets.fromLTRB(28, 18, 28, 24),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        CompletionArt(
            motif: finale ? CompletionMotif.cross : CompletionMotif.candle,
            duration: widget.duration,
            dayCount: widget.dayCount,
            freshDay: widget.freshDay,
            width: finale ? 156 : 92),
        const SizedBox(height: 10),
        Text(widget.title ?? 'Amen.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium),
      ]),
    );
    return Material(
        type: MaterialType.transparency,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: dismiss,
          child: Container(
            alignment: finale ? Alignment.center : Alignment.bottomCenter,
            color: finale ? context.colors.bg : Colors.transparent,
            child: Container(
                width: double.infinity,
                color: context.colors.bg,
                child: SafeArea(
                    top: finale, child: SingleChildScrollView(child: content))),
          ),
        ));
  }
}
