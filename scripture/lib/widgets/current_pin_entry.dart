import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import 'pin_entry.dart';

/// Asks for the existing journal password, explaining wrong attempts and
/// counting down the waiting time after too many of them.
class CurrentPinEntry extends StatefulWidget {
  final bool hr;
  final String title;
  final String message;
  final Future<PinResult> Function(String pin) check;

  /// What the keypad does after the right password.
  final PinReply onCorrect;
  final VoidCallback? onOpened;
  final Widget? footer;

  const CurrentPinEntry({
    super.key,
    required this.hr,
    required this.title,
    required this.message,
    required this.check,
    required this.onCorrect,
    this.onOpened,
    this.footer,
  });

  @override
  State<CurrentPinEntry> createState() => _CurrentPinEntryState();
}

class _CurrentPinEntryState extends State<CurrentPinEntry> {
  String? _error;
  Timer? _countdown;

  @override
  void initState() {
    super.initState();
    _watchWaitingTime();
  }

  @override
  void dispose() {
    _countdown?.cancel();
    super.dispose();
  }

  void _watchWaitingTime() {
    _countdown?.cancel();
    final journal = context.read<JournalProvider>();
    if (journal.lockedUntil == null) return;
    _countdown = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (journal.lockedUntil == null) {
        timer.cancel();
        _error = null;
      }
      setState(() {});
    });
  }

  Future<PinReply> _submit(String pin) async {
    final hr = widget.hr;
    String error;
    try {
      switch (await widget.check(pin)) {
        case PinResult.correct:
          return widget.onCorrect;
        case PinResult.wrong:
        case PinResult.waiting:
          error = hr ? 'Pogrešna lozinka.' : 'Wrong password.';
        case PinResult.deviceSecretMissing:
          error = hr
              ? 'Lozinka na ovom uređaju više ne vrijedi. Otvori dnevnik kodom za oporavak.'
              : 'The password no longer works on this phone. Open the journal with your recovery code.';
      }
    } catch (e, st) {
      debugPrint('Checking the journal password failed: $e\n$st');
      error = hr
          ? 'Dnevnik se nije mogao otvoriti. Pokušaj ponovno.'
          : 'Could not open the journal. Try again.';
    }
    if (mounted) {
      setState(() => _error = error);
      _watchWaitingTime();
    }
    return PinReply.reject;
  }

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    // Not watched: an attempt is counted before it is checked, and showing the
    // wait before the answer would give the wrong impression.
    final until = _countdown?.isActive ?? false
        ? context.read<JournalProvider>().lockedUntil
        : null;
    String? wait;
    if (until != null) {
      final left = until.difference(DateTime.now()).inSeconds + 1;
      final time = '${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}';
      wait = hr
          ? 'Previše pokušaja. Pokušaj ponovno za $time.'
          : 'Too many attempts. Try again in $time.';
    }
    return PinEntry(
      hr: hr,
      title: widget.title,
      message: wait ?? _error ?? widget.message,
      isError: wait != null || _error != null,
      enabled: wait == null,
      onSubmit: _submit,
      onOpened: widget.onOpened,
      footer: widget.footer,
    );
  }
}
