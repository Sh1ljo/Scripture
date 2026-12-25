import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../database/database_helper.dart';
import '../providers/favorites_provider.dart';
import '../providers/journal_provider.dart';
import '../providers/reading_plan_provider.dart';
import '../providers/settings_provider.dart';
import '../screens/change_journal_pin_screen.dart';
import '../screens/main_shell.dart';
import '../screens/onboarding_screen.dart';
import '../services/haptics.dart';
import '../theme/app_theme.dart';
import 'plan_actions.dart';
import 'tour_target.dart';

/// Shows the app settings dialog modally.
void showSettingsDialog(BuildContext context, bool hr) {
  // Dismiss any active keyboard before opening the dialog so it doesn't
  // refocus on a hidden TextField when the dialog closes.
  FocusManager.instance.primaryFocus?.unfocus();
  // The dialog's own context dies when it closes; this one outlives it, so it
  // is used for anything that has to happen after the dialog is gone.
  final hostContext = context;
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: hr ? 'Postavke' : 'Settings',
    barrierColor: Colors.black.withValues(
      alpha: Theme.of(context).brightness == Brightness.dark ? 0.8 : 0.45,
    ),
    transitionDuration: const Duration(milliseconds: 200),
    transitionBuilder: (context, animation, _, child) => FadeTransition(
      opacity: animation.drive(CurveTween(curve: Curves.easeOut)),
      child: child,
    ),
    pageBuilder: (context, anim1, anim2) {
      return Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            width: MediaQuery.of(context).size.width * 0.85,
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: context.colors.surface,
              border: Border.all(color: context.colors.ink, width: 1.0),
              borderRadius: BorderRadius.zero,
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hr ? 'POSTAVKE' : 'SETTINGS',
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontSize: 24, letterSpacing: 2.0),
                    ),
                    const SizedBox(height: 16),
                    Divider(color: context.colors.line),
                    const SizedBox(height: 16),
                    Text(
                      hr ? 'TVOJE IME' : 'YOUR FIRST NAME',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Selector<SettingsProvider, String>(
                      selector: (_, settings) => settings.displayName,
                      builder: (context, name, _) => OutlinedButton(
                        onPressed: () => showDialog<void>(
                          context: context,
                          builder: (_) => _EditNameDialog(hr: hr),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                name.isEmpty
                                    ? (hr ? 'Dodaj ime' : 'Add your name')
                                    : name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.edit_outlined,
                                size: 16,
                                semanticLabel: hr ? 'Uredi ime' : 'Edit name'),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    TourTarget(
                      spot: TourSpot.settingsFont,
                      child: Consumer<SettingsProvider>(
                        builder: (context, settings, _) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              hr ? 'VELIČINA FONTA' : 'FONT SIZE',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(
                                  'A',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14,
                                        color: context.colors.muted,
                                      ),
                                ),
                                Expanded(
                                  child: Slider(
                                    value: settings.verseFontSize,
                                    min: 14.0,
                                    max: 34.0,
                                    divisions: 10,
                                    activeColor: context.colors.ink,
                                    inactiveColor: context.colors.outline,
                                    thumbColor: context.colors.ink,
                                    onChanged: (v) =>
                                        settings.setVerseFontSize(v),
                                  ),
                                ),
                                Text(
                                  'A',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 28,
                                        color: context.colors.ink,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    TourTarget(
                      spot: TourSpot.settingsNight,
                      child: Consumer<SettingsProvider>(
                        builder: (context, settings, _) => Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    hr ? 'NOĆNI NAČIN' : 'NIGHT MODE',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    hr
                                        ? 'Crna pozadina s bijelim tekstom, ugodnija za oči u mraku.'
                                        : 'A black background with white text, easier on the eyes in the dark.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(
                                          color: context.colors.muted,
                                          height: 1.4,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            Switch(
                              value: settings.nightMode,
                              onChanged: (v) => settings.setNightMode(v),
                              activeColor: context.colors.bg,
                              activeTrackColor: context.colors.ink,
                              inactiveThumbColor: context.colors.muted,
                              inactiveTrackColor: context.colors.surface,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Consumer<SettingsProvider>(
                      builder: (context, settings, _) => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hr ? 'VIBRACIJA' : 'HAPTIC FEEDBACK',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  hr
                                      ? 'Vibracija pri lajkanju stiha i završetku čitanja.'
                                      : 'Vibration when you like a verse and finish a reading.',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        color: context.colors.muted,
                                        height: 1.4,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Switch(
                            value: settings.hapticsEnabled,
                            onChanged: (v) => settings.setHapticsEnabled(v),
                            activeColor: context.colors.bg,
                            activeTrackColor: context.colors.ink,
                            inactiveThumbColor: context.colors.muted,
                            inactiveTrackColor: context.colors.surface,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    TourTarget(
                      spot: TourSpot.settingsReminder,
                      child: Consumer<SettingsProvider>(
                        builder: (context, settings, _) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        hr
                                            ? 'DNEVNI PODSJETNIK'
                                            : 'DAILY REMINDER',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.copyWith(
                                                fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        hr
                                            ? 'Nježni dnevni podsjetnik za stih dana.'
                                            : 'A gentle daily nudge for your verse of the day.',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.copyWith(
                                              color: context.colors.muted,
                                              height: 1.4,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Switch(
                                  value: settings.reminderEnabled,
                                  onChanged: (v) =>
                                      settings.setReminderEnabled(v, hr: hr),
                                  activeColor: context.colors.bg,
                                  activeTrackColor: context.colors.ink,
                                  inactiveThumbColor: context.colors.muted,
                                  inactiveTrackColor: context.colors.surface,
                                ),
                              ],
                            ),
                            AnimatedSize(
                              duration: MediaQuery.disableAnimationsOf(context)
                                  ? Duration.zero
                                  : const Duration(milliseconds: 200),
                              curve: Curves.easeOutCubic,
                              alignment: Alignment.topCenter,
                              child: !settings.reminderEnabled
                                  ? const SizedBox(width: double.infinity)
                                  : Column(
                                      children: [
                                        const SizedBox(height: 8),
                                        InkWell(
                                          onTap: () async {
                                            final picked = await showTimePicker(
                                              context: context,
                                              initialTime: settings.reminderTime,
                                            );
                                            if (picked != null) {
                                              await settings.setReminderTime(
                                                  picked.hour, picked.minute,
                                                  hr: hr);
                                            }
                                          },
                                          child: Padding(
                                            padding:
                                                const EdgeInsets.symmetric(vertical: 8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text(
                                                  hr ? 'Vrijeme' : 'Time',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelMedium
                                                      ?.copyWith(
                                                          color: context.colors.muted),
                                                ),
                                                Text(
                                                  '${settings.reminderHour.toString().padLeft(2, '0')}:${settings.reminderMinute.toString().padLeft(2, '0')}',
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelLarge
                                                      ?.copyWith(
                                                        color: context.colors.ink,
                                                        letterSpacing: 2.0,
                                                        fontWeight: FontWeight.w600,
                                                      ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Consumer<ReadingPlanProvider>(
                      builder: (context, plan, _) => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  hr
                                      ? 'BIBLIJA U GODINU DANA'
                                      : 'THE BIBLE IN A YEAR',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  plan.isEnabled
                                      ? (hr
                                          ? 'Tri čitanja dnevno, 365 dana. Isključivanje čuva napredak, ali zaustavlja kalendar.'
                                          : 'Three readings a day for 365 days. Switching it off keeps your progress but pauses the calendar.')
                                      : (hr
                                          ? 'Uključi dnevni plan čitanja cijele Biblije kroz godinu.'
                                          : 'Turn on the daily plan that reads the whole Bible in a year.'),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                        color: context.colors.muted,
                                        height: 1.4,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Switch(
                            value: plan.isEnabled,
                            onChanged: (v) => _setPlanEnabled(
                              hostContext,
                              context,
                              hr,
                              v,
                            ),
                            activeColor: context.colors.bg,
                            activeTrackColor: context.colors.ink,
                            inactiveThumbColor: context.colors.muted,
                            inactiveTrackColor: context.colors.surface,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      hr ? 'PLAN ČITANJA' : 'READING PLAN',
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      hr
                          ? 'Počni cijelu Bibliju iznova od dana 1. Napredak i niz se brišu, a spremljeni stihovi i postavke ostaju.'
                          : 'Start the whole Bible again from day 1. Progress and your streak are cleared; saved verses and settings stay.',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: context.colors.muted,
                            height: 1.4,
                          ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () => _restartPlan(hostContext, context, hr),
                        child: Text(
                          hr ? 'POČNI IZNOVA' : 'START OVER',
                          style: const TextStyle(letterSpacing: 3.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    _JournalPasswordSection(hr: hr),
                    TourTarget(
                      spot: TourSpot.settingsTour,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hr ? 'VODIČ KROZ APLIKACIJU' : 'APP TOUR',
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                MainShell.startTour(hostContext);
                              },
                              child: Text(
                                hr ? 'POKRENI VODIČ' : 'START THE TOUR',
                                style: const TextStyle(letterSpacing: 3.0),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      hr ? 'O APLIKACIJI' : 'ABOUT',
                      style: Theme.of(context)
                          .textTheme
                          .labelMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      hr
                          ? 'Utočište za Sveto pismo. Čisto čitanje bez ometanja, s noćnim načinom rada za OLED zaslone.'
                          : 'A sanctuary for scripture. Clean, distraction-free reading, with an OLED night mode.',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: context.colors.muted,
                            height: 1.4,
                          ),
                    ),
                    const SizedBox(height: 32),
                    Divider(color: context.colors.line),
                    const SizedBox(height: 16),
                    Text(
                      hr ? 'OSVJEŽI APLIKACIJU' : 'RESET APP & STORAGE',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: context.colors.danger,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      hr
                          ? 'Izbriši sve podatke aplikacije (omiljene, dnevnik, napredak čitanja, postavke) i vrati se na uvodni zaslon.'
                          : 'Clear all app data (favorites, journal, reading progress, settings) and return to the welcome screen.',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: context.colors.muted,
                            height: 1.4,
                          ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () =>
                            _confirmReset(hostContext, context, hr),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: context.colors.danger,
                          side: BorderSide(color: context.colors.danger),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: Text(
                          hr ? 'OSVJEŽI APLIKACIJU' : 'RESET',
                          style: const TextStyle(letterSpacing: 3.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Align(
                      alignment: Alignment.centerRight,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(hr ? 'ZATVORI' : 'CLOSE'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    },
  );
}

class _EditNameDialog extends StatefulWidget {
  final bool hr;

  const _EditNameDialog({required this.hr});

  @override
  State<_EditNameDialog> createState() => _EditNameDialogState();
}

class _EditNameDialogState extends State<_EditNameDialog> {
  late final _settings = context.read<SettingsProvider>();
  late final _name = TextEditingController(text: _settings.displayName);
  bool _saving = false;
  bool _saveFailed = false;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving) return;

    setState(() {
      _saving = true;
      _saveFailed = false;
    });
    try {
      await _settings.setDisplayName(_name.text);
    } catch (error, stackTrace) {
      debugPrint('Could not save the display name: $error\n$stackTrace');
      if (mounted) {
        setState(() {
          _saving = false;
          _saveFailed = true;
        });
      }
      return;
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    return PopScope(
      canPop: !_saving,
      child: AlertDialog(
        backgroundColor: context.colors.surface,
        shape: const RoundedRectangleBorder(),
        scrollable: true,
        title: Text(hr ? 'Uredi ime' : 'Edit your name'),
        content: TextField(
          controller: _name,
          readOnly: _saving,
          autofocus: true,
          autocorrect: false,
          maxLength: SettingsProvider.displayNameMaxLength,
          textCapitalization: TextCapitalization.words,
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _save(),
          decoration: InputDecoration(
            labelText: hr ? 'Tvoje ime' : 'Your first name',
            counterText: '',
            errorText: _saveFailed
                ? (hr ? 'Ime se nije spremilo.' : 'Could not save your name.')
                : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _saving ? null : () => Navigator.pop(context),
            child: Text(hr ? 'Odustani' : 'Cancel'),
          ),
          TextButton(
            onPressed: _saving ? null : _save,
            child: Text(hr ? 'Spremi' : 'Save'),
          ),
        ],
      ),
    );
  }
}

/// Restarts only the reading plan, leaving favourites and settings untouched.
Future<void> _restartPlan(
  BuildContext hostContext,
  BuildContext dialogContext,
  bool hr,
) async {
  final confirmed = await confirmRestartPlan(dialogContext, hr: hr);
  if (!confirmed || !dialogContext.mounted || !hostContext.mounted) return;

  final plan = hostContext.read<ReadingPlanProvider>();

  // Close settings so the confirmation lands on the plan itself.
  Navigator.pop(dialogContext);
  await plan.restartPlan();

  if (!hostContext.mounted) return;
  showPlanRestartedSnackBar(hostContext, hr: hr);
}

/// Turns the plan on or off from the settings switch. Switching it on here
/// starts at day 1 without the Today-tab welcome overlay: the reader is in the
/// settings dialog, not on the plan page.
Future<void> _setPlanEnabled(
  BuildContext hostContext,
  BuildContext dialogContext,
  bool hr,
  bool value,
) async {
  final plan = hostContext.read<ReadingPlanProvider>();
  if (value) {
    await plan.enablePlan();
    Haptics.select();
  } else {
    await plan.disablePlan();
  }
}

Future<void> _confirmReset(
  BuildContext hostContext,
  BuildContext dialogContext,
  bool hr,
) async {
  final confirmed = await showDialog<bool>(
    context: dialogContext,
    builder: (ctx) => AlertDialog(
      backgroundColor: dialogContext.colors.surface,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      title: Text(
        hr ? 'OSVJEŽI APLIKACIJU?' : 'RESET APP?',
        style: TextStyle(color: dialogContext.colors.danger),
      ),
      content: Text(
        hr
            ? 'Ovo će izbrisati sve omiljene stihove, dnevnik, napredak čitanja i postavke. Ne može se poništiti.'
            : 'This will delete all favorites, your journal, reading progress, and settings. This action cannot be undone.',
        style: TextStyle(color: dialogContext.colors.muted, height: 1.4),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx, false),
          child: Text(
            hr ? 'ODUSTANI' : 'CANCEL',
            style: TextStyle(color: dialogContext.colors.ink),
          ),
        ),
        TextButton(
          onPressed: () => Navigator.pop(ctx, true),
          child: Text(
            hr ? 'OSVJEŽI' : 'RESET',
            style: TextStyle(color: dialogContext.colors.danger),
          ),
        ),
      ],
    ),
  );

  if (confirmed != true) return;
  if (!dialogContext.mounted || !hostContext.mounted) return;

  // Grab everything that must outlive the dialog before closing it.
  final plan = hostContext.read<ReadingPlanProvider>();
  final favorites = hostContext.read<FavoritesProvider>();
  final journal = hostContext.read<JournalProvider>();
  final settings = hostContext.read<SettingsProvider>();
  final navigator = Navigator.of(hostContext);

  Navigator.pop(dialogContext);

  // Clear all SharedPreferences, then put a fresh plan start back in place.
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
  await settings.init();

  // Clear favorites from the database and from the in-memory list.
  await DatabaseHelper.instance.clearFavorites();
  await favorites.loadFavorites();

  await journal.erase();

  // The in-memory plan state would otherwise stay stale (and still enabled).
  await plan.restartPlan();
  await plan.disablePlan();

  // Back to the welcome screen with an empty stack.
  navigator.pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => const OnboardingScreen()),
    (_) => false,
  );
}

/// Offers to change the journal password, once there is one.
class _JournalPasswordSection extends StatelessWidget {
  final bool hr;

  const _JournalPasswordSection({required this.hr});

  Future<void> _change(BuildContext context) async {
    final changed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => ChangeJournalPinScreen(hr: hr)),
    );
    if (changed != true || !context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: context.colors.surface,
        content: Text(
          hr ? 'Lozinka dnevnika je promijenjena.' : 'Journal password changed.',
          style: TextStyle(color: context.colors.ink),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!context.select<JournalProvider, bool>((j) => j.hasPassword)) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          hr ? 'DNEVNIK' : 'JOURNAL',
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => _change(context),
            child: Text(
              hr ? 'PROMIJENI LOZINKU' : 'CHANGE PASSWORD',
              style: const TextStyle(letterSpacing: 3.0),
            ),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }
}
