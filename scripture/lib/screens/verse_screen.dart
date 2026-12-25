import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/verse_provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/verse_display.dart';
import '../widgets/bottom_controls.dart';
import '../widgets/calendar_row.dart';
import '../widgets/journal_button.dart';
import '../widgets/settings_dialog.dart';
import '../theme/app_theme.dart';
import 'share_verse_screen.dart';
import '../widgets/tour_target.dart';

class VerseScreen extends StatefulWidget {
  const VerseScreen({super.key});

  @override
  State<VerseScreen> createState() => _VerseScreenState();
}

class _VerseScreenState extends State<VerseScreen> {
  void _triggerNextVerse() {
    final verseProvider = Provider.of<VerseProvider>(context, listen: false);
    if (verseProvider.isLoading || verseProvider.isFetching) return;
    verseProvider.fetchNextVerse();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final verseProvider = Provider.of<VerseProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final settings = context.watch<SettingsProvider>();

    final currentVerse = verseProvider.currentVerse;
    final isFav =
        currentVerse != null && favoritesProvider.isFavorite(currentVerse.id);
    final hr = verseProvider.currentLanguage == 'hr';
    final name = settings.displayName;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: context.colors.line,
                width: 0.5,
              ),
            ),
          ),
          child: AppBar(
            backgroundColor: context.colors.bg,
            elevation: 0,
            automaticallyImplyLeading: false,
            leading: TourTarget(
              spot: TourSpot.journalButton,
              child: JournalButton(hr: hr),
            ),
            title: Text(
              'SCRIPTURE',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 20,
                letterSpacing: 4.0,
                fontWeight: FontWeight.w400,
              ),
            ),
            centerTitle: true,
            actions: [
              TourTarget(
                spot: TourSpot.settingsButton,
                child: IconButton(
                  icon: Icon(Icons.settings, color: context.colors.muted),
                  onPressed: () => showSettingsDialog(context, hr),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            TourTarget(
              spot: TourSpot.calendarRow,
              child: CalendarRow(hr: hr),
            ),
            Expanded(
              child: verseProvider.isLoading && currentVerse == null
                  ? Center(
                      child:
                          CircularProgressIndicator(color: context.colors.ink))
                  : currentVerse != null
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 24.0),
                            child: TourTarget(
                              spot: TourSpot.verse,
                              child: VerseDisplay(
                                verse: currentVerse,
                                language: verseProvider.currentLanguage,
                                caption: verseProvider.currentIsDaily
                                    ? (hr ? 'Stih dana' : 'Verse of the day')
                                    : null,
                                greeting: verseProvider.currentIsDaily &&
                                        name.isNotEmpty
                                    ? (hr ? 'Bok, $name.' : 'Hi, $name.')
                                    : null,
                                fontSize: settings.verseFontSize,
                              ),
                            ),
                          ),
                        )
                      : Center(
                          child: Text(
                            hr
                                ? 'Nema učitanih stihova.'
                                : 'No scriptures loaded.',
                            style: theme.textTheme.bodyLarge,
                          ),
                        ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: BottomControls(
                currentLanguage: verseProvider.currentLanguage,
                isFavorite: isFav,
                onLanguageToggle: () => verseProvider.toggleLanguage(),
                onFavoriteToggle: () {
                  if (currentVerse != null) {
                    favoritesProvider.toggleFavorite(currentVerse);
                  }
                },
                onShareTap: currentVerse != null
                    ? () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ShareVerseScreen(
                              verse: currentVerse,
                              language: verseProvider.currentLanguage,
                              hr: hr,
                            ),
                          ),
                        )
                    : () {},
                onNextVerse: () => _triggerNextVerse(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
