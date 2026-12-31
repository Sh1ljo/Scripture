import 'dart:math' as math;

import 'package:shared_preferences/shared_preferences.dart';
import 'picture_bible.dart';

/// Where the reader is in the picture Bible.
class PictureBookmark {
  static const _slideKey = 'picture_bible_slide';
  static const _finishedKey = 'picture_bible_finished';

  /// An index in [pictureSlides].
  final int page;

  /// Whether the reader has already come to the end once.
  final bool finished;

  const PictureBookmark(this.page, {this.finished = false});

  static Future<PictureBookmark> load() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getString(_slideKey);
    return PictureBookmark(
      math.max(0, pictureSlides.indexWhere((slide) => slide.id == id)),
      finished: prefs.getBool(_finishedKey) ?? false,
    );
  }

  static Future<void> save(int page) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_slideKey, pictureSlides[page].id);
  }

  /// The next reading begins at the first page again.
  static Future<void> finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_finishedKey, true);
    await prefs.remove(_slideKey);
  }
}
