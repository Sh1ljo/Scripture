import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database_helper.dart';
import '../database/models/verse.dart';
import '../providers/verse_provider.dart';
import '../services/bible_stories.dart';
import '../theme/app_theme.dart';
import '../widgets/fade_page_route.dart';
import '../widgets/journal_button.dart';
import '../widgets/settings_dialog.dart';
import '../widgets/story_card.dart';
import 'chapter_picker_screen.dart';
import 'reader_screen.dart';
import 'story_screen.dart';
import '../widgets/tour_target.dart';

/// Main Bible browser: book list with integrated search.
class BibleScreen extends StatefulWidget {
  const BibleScreen({super.key});

  @override
  State<BibleScreen> createState() => _BibleScreenState();
}

class _BibleScreenState extends State<BibleScreen> {
  List<Map<String, dynamic>> _books = [];
  List<Map<String, dynamic>> _filteredBooks = [];
  bool _loading = true;
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  List<Verse> _searchResults = [];
  bool _searching = false;
  bool _hasSearched = false;

  @override
  void initState() {
    super.initState();
    _loadBooks();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadBooks() async {
    final books = await DatabaseHelper.instance.getBooks();
    if (mounted) {
      setState(() {
        _books = books;
        _filteredBooks = books;
        _loading = false;
      });
    }
  }

  void _onSearchChanged(String value) {
    final hr = context.read<VerseProvider>().currentLanguage == 'hr';
    if (value.trim().isEmpty) {
      setState(() {
        _filteredBooks = _books;
        _searchResults = [];
        _hasSearched = false;
      });
      return;
    }

    // Search within book names
    final query = value.toLowerCase();
    final filtered = _books.where((b) {
      final en = (b['book_name_en'] as String).toLowerCase();
      final hrName = (b['book_name_hr'] as String).toLowerCase();
      return en.contains(query) || hrName.contains(query);
    }).toList();

    setState(() {
      _filteredBooks = filtered;
    });

    // Also search verse text (debounced by the caller)
    _searchVerses(value, hr);
  }

  Future<void> _searchVerses(String query, bool hr) async {
    setState(() => _searching = true);
    final results = await DatabaseHelper.instance
        .searchVerses(query, lang: hr ? 'hr' : 'en', limit: 200);
    if (mounted) {
      setState(() {
        _searchResults = results;
        _hasSearched = true;
        _searching = false;
      });
    }
  }

  void _openChapterPicker(Map<String, dynamic> book) {
    _searchFocusNode.unfocus();
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => ChapterPickerScreen(book: book),
          ),
        )
        .then((_) => _searchFocusNode.unfocus());
  }

  void _openStory(BibleStory story) {
    _searchFocusNode.unfocus();
    Navigator.of(context)
        .push(FadePageRoute<void>(builder: (_) => StoryScreen(story: story)))
        .then((_) => _searchFocusNode.unfocus());
  }

  void _openVerse(Verse verse) {
    _searchFocusNode.unfocus();
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => ReaderScreen(
              bookNameEn: verse.bookNameEn,
              bookNameHr: verse.bookNameHr,
              chapter: verse.chapter,
              highlightVerse: verse.verse,
            ),
          ),
        )
        .then((_) => _searchFocusNode.unfocus());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = context.watch<VerseProvider>().currentLanguage == 'hr';

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64.0),
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: context.colors.line, width: 0.5),
            ),
          ),
          child: AppBar(
            backgroundColor: context.colors.bg,
            elevation: 0,
            automaticallyImplyLeading: false,
            leading: JournalButton(hr: hr),
            title: Text(
              hr ? 'BIBLIJA' : 'BIBLE',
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
        child: Column(
          children: [
            // Search bar
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: TourTarget(
                spot: TourSpot.bibleSearch,
                child: TextField(
                  controller: _searchController,
                  focusNode: _searchFocusNode,
                  onChanged: _onSearchChanged,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: context.colors.ink,
                  ),
                  decoration: InputDecoration(
                    hintText: hr ? 'Pretraži…' : 'Search…',
                    hintStyle: theme.textTheme.labelLarge?.copyWith(
                      color: context.colors.muted,
                    ),
                    prefixIcon:
                        Icon(Icons.search, color: context.colors.muted, size: 20),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.clear,
                                color: context.colors.muted, size: 18),
                            onPressed: () {
                              _searchController.clear();
                              _onSearchChanged('');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: context.colors.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(color: context.colors.outline),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(color: context.colors.outline),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: BorderSide(color: context.colors.ink),
                    ),
                    contentPadding:
                        const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                  ),
                ),
              ),
            ),

            // Content
            Expanded(
              child: TourTarget(
                spot: TourSpot.bibleBooks,
                child: _loading
                    ? Center(
                        child:
                            CircularProgressIndicator(color: context.colors.ink))
                    : _hasSearched && _searchController.text.isNotEmpty
                        ? _buildSearchResults(theme, hr)
                        : _buildBookList(theme, hr),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBookList(ThemeData theme, bool hr) {
    if (_filteredBooks.isEmpty) {
      return Center(
        child: Text(
          hr ? 'Nema rezultata.' : 'No results.',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontStyle: FontStyle.italic,
            color: context.colors.muted,
            fontSize: 16,
          ),
        ),
      );
    }

    final otBooks =
        _filteredBooks.where((b) => (b['book_number'] as int) <= 39).toList();
    final ntBooks =
        _filteredBooks.where((b) => (b['book_number'] as int) >= 40).toList();

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: [
        if (_searchController.text.trim().isEmpty) _stories(theme, hr),
        if (otBooks.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              hr ? 'STARI ZAVJET' : 'OLD TESTAMENT',
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 3.0,
                color: context.colors.muted,
              ),
            ),
          ),
          ...otBooks.map((b) => _bookTile(b, theme, hr)),
        ],
        if (ntBooks.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 8),
            child: Text(
              hr ? 'NOVI ZAVJET' : 'NEW TESTAMENT',
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 3.0,
                color: context.colors.muted,
              ),
            ),
          ),
          ...ntBooks.map((b) => _bookTile(b, theme, hr)),
        ],
      ],
    );
  }

  /// The drawn stories, side by side.
  Widget _stories(ThemeData theme, bool hr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 12),
          child: Text(
            hr ? 'CRTANE PRIČE' : 'DRAWN STORIES',
            style: theme.textTheme.labelSmall?.copyWith(
              letterSpacing: 3.0,
              color: context.colors.muted,
            ),
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          // Cards run to the edge of the screen, past the list's own margin.
          clipBehavior: Clip.none,
          child: Row(
            children: [
              for (final (i, story) in bibleStories.indexed)
                Padding(
                  // Room for the hatched shadow.
                  padding: EdgeInsets.only(
                      right: i == bibleStories.length - 1 ? 6 : 18, bottom: 10),
                  child: StoryCard(
                    story: story,
                    hr: hr,
                    seed: i + 1,
                    onTap: () => _openStory(story),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bookTile(Map<String, dynamic> book, ThemeData theme, bool hr) {
    final name = hr
        ? (book['book_name_hr'] as String)
        : (book['book_name_en'] as String);
    return InkWell(
      onTap: () => _openChapterPicker(book),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: context.colors.line, width: 0.5),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                name,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            Icon(Icons.chevron_right, color: context.colors.muted, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults(ThemeData theme, bool hr) {
    final query = _searchController.text.trim().toLowerCase();
    final matchingBooks = query.isNotEmpty
        ? _books.where((b) {
            final en = (b['book_name_en'] as String).toLowerCase();
            final hrName = (b['book_name_hr'] as String).toLowerCase();
            return en.contains(query) || hrName.contains(query);
          }).toList()
        : <Map<String, dynamic>>[];

    if (_searching && _searchResults.isEmpty && matchingBooks.isEmpty) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.ink),
      );
    }

    if (matchingBooks.isEmpty && _searchResults.isEmpty) {
      return Center(
        child: Text(
          hr ? 'Nema rezultata.' : 'No results found.',
          style: theme.textTheme.bodyLarge?.copyWith(
            fontStyle: FontStyle.italic,
            color: context.colors.muted,
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: [
        // Matching books section
        if (matchingBooks.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              hr ? 'KNJIGE' : 'BOOKS',
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 3.0,
                color: context.colors.muted,
              ),
            ),
          ),
          ...matchingBooks.map((b) => _bookTile(b, theme, hr)),
          if (_searchResults.isNotEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Divider(color: context.colors.line),
            ),
        ],

        // Verse results section
        if (_searchResults.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 8),
            child: Text(
              hr
                  ? 'PRONAĐENI STIHOVI (${_searchResults.length})'
                  : 'VERSE RESULTS (${_searchResults.length})',
              style: theme.textTheme.labelSmall?.copyWith(
                letterSpacing: 2.0,
                color: context.colors.muted,
              ),
            ),
          ),
          ..._searchResults.map((v) {
            return InkWell(
              onTap: () => _openVerse(v),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: context.colors.line, width: 0.5),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      v.getReference(hr ? 'hr' : 'en'),
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: context.colors.muted,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      v.getTextWithFallback(hr ? 'hr' : 'en'),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 15,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ],
    );
  }
}
