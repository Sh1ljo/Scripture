import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';
import '../theme/app_theme.dart';
import 'completion_overlay.dart';

/// A sleek button that triggers focus mode. When tapped, it plays the focus
/// moment and switches the screen underneath it. Tapping again turns it off.
class FocusModeButton extends StatelessWidget {
  final bool hr;
  const FocusModeButton({super.key, required this.hr});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final focusOn = settings.focusMode;
    return Center(
      child: TextButton.icon(
        onPressed: () {
          if (focusOn) {
            // Turn focus mode off immediately (no animation).
            settings.setFocusMode(false, hr: hr);
          } else if (MediaQuery.disableAnimationsOf(context)) {
            settings.setFocusMode(true, hr: hr);
          } else {
            showFocusModeOverlay(
              context,
              hr: hr,
              onCovered: () => settings.setFocusMode(true, hr: hr),
            );
          }
        },
        icon: Icon(
          focusOn ? Icons.nightlight_round : Icons.nightlight_outlined,
          size: 18,
          color: focusOn ? context.colors.ink : context.colors.muted,
        ),
        label: Text(
          focusOn
              ? (hr ? 'ISKLJUČI FOKUS' : 'EXIT FOCUS')
              : (hr ? 'FOKUS NAČIN' : 'FOCUS MODE'),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                letterSpacing: 2.0,
                color: focusOn ? context.colors.ink : context.colors.muted,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}
