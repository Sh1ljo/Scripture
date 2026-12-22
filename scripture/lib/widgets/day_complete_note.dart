import 'dart:async';
import 'package:flutter/material.dart';
import 'completion_art.dart';

/// The celebration that sits above the day's readings once all three are read:
/// room opens for it, the book draws itself, rests for a moment, then fades away
/// so the readings keep the room. Tapping it ends the moment early.
class DayCompleteNote extends StatefulWidget {
  final bool animate, hr;
  const DayCompleteNote({super.key, required this.hr, required this.animate});

  @override
  State<DayCompleteNote> createState() => _DayCompleteNoteState();
}

class _DayCompleteNoteState extends State<DayCompleteNote>
    with SingleTickerProviderStateMixin {
  /// How long the book takes to draw itself.
  static const _draw = Duration(milliseconds: 1400);

  /// How long the finished note rests before it starts to leave.
  static const _rest = Duration(milliseconds: 900);

  /// How present the note is. The first part opens the space, the second fades
  /// the note in; leaving plays the same thing backwards, so the note is
  /// invisible before its space closes and the cards below never jump.
  late final AnimationController _presence = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 360),
    reverseDuration: const Duration(milliseconds: 800),
  )..addStatusListener((status) {
      if (status == AnimationStatus.dismissed && _leaving && !_gone) {
        setState(() => _gone = true);
      }
    });
  late final Animation<double> _space = _presence.drive(
      CurveTween(curve: const Interval(0, .55, curve: Curves.easeInOutCubic)));
  late final Animation<double> _opacity = _presence
      .drive(CurveTween(curve: const Interval(.45, 1, curve: Curves.easeOut)));

  Timer? _timer;
  bool _leaving = false, _gone = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_timer != null) return;
    // A day finished earlier shows the drawn book at once, and with motion off
    // nothing is drawn at all, so only a fresh reading is worth watching.
    final still = MediaQuery.disableAnimationsOf(context);
    _timer = Timer(widget.animate && !still ? _draw + _rest : _rest, _leave);
    if (still) {
      _presence.value = 1;
    } else {
      _presence.forward();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _presence.dispose();
    super.dispose();
  }

  void _leave() {
    _timer?.cancel();
    if (_leaving || !mounted) return;
    _leaving = true;
    if (MediaQuery.disableAnimationsOf(context)) {
      _presence.value = 0;
    } else {
      _presence.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizeTransition(
      sizeFactor: _space,
      axisAlignment: -1,
      child: FadeTransition(
        opacity: _opacity,
        child: _gone
            ? const SizedBox(width: double.infinity, height: 0)
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _leave,
                child: Container(
                  width: double.infinity,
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
