import 'package:flutter/material.dart';
import '../services/haptics.dart';
import '../services/journal_crypto.dart';
import '../theme/app_theme.dart';
import 'pin_beads.dart';

enum PinReply {
  /// Play the opening animation, then call [PinEntry.onOpened].
  open,

  /// Clear the digits and carry on (there is another step).
  next,

  /// Shake and clear the digits.
  reject,
}

/// A 6-digit password field with its own keypad. The password is submitted as
/// soon as the last digit is typed.
class PinEntry extends StatefulWidget {
  final bool hr;
  final String title;

  /// Shown under the title. In the danger colour when [isError] is set.
  final String message;
  final bool isError;
  final bool enabled;

  /// Whether [onSubmit] takes a moment, so the beads close into a turning
  /// ring while it runs.
  final bool showsChecking;
  final Future<PinReply> Function(String pin) onSubmit;
  final VoidCallback? onOpened;

  /// Placed under the keypad.
  final Widget? footer;

  const PinEntry({
    super.key,
    required this.hr,
    required this.title,
    required this.message,
    required this.onSubmit,
    this.isError = false,
    this.enabled = true,
    this.showsChecking = true,
    this.onOpened,
    this.footer,
  });

  @override
  State<PinEntry> createState() => _PinEntryState();
}

class _PinEntryState extends State<PinEntry> {
  String _pin = '';
  PinBeadsPhase _phase = PinBeadsPhase.entry;
  int _rejections = 0;
  bool _busy = false;

  Future<void> _type(int digit) async {
    if (_busy || !widget.enabled) return;
    Haptics.select();
    setState(() => _pin += '$digit');
    if (_pin.length < JournalCrypto.pinLength) return;

    _busy = true;
    // Let the last bead fill before anything else moves.
    await Future<void>.delayed(const Duration(milliseconds: 240));
    if (!mounted) return;
    if (widget.showsChecking) {
      setState(() => _phase = PinBeadsPhase.checking);
    }
    final reply = await widget.onSubmit(_pin);
    if (!mounted) return;
    setState(() {
      switch (reply) {
        case PinReply.open:
          _phase = PinBeadsPhase.opening; // stays busy: nothing left to type
          Haptics.success();
        case PinReply.next:
          _phase = PinBeadsPhase.entry;
          _pin = '';
          _busy = false;
        case PinReply.reject:
          _phase = PinBeadsPhase.entry;
          _pin = '';
          _rejections++;
          _busy = false;
          Haptics.light();
      }
    });
  }

  void _erase() {
    if (_busy || _pin.isEmpty) return;
    Haptics.select();
    setState(() => _pin = _pin.substring(0, _pin.length - 1));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final opening = _phase == PinBeadsPhase.opening;
    final fade = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 300);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Everything but the beads steps back while the journal opens.
            AnimatedOpacity(
              opacity: opening ? 0 : 1,
              duration: fade,
              child: AnimatedSwitcher(
                duration: fade,
                child: Column(
                  // Not keyed on the message: a countdown changes every second.
                  key: ValueKey(widget.title),
                  children: [
                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium
                          ?.copyWith(fontWeight: FontWeight.w400),
                    ),
                    const SizedBox(height: 8),
                    Semantics(
                      liveRegion: true,
                      child: ConstrainedBox(
                        // Two lines, so the keypad doesn't jump.
                        constraints: const BoxConstraints(minHeight: 36),
                        child: Text(
                          widget.message,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.labelMedium?.copyWith(
                            height: 1.5,
                            color:
                                widget.isError ? colors.danger : colors.muted,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            Semantics(
              label: widget.hr
                  ? 'Uneseno ${_pin.length} od ${JournalCrypto.pinLength} znamenki'
                  : '${_pin.length} of ${JournalCrypto.pinLength} digits entered',
              child: PinBeads(
                filled: _pin.length,
                phase: _phase,
                rejections: _rejections,
                onOpened: widget.onOpened,
              ),
            ),
            const SizedBox(height: 8),
            IgnorePointer(
              ignoring: _busy || !widget.enabled,
              child: AnimatedOpacity(
                opacity: opening
                    ? 0
                    : widget.enabled
                        ? 1
                        : .3,
                duration: fade,
                child: _keypad(theme, colors),
              ),
            ),
            if (widget.footer != null) ...[
              const SizedBox(height: 12),
              IgnorePointer(
                ignoring: _busy,
                child: AnimatedOpacity(
                  opacity: opening ? 0 : 1,
                  duration: fade,
                  child: widget.footer,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _keypad(ThemeData theme, AppColors colors) {
    Widget digit(int value) => _Key(
          onTap: () => _type(value),
          child: Text(
            '$value',
            style: theme.textTheme.headlineMedium
                ?.copyWith(fontSize: 30, fontWeight: FontWeight.w400),
          ),
        );

    return Column(
      children: [
        for (final row in const [
          [1, 2, 3],
          [4, 5, 6],
          [7, 8, 9],
        ])
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [for (final value in row) digit(value)],
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: _Key.width),
            digit(0),
            _Key(
              onTap: _erase,
              child: Icon(
                Icons.backspace_outlined,
                size: 22,
                color: colors.muted,
                semanticLabel: widget.hr ? 'Obriši znamenku' : 'Delete digit',
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _Key extends StatelessWidget {
  static const width = 88.0;

  final VoidCallback onTap;
  final Widget child;

  const _Key({required this.onTap, required this.child});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: InkResponse(
        onTap: onTap,
        radius: 36,
        highlightColor: context.colors.line,
        splashColor: context.colors.line,
        child: SizedBox(width: width, height: 68, child: Center(child: child)),
      ),
    );
  }
}

/// Asks for a new password twice, then hands it to [onChosen].
class NewPinEntry extends StatefulWidget {
  final bool hr;

  /// Saves the password. Return [PinReply.open] or [PinReply.next] when done.
  /// If it throws, the user is told and can try again.
  final Future<PinReply> Function(String pin) onChosen;

  /// Whether [onChosen] takes a moment.
  final bool showsChecking;
  final VoidCallback? onOpened;

  const NewPinEntry({
    super.key,
    required this.hr,
    required this.onChosen,
    this.showsChecking = true,
    this.onOpened,
  });

  @override
  State<NewPinEntry> createState() => _NewPinEntryState();
}

class _NewPinEntryState extends State<NewPinEntry> {
  String? _first;
  String? _error;

  Future<PinReply> _submit(String pin) async {
    final hr = widget.hr;
    final first = _first;
    if (first == null) {
      if (JournalCrypto.isWeakPin(pin)) {
        setState(() => _error = hr
            ? 'To je prelako pogoditi. Odaberi drugu lozinku.'
            : 'That is too easy to guess. Choose another one.');
        return PinReply.reject;
      }
      setState(() {
        _first = pin;
        _error = null;
      });
      return PinReply.next;
    }
    if (pin != first) {
      setState(() {
        _first = null;
        _error = hr
            ? 'Lozinke se ne podudaraju. Pokušaj ponovno.'
            : 'The passwords do not match. Try again.';
      });
      return PinReply.reject;
    }
    try {
      return await widget.onChosen(pin);
    } catch (e, st) {
      debugPrint('Saving the journal password failed: $e\n$st');
      if (mounted) {
        setState(() {
          _first = null;
          _error = hr
              ? 'Lozinka se nije spremila. Pokušaj ponovno.'
              : 'Could not save the password. Try again.';
        });
      }
      return PinReply.reject;
    }
  }

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    final repeating = _first != null;
    return PinEntry(
      hr: hr,
      title: repeating
          ? (hr ? 'Ponovi lozinku' : 'Repeat the password')
          : (hr ? 'Odaberi lozinku' : 'Choose a password'),
      message: _error ??
          (repeating
              ? (hr ? 'Još jednom, za svaki slučaj.' : 'Once more, to be sure.')
              : (hr
                  ? 'Šest znamenki koje samo ti znaš.'
                  : 'Six digits that only you know.')),
      isError: _error != null,
      showsChecking: repeating && widget.showsChecking,
      onSubmit: _submit,
      onOpened: widget.onOpened,
    );
  }
}
