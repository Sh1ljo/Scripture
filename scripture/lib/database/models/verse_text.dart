// Display clean-up for verse text coming out of the Bible database.
//
// The KJV breaks long sentences across verses, so many verses end in a comma,
// semicolon or colon ("... and the Lord is with thee,"). On their own they read
// like cut-off fragments, so when a verse is shown by itself we close it with a
// full stop instead.

// Acrostic markers some Croatian psalms carry in the text, e.g. "$ALEF", "$ŠIN".
final RegExp _acrosticMarker = RegExp(r'\s*\$\p{L}+\s*', unicode: true);

final RegExp _whitespace = RegExp(r'\s+');

// Dangling punctuation at the end, optionally followed by closing quotes or
// brackets:  `love,`  `love;"`  `love: `  `love -`
final RegExp _danglingEnd = RegExp(r'[,;:\-–—\s]+(["”’\x27)\]]*)$');

final RegExp _endsLikeASentence = RegExp(r'[.!?…]["”’\x27)\]»]*$');

String cleanVerseText(String raw) {
  var text = raw.replaceAll(_acrosticMarker, ' ');
  text = text.replaceAll(_whitespace, ' ').trim();
  if (text.isEmpty) return text;

  text = text.replaceFirstMapped(_danglingEnd, (m) => '.${m[1]}');

  // Ends on a word or a number (some Croatian verses have no final mark).
  if (!_endsLikeASentence.hasMatch(text) &&
      RegExp(r'[\p{L}\p{N}]$', unicode: true).hasMatch(text)) {
    text = '$text.';
  }
  return text;
}
