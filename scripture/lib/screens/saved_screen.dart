import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/verse_provider.dart';
import '../widgets/saved_verse_item.dart';
import '../widgets/journal_button.dart';
import '../widgets/settings_dialog.dart';
import '../theme/app_theme.dart';
import '../widgets/tour_target.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen> {
  @override
  void initState() {
    super.initState();
    // Load favorites from SQLite
    Future.microtask(() {
      if (mounted) {
        Provider.of<FavoritesProvider>(context, listen: false).loadFavorites();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final lang =
        context.select<VerseProvider, String>((v) => v.currentLanguage);
    final hr = lang == 'hr';

    final favorites = favoritesProvider.favorites;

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
            leading: Navigator.of(context).canPop()
                ? IconButton(
                    icon: Icon(Icons.arrow_back, color: context.colors.ink),
                    onPressed: () => Navigator.pop(context),
                  )
                : JournalButton(hr: hr),
            automaticallyImplyLeading: false,
            title: Text(
              hr ? 'SPREMLJENO' : 'SAVED',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 20,
                letterSpacing: 4.0,
                fontWeight: FontWeight.w400,
              ),
            ),
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(Icons.settings, color: context.colors.muted),
                onPressed: () => showSettingsDialog(context, hr),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: TourTarget(
          spot: TourSpot.savedVerses,
          child: favoritesProvider.isLoading
              ? Center(
                  child: CircularProgressIndicator(color: context.colors.ink))
              : favorites.isEmpty
                  ? Center(
                      child: Text(
                        hr
                            ? 'Još nema spremljenih stihova.'
                            : 'No saved verses yet.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          fontStyle: FontStyle.italic,
                          color: context.colors.muted,
                          fontSize: 16,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      itemCount: favorites.length,
                      itemBuilder: (context, index) {
                        final verse = favorites[index];
                        return RepaintBoundary(
                          child: SavedVerseItem(
                            verse: verse,
                            language: lang,
                            onDelete: () {
                              favoritesProvider.removeFavorite(verse.id);
                              ScaffoldMessenger.of(context).clearSnackBars();
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: context.colors.surface,
                                  content: Text(
                                    hr
                                        ? 'Uklonjeno iz favorita.'
                                        : 'Removed from favorites.',
                                    style: theme.textTheme.labelMedium?.copyWith(
                                      color: context.colors.ink,
                                    ),
                                  ),
                                  duration: const Duration(seconds: 2),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero,
                                    side: BorderSide(
                                        color: context.colors.line, width: 0.5),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
        ),
      ),
    );
  }
}
