import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/current_pin_entry.dart';
import '../widgets/pin_entry.dart';

/// Opened from the settings: current password, then the new one twice. Pops
/// with true once the password has changed.
class ChangeJournalPinScreen extends StatefulWidget {
  final bool hr;

  const ChangeJournalPinScreen({super.key, required this.hr});

  @override
  State<ChangeJournalPinScreen> createState() => _ChangeJournalPinScreenState();
}

class _ChangeJournalPinScreenState extends State<ChangeJournalPinScreen> {
  String? _current;

  Future<PinResult> _check(String pin) async {
    final result = await context.read<JournalProvider>().verifyPin(pin);
    if (mounted && result == PinResult.correct) {
      setState(() => _current = pin);
    }
    return result;
  }

  Future<PinReply> _change(String pin) async {
    final result =
        await context.read<JournalProvider>().changePin(_current!, pin);
    if (result != PinResult.correct) {
      throw StateError('Changing the journal password returned $result.');
    }
    return PinReply.open;
  }

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: Icon(Icons.arrow_back, color: colors.ink),
          onPressed: () => Navigator.maybePop(context),
        ),
        title: Text(
          hr ? 'LOZINKA DNEVNIKA' : 'JOURNAL PASSWORD',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                letterSpacing: 4.0,
                color: colors.ink,
              ),
        ),
      ),
      body: SafeArea(
        child: AnimatedSwitcher(
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 400),
          child: _current == null
              ? CurrentPinEntry(
                  key: const ValueKey('current'),
                  hr: hr,
                  title: hr ? 'Trenutna lozinka' : 'Current password',
                  message: hr
                      ? 'Unesi lozinku koju sada koristiš.'
                      : 'Enter the password you use now.',
                  check: _check,
                  onCorrect: PinReply.next,
                )
              : NewPinEntry(
                  key: const ValueKey('new'),
                  hr: hr,
                  onChosen: _change,
                  onOpened: () => Navigator.pop(context, true),
                ),
        ),
      ),
    );
  }
}
