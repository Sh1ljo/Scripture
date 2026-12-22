import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../providers/journal_provider.dart';
import '../services/journal_crypto.dart';
import '../theme/app_theme.dart';
import '../widgets/pin_entry.dart';

/// First visit: choose a password, then write down the recovery code. The
/// journal is created only after the code has been confirmed, so nobody ends
/// up with a password whose code they never saw.
class JournalSetupView extends StatefulWidget {
  final bool hr;
  final VoidCallback onDone;

  const JournalSetupView({super.key, required this.hr, required this.onDone});

  @override
  State<JournalSetupView> createState() => _JournalSetupViewState();
}

class _JournalSetupViewState extends State<JournalSetupView> {
  final _code = JournalCrypto.newRecoveryCode();
  String? _pin;
  bool _creating = false;
  bool _failed = false;
  bool _copied = false;

  Future<void> _create() async {
    setState(() {
      _creating = true;
      _failed = false;
    });
    try {
      await context.read<JournalProvider>().create(_pin!, _code);
      if (mounted) widget.onDone();
    } catch (e, st) {
      debugPrint('Creating the journal failed: $e\n$st');
      if (mounted) {
        setState(() {
          _creating = false;
          _failed = true;
        });
      }
    }
  }

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: _code));
    if (mounted) setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    if (_pin == null) {
      return NewPinEntry(
        hr: hr,
        showsChecking: false,
        onChosen: (pin) async {
          setState(() => _pin = pin);
          return PinReply.next;
        },
      );
    }

    final theme = Theme.of(context);
    final colors = context.colors;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              hr ? 'Kod za oporavak' : 'Recovery code',
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineMedium
                  ?.copyWith(fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 12),
            Text(
              hr
                  ? 'Ako zaboraviš lozinku, samo ovaj kod može otvoriti dnevnik. Zapiši ga i čuvaj na sigurnom. Neće se više prikazati.'
                  : 'If you forget your password, only this code can open the journal. Write it down and keep it somewhere safe. It will not be shown again.',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelLarge
                  ?.copyWith(color: colors.muted, height: 1.5),
            ),
            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              decoration: BoxDecoration(
                color: colors.surface,
                border: Border.all(color: colors.outline),
              ),
              child: Text(
                // Spaces let it wrap on narrow screens.
                _code.replaceAll('-', ' - '),
                textAlign: TextAlign.center,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontSize: 20,
                  height: 1.7,
                  letterSpacing: 2,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            TextButton(
              onPressed: _copy,
              child: Text(
                _copied
                    ? (hr ? 'Kopirano' : 'Copied')
                    : (hr ? 'Kopiraj' : 'Copy'),
                style: theme.textTheme.labelMedium,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              hr
                  ? 'Bez lozinke i bez koda zapisi su zauvijek izgubljeni. Ne može ih vratiti nitko, pa ni mi.'
                  : 'Without the password and the code, your entries are lost for good. Nobody can restore them, not even us.',
              textAlign: TextAlign.center,
              style: theme.textTheme.labelMedium
                  ?.copyWith(color: colors.danger, height: 1.5),
            ),
            const SizedBox(height: 28),
            if (_failed) ...[
              Text(
                hr
                    ? 'Dnevnik se nije mogao stvoriti. Pokušaj ponovno.'
                    : 'Could not create the journal. Try again.',
                textAlign: TextAlign.center,
                style: theme.textTheme.labelMedium
                    ?.copyWith(color: colors.danger),
              ),
              const SizedBox(height: 12),
            ],
            OutlinedButton(
              onPressed: _creating ? null : _create,
              child: Text(
                hr ? 'KOD JE ZAPISAN' : 'I WROTE IT DOWN',
                style: const TextStyle(letterSpacing: 2.0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
