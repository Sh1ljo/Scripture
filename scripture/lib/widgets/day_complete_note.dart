import 'dart:async';
import 'package:flutter/material.dart';
import 'completion_art.dart';

/// The celebration that sits above the day's readings once all three are read:
/// the book draws itself, rests for a moment, then fades away so the readings
/// keep the room. Tapping it ends the moment early.
class DayCompleteNote extends StatefulWidget {
  final bool animate, hr;
  const DayCompleteNote({super.key, required this.hr, required this.animate});

  @override
  State<DayCompleteNote> createState() => _DayCompleteNoteState();
}

class _DayCompleteNoteState extends State<DayCompleteNote> {
  /// How long the book takes to draw itself.
  static const _draw = Duration(milliseconds: 1400);

  /// How long the finished note rests before it starts to leave.
  static const _rest = Duration(milliseconds: 900);

  /// The fade out, and the collapse that follows it.
  static const _fade = Duration(milliseconds: 420);

  Timer? _timer;
  bool _leaving = false, _gone = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A day finished earlier shows the drawn book at once, and with motion off
    // nothing is drawn at all, so only a fresh reading is worth watching.
    final draw = widget.animate && !MediaQuery.disableAnimationsOf(context);
    _timer ??= Timer(draw ? _draw + _rest : _rest, _leave);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _leave() {
    _timer?.cancel();
    if (_leaving || _gone || !mounted) return;
    setState(() => _leaving = true);
  }

  @override
  Widget build(BuildContext context) {
    final fade =
        MediaQuery.disableAnimationsOf(context) ? Duration.zero : _fade;

    return AnimatedSize(
      duration: fade,
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: AnimatedOpacity(
        opacity: _leaving ? 0 : 1,
        duration: fade,
        curve: Curves.easeInCubic,
        // Once the note is invisible its space closes, so the cards below
        // settle back up instead of leaving a gap.
        onEnd: () {
          if (_leaving && !_gone) setState(() => _gone = true);
        },
        child: _gone
            ? const SizedBox(width: double.infinity, height: 0)
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _leave,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Column(children: [
                    CompletionArt(
                        motif: CompletionMotif.book,
                        duration: _draw,
                        animate: widget.animate,
                        width: 96),
                    const SizedBox(height: 8),
                    Text(
                        widget.hr
                            ? 'Današnja čitanja su završena.'
                            : 'The day’s readings are complete.',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontSize: 18)),
                  ]),
                ),
              ),
      ),
    );
  }
}
