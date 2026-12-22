import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/pin_entry.dart';

/// Forgotten password: the recovery code allows setting a new one. Without
/// the code, the only way forward is to erase the journal.
class JournalRecoveryView extends StatefulWidget {
  final bool hr;

  /// A new password is set and the journal is unlocked.
  final VoidCallback onRecovered;
  final VoidCallback onErased;

  const JournalRecoveryView({
    super.key,
    required this.hr,
    required this.onRecovered,
    required this.onErased,
  });

  @override
  State<JournalRecoveryView> createState() => _JournalRecoveryViewState();
}

class _JournalRecoveryViewState extends State<JournalRecoveryView> {
  final _controller = TextEditingController();
  String? _acceptedCode;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _checkCode() async {
    final hr = widget.hr;
    final code = _controller.text;
    setState(() {
      _busy = true;
      _error = null;
    });
    var accepted = false;
    String? error;
    try {
      accepted = await context.read<JournalProvider>().isRecoveryCode(code);
      if (!accepted) {
        error = hr
            ? 'Kod nije ispravan. Provjeri svaki znak.'
            : 'That code is not right. Check every character.';
      }
    } catch (e, st) {
      debugPrint('Checking the recovery code failed: $e\n$st');
      error = hr
          ? 'Kod se nije mogao provjeriti. Pokušaj ponovno.'
          : 'Could not check the code. Try again.';
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _error = error;
      if (accepted) _acceptedCode = code;
    });
    if (accepted) FocusManager.instance.primaryFocus?.unfocus();
  }

  Future<void> _erase() async {
    final hr = widget.hr;
    final journal = context.read<JournalProvider>();
    final confirmed = await showConfirmDialog(
      context,
      title: hr ? 'IZBRISATI DNEVNIK?' : 'ERASE THE JOURNAL?',
      message: hr
          ? 'Svi zapisi trajno će se izbrisati i moći ćeš postaviti novu lozinku. Ne može se poništiti.'
          : 'Every entry will be deleted for good, and you can set a new password. This cannot be undone.',
      cancel: hr ? 'ODUSTANI' : 'CANCEL',
      confirm: hr ? 'IZBRIŠI' : 'ERASE',
    );
    if (!confirmed || !mounted) return;
    setState(() => _busy = true);
    try {
      await journal.erase();
      if (mounted) widget.onErased();
    } catch (e, st) {
      debugPrint('Erasing the journal failed: $e\n$st');
      if (mounted) {
        setState(() {
          _busy = false;
          _error = hr
              ? 'Dnevnik se nije mogao izbrisati. Pokušaj ponovno.'
              : 'Could not erase the journal. Try again.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    final code = _acceptedCode;
    if (code != null) {
      return NewPinEntry(
        hr: hr,
        onChosen: (pin) async {
          if (!await context.read<JournalProvider>().resetPin(code, pin)) {
            throw StateError('An accepted recovery code was refused.');
          }
          return PinReply.open;
        },
        onOpened: widget.onRecovered,
      );
    }

    final theme = Theme.of(context);
    final colors = context.colors;
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: BorderRadius.zero,
          borderSide: BorderSide(color: color),
        );
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              hr ? 'Zaboravljena lozinka' : 'Forgotten password',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 12),
            Text(
              hr
                  ? 'Unesi kod za oporavak koji ti je prikazan pri postavljanju dnevnika. Zatim ćeš odabrati novu lozinku, a zapisi ostaju.'
                  : 'Enter the recovery code you were given when you set up the journal. Then you choose a new password, and your entries stay.',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelLarge
                  ?.copyWith(color: colors.muted, height: 1.5),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _controller,
              enabled: !_busy,
              autocorrect: false,
              enableSuggestions: false,
              enableIMEPersonalizedLearning: false,
              textCapitalization: TextCapitalization.characters,
              textAlign: TextAlign.center,
              onSubmitted: (_) => _checkCode(),
              style: theme.textTheme.labelLarge
                  ?.copyWith(fontSize: 16, letterSpacing: 1),
              decoration: InputDecoration(
                hintText: 'XXXX-XXXX-XXXX-XXXX-XXXX',
                hintStyle:
                    theme.textTheme.labelLarge?.copyWith(color: colors.outline),
                errorText: _error,
                errorMaxLines: 2,
                filled: true,
                fillColor: colors.surface,
                border: border(colors.outline),
                enabledBorder: border(colors.outline),
                focusedBorder: border(colors.ink),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: _busy ? null : _checkCode,
              child: Text(
                hr ? 'NASTAVI' : 'CONTINUE',
                style: const TextStyle(letterSpacing: 3.0),
              ),
            ),
            const SizedBox(height: 32),
            TextButton(
              onPressed: _busy ? null : _erase,
              child: Text(
                hr
                    ? 'Nemam kod. Izbriši dnevnik.'
                    : "I don't have the code. Erase the journal.",
                textAlign: TextAlign.center,
                style:
                    theme.textTheme.labelMedium?.copyWith(color: colors.danger),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
