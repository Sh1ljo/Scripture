import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../database/database_helper.dart';
import '../providers/verse_provider.dart';
import '../theme/app_theme.dart';
import 'reader_screen.dart';

/// Grid of chapters for a given Bible book.
class ChapterPickerScreen extends StatefulWidget {
  final Map<String, dynamic> book;

  const ChapterPickerScreen({super.key, required this.book});

  @override
  State<ChapterPickerScreen> createState() => _ChapterPickerScreenState();
}

class _ChapterPickerScreenState extends State<ChapterPickerScreen> {
  List<int> _chapters = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadChapters();
  }

  Future<void> _loadChapters() async {
    final chapters = await DatabaseHelper.instance
        .getChapters(widget.book['book_name_en'] as String);
    if (mounted) {
      setState(() {
        _chapters = chapters;
        _loading = false;
      });
    }
  }

  void _openChapter(int chapter) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ReaderScreen(
          bookNameEn: widget.book['book_name_en'] as String,
          bookNameHr: widget.book['book_name_hr'] as String,
          chapter: chapter,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hr = context.watch<VerseProvider>().currentLanguage == 'hr';
    final bookName = hr
        ? (widget.book['book_name_hr'] as String)
        : (widget.book['book_name_en'] as String);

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
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: context.colors.ink),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              bookName,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 20,
                letterSpacing: 2.0,
                fontWeight: FontWeight.w400,
              ),
            ),
            centerTitle: true,
          ),
        ),
      ),
      body: SafeArea(
        child: _loading
            ? Center(
                child: CircularProgressIndicator(color: context.colors.ink))
            : GridView.builder(
                padding: const EdgeInsets.all(24),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 6,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 1.0,
                ),
                itemCount: _chapters.length,
                itemBuilder: (context, index) {
                  final ch = _chapters[index];
                  return InkWell(
                    onTap: () => _openChapter(ch),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: context.colors.outline),
                        color: context.colors.surface,
                      ),
                      child: Center(
                        child: Text(
                          '$ch',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: context.colors.ink,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
