import 'verse_text.dart';

class Verse {
  final int id;
  final String bookNameEn;
  final String bookNameHr;
  final int chapter;
  final int verse;

  /// Last verse when this entry spans a short passage ("Romans 8:38-39"),
  /// otherwise null.
  final int? endVerse;

  /// "51:12" when Croatian Bibles number this verse differently from the KJV,
  /// otherwise null.
  final String? hrRef;
  final String textEn;
  final String textHr;

  Verse({
    required this.id,
    required this.bookNameEn,
    required this.bookNameHr,
    required this.chapter,
    required this.verse,
    this.endVerse,
    this.hrRef,
    required this.textEn,
    required this.textHr,
  });

  factory Verse.fromMap(Map<String, dynamic> map) {
    return Verse(
      id: map['id'] as int,
      bookNameEn: map['book_name_en'] as String,
      bookNameHr: map['book_name_hr'] as String,
      chapter: map['chapter'] as int,
      verse: map['verse'] as int,
      textEn: map['text_en'] as String,
      textHr: repairCroatianText(map['text_hr'] as String),
    );
  }

  Verse copyWith({
    String? textEn,
    String? textHr,
    int? endVerse,
    String? hrRef,
  }) {
    return Verse(
      id: id,
      bookNameEn: bookNameEn,
      bookNameHr: bookNameHr,
      chapter: chapter,
      verse: verse,
      endVerse: endVerse ?? this.endVerse,
      hrRef: hrRef ?? this.hrRef,
      textEn: textEn ?? this.textEn,
      textHr: textHr ?? this.textHr,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'book_name_en': bookNameEn,
      'book_name_hr': bookNameHr,
      'chapter': chapter,
      'verse': verse,
      'text_en': textEn,
      'text_hr': textHr,
    };
  }

  // Get book name based on language selection
  String getBookName(String lang) {
    return lang.toLowerCase() == 'hr' ? bookNameHr : bookNameEn;
  }

  // Get verse text based on language selection
  String getText(String lang) {
    return lang.toLowerCase() == 'hr' ? textHr : textEn;
  }

  // Like getText, but falls back to the other language when the chosen one is
  // empty (a handful of verses exist in only one translation).
  String getTextWithFallback(String lang) {
    final primary = getText(lang);
    if (primary.isNotEmpty) return primary;
    return lang.toLowerCase() == 'hr' ? textEn : textHr;
  }

  // The text as it should look when a verse is shown on its own: no dangling
  // comma/semicolon at the end, no stray acrostic markers, and always a capital
  // first letter.
  String getDisplayText(String lang) {
    return cleanVerseText(getTextWithFallback(lang));
  }

  // Format reference: "John 3:16", "Ivan 3:16" or "Romans 8:38–39"
  String getReference(String lang) {
    final hrRef = this.hrRef;
    if (hrRef != null && lang.toLowerCase() == 'hr') return '$bookNameHr $hrRef';
    final end = endVerse;
    final span = (end != null && end > verse) ? '–$end' : '';
    return '${getBookName(lang)} $chapter:$verse$span';
  }
}
