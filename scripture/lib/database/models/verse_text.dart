// Display clean-up for verse text coming out of the Bible database.
//
// The KJV breaks long sentences across verses, so many verses end in a comma,
// semicolon or colon ("... and the Lord is with thee,"). On their own they read
// like cut-off fragments, so when a verse is shown by itself we close it with a
// full stop instead. For the same reason a verse may start mid-sentence with a
// small letter, so the first letter is always capitalised.

// Acrostic markers some Croatian psalms carry in the text, e.g. "$ALEF", "$ŠIN".
final RegExp _acrosticMarker = RegExp(r'\s*\$\p{L}+\s*', unicode: true);

final RegExp _whitespace = RegExp(r'\s+');

// Dangling punctuation at the end, optionally followed by closing quotes or
// brackets:  `love,`  `love;"`  `love: `  `love -`
final RegExp _danglingEnd = RegExp(r'[,;:\-–—\s]+(["”’\x27)\]]*)$');

final RegExp _endsLikeASentence = RegExp(r'[.!?…]["”’\x27)\]»]*$');

final RegExp _firstLetter = RegExp(r'^([^\p{L}\p{N}]*)(\p{L})', unicode: true);

// Damage in the Croatian source text. The database is only copied on first
// launch and also holds the favorites, so it is repaired while reading.
//
// Characters that got inside words: "tÓa", "narodÄa", "p§iće".
final RegExp _strayInWord = RegExp('[ÓÄ§]');

// Junk glued to the end of a few verses, e.g. "÷ISUSA".
final RegExp _strayTail = RegExp(r'\s*[÷Ç].*$', dotAll: true);

// Section headings glued to the end: "... zvanog Marko. MISIJSKO PUTOVANJE".
final RegExp _headingTail = RegExp(r'([.!?])\s+[A-ZČĆŽŠĐ ]{4,}$');

// Hebrew verse numbers and part markers: "[ (Psalms 42:12) ... ]", "[6a]",
// "[4:1]". Only the marker goes, the verse text inside the brackets stays.
final RegExp _numberMarker = RegExp(
  r'\[\s*\([^)]*\d\)|\[\d+[a-z]\]|\[\d+:\d+\]|[\[\]]',
);

final RegExp _anyLetter = RegExp(r'\p{L}', unicode: true);

/// Removes the damage listed above. Returns an empty string when the verse is
/// only a placeholder ("#", "/"), so the other language is shown instead.
String repairCroatianText(String raw) {
  final text = raw
      .replaceAll(_acrosticMarker, ' ')
      .replaceFirst(_strayTail, '')
      .replaceAll(_strayInWord, '')
      .replaceAll(_numberMarker, ' ')
      .replaceAll(_whitespace, ' ')
      .trim()
      .replaceFirstMapped(_headingTail, (m) => m[1]!);
  return _anyLetter.hasMatch(text) ? text : '';
}

String cleanVerseText(String raw) {
  var text = raw.replaceAll(_acrosticMarker, ' ');
  text = text.replaceAll(_whitespace, ' ').trim();
  if (text.isEmpty) return text;

  final dangling = _danglingEnd.firstMatch(text);
  if (dangling != null) {
    final body = text.substring(0, dangling.start);
    final stop = _endsLikeASentence.hasMatch(body) ? '' : '.';
    text = '$body$stop${dangling[1]}';
  }

  // Ends on a word or a number (some Croatian verses have no final mark).
  if (!_endsLikeASentence.hasMatch(text) &&
      RegExp(r'[\p{L}\p{N}]$', unicode: true).hasMatch(text)) {
    text = '$text.';
  }
  return text.replaceFirstMapped(
    _firstLetter,
    (m) => '${m[1]}${m[2]!.toUpperCase()}',
  );
}
