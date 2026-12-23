import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../providers/journal_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/privacy_cover.dart';

/// Picks a passage for a journal entry: book, then chapter, then a verse or the
/// whole chapter. Pops with a [VerseRef], or null if it is left.
class VerseRefPickerScreen extends StatefulWidget {
  final bool hr;

  const VerseRefPickerScreen({super.key, required this.hr});

  @override
  State<VerseRefPickerScreen> createState() => _VerseRefPickerScreenState();
}

class _VerseRefPickerScreenState extends State<VerseRefPickerScreen> {
  late final Future<List<Map<String, dynamic>>> _books =
      DatabaseHelper.instance.getBooks();

  Map<String, dynamic>? _book;
  int? _chapter;

  /// The chapters of [_book], or the verses of [_chapter].
  Future<List<int>>? _numbers;

  void _openBook(Map<String, dynamic> book) => setState(() {
        _book = book;
        _chapter = null;
        _numbers = DatabaseHelper.instance
            .getChapters(book['book_name_en'] as String);
      });

  void _openChapter(int chapter) => setState(() {
        _chapter = chapter;
        _numbers = DatabaseHelper.instance
            .getChapterVerses(_book!['book_name_en'] as String, chapter)
            .then((verses) => [for (final v in verses) v.verse]);
      });

  void _back() {
    if (_chapter != null) {
      _openBook(_book!);
    } else {
      setState(() => _book = null);
    }
  }

  void _pick([int? verse]) => Navigator.pop(
        context,
        VerseRef(
          bookEn: _book!['book_name_en'] as String,
          bookHr: _book!['book_name_hr'] as String,
          chapter: _chapter!,
          verse: verse,
        ),
      );

  String _name(Map<String, dynamic> book) =>
      book[widget.hr ? 'book_name_hr' : 'book_name_en'] as String;

  @override
  Widget build(BuildContext context) {
    final hr = widget.hr;
    final theme = Theme.of(context);
    final colors = context.colors;
    final book = _book;
    final title = book == null
        ? (hr ? 'Odaberi knjigu' : 'Choose a book')
        : _chapter == null
            ? _name(book)
            : '${_name(book)} $_chapter';

    return PopScope(
      canPop: book == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: PrivacyCover(
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            leading: IconButton(
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              icon: Icon(Icons.arrow_back, color: colors.ink),
              onPressed: () => Navigator.maybePop(context),
            ),
            title: Text(title, style: theme.textTheme.labelLarge),
          ),
          body: SafeArea(
            child: book == null ? _bookList(theme) : _grid(theme, colors),
          ),
        ),
      ),
    );
  }

  Widget _bookList(ThemeData theme) {
    return FutureBuilder(
      future: _books,
      builder: (context, snapshot) {
        if (snapshot.hasError) return _error(theme);
        final books = snapshot.data;
        if (books == null) return const SizedBox.expand();
        return ListView.builder(
          itemCount: books.length,
          itemBuilder: (context, i) => ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 24),
            title: Text(_name(books[i]), style: theme.textTheme.labelLarge),
            onTap: () => _openBook(books[i]),
          ),
        );
      },
    );
  }

  Widget _grid(ThemeData theme, AppColors colors) {
    final verses = _chapter != null;
    return FutureBuilder(
      // A new grid for every step, so old numbers are never shown or tapped.
      key: ValueKey((_book!['book_number'], _chapter)),
      future: _numbers,
      builder: (context, snapshot) {
        if (snapshot.hasError) return _error(theme);
        final numbers = snapshot.data;
        if (numbers == null) return const SizedBox.expand();
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
              child: verses
                  ? SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: _pick,
                        child: Text(
                            widget.hr ? 'CIJELO POGLAVLJE' : 'WHOLE CHAPTER'),
                      ),
                    )
                  : Text(
                      widget.hr ? 'Poglavlje' : 'Chapter',
                      style: theme.textTheme.labelMedium,
                    ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                ),
                itemCount: numbers.length,
                itemBuilder: (context, i) => InkWell(
                  onTap: () =>
                      verses ? _pick(numbers[i]) : _openChapter(numbers[i]),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: Border.all(color: colors.outline),
                      color: colors.surface,
                    ),
                    child: Text(
                      '${numbers[i]}',
                      style: theme.textTheme.labelLarge
                          ?.copyWith(color: colors.ink),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _error(ThemeData theme) => Center(
        child: Text(
          widget.hr
              ? 'Biblija se nije mogla učitati.'
              : 'Could not load the Bible.',
          style: theme.textTheme.labelLarge,
        ),
      );
}
