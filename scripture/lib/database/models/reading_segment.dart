/// One stream's reading for a given day of the plan
/// (e.g. the Old Testament passage, or the daily Psalm).
class ReadingSegment {
  /// 'ot' (Old Testament excl. Psalms), 'nt' (New Testament), or 'psalm'.
  final String stream;
  final int day;
  final int startId;
  final int endId;
  final String refEn;
  final String refHr;

  const ReadingSegment({
    required this.stream,
    required this.day,
    required this.startId,
    required this.endId,
    required this.refEn,
    required this.refHr,
  });

  factory ReadingSegment.fromMap(Map<String, dynamic> map) {
    return ReadingSegment(
      stream: map['stream'] as String,
      day: map['day'] as int,
      startId: map['start_id'] as int,
      endId: map['end_id'] as int,
      refEn: map['ref_en'] as String,
      refHr: map['ref_hr'] as String,
    );
  }

  /// Passage reference label, localized ("Genesis 1:1 - 2:25").
  String reference(String lang) => lang.toLowerCase() == 'hr' ? refHr : refEn;

  /// Stream heading, localized ("Old Testament" / "Stari zavjet").
  String title(String lang) {
    final hr = lang.toLowerCase() == 'hr';
    switch (stream) {
      case 'ot':
        return hr ? 'Stari zavjet' : 'Old Testament';
      case 'nt':
        return hr ? 'Novi zavjet' : 'New Testament';
      case 'psalm':
        return hr ? 'Psalam' : 'Psalm';
      default:
        return stream;
    }
  }
}
