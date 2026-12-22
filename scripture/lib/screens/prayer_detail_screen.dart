import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/prayers_provider.dart';
import '../providers/verse_provider.dart';
import '../services/haptics.dart';
import '../services/prayers_data.dart';
import '../theme/app_theme.dart';
import '../widgets/completion_overlay.dart';

/// A single prayer on a clean serif page: the full text, how many times it
/// has been prayed, and a low-profile "finish" bar that plays the
/// completion moment and counts the prayer.
class PrayerDetailScreen extends StatefulWidget {
  final PrayerTextData prayer;
  final bool isLitany;

  const PrayerDetailScreen({
    super.key,
    required this.prayer,
    this.isLitany = false,
  });

  @override
  State<PrayerDetailScreen> createState() => _PrayerDetailScreenState();
}

class _PrayerDetailScreenState extends State<PrayerDetailScreen> {
  bool _finishing = false;

  Future<void> _finish() async {
    if (_finishing) return;
    setState(() => _finishing = true);
    Haptics.light();

    await context.read<PrayersProvider>().markPrayed(widget.prayer.id);
    if (!mounted) return;
    if (ModalRoute.of(context)?.isCurrent != true) return;
    final route = ModalRoute.of(context)!;
    final navigator = Navigator.of(context);
    final hr = context.read<VerseProvider>().currentLanguage == 'hr';
    await showCompletionOverlay(
      context,
      subtitle: widget.prayer.title.by(hr),
      // Leave the prayer while it is hidden, so the moment fades straight back
      // to the list instead of showing the text again and then sliding away.
      onCovered: () {
        if (route.isActive && !route.isFirst) navigator.removeRoute(route);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = context.colors;
    final hr = context.select<VerseProvider, String>(
          (v) => v.currentLanguage,
        ) ==
        'hr';
    final count = context.select<PrayersProvider, int>(
      (p) => p.countFor(widget.prayer.id),
    );

    final prayer = widget.prayer;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Navigator.of(context).canPop()
            ? IconButton(
                icon: Icon(Icons.arrow_back, color: colors.ink),
                onPressed: () => Navigator.pop(context),
              )
            : null,
        elevation: 0,
        centerTitle: true,
        title: Text(
          widget.isLitany
              ? (hr ? 'LITANIJE' : 'LITANY')
              : (hr ? 'MOLITVA' : 'PRAYER'),
          style: theme.textTheme.labelSmall?.copyWith(
            letterSpacing: 4.0,
            fontSize: 12,
            color: colors.ink,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 8, 32, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      prayer.title.by(hr),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      prayer.subtitle.by(hr),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.labelMedium,
                    ),
                    const SizedBox(height: 32),
                    Text(
                      prayer.body.by(hr),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge?.copyWith(height: 2.0),
                    ),
                  ],
                ),
              ),
            ),
            // Tracker + finish bar.
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: colors.line, width: 0.5),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(32, 12, 32, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      count == 0
                          ? (hr ? 'Još nije izmoljeno' : 'Not prayed yet')
                          : hr
                              ? 'Izmoljeno $count puta'
                              : 'Prayed $count time${count == 1 ? '' : 's'}',
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                  TextButton(
                    onPressed: _finishing ? null : _finish,
                    child: Text(
                      hr ? 'ZAVRŠI' : 'FINISH',
                      style: theme.textTheme.labelLarge?.copyWith(
                        letterSpacing: 2,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
