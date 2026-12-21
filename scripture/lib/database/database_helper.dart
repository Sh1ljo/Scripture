import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../services/curated_verses.dart';
import 'models/verse.dart';
import 'models/reading_segment.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bible.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    // Check if the database exists in the local directory
    final exists = await databaseExists(path);

    if (!exists) {
      // Copy from assets
      try {
        await Directory(dirname(path)).create(recursive: true);
        ByteData data = await rootBundle.load(join('assets', filePath));
        List<int> bytes =
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
        await File(path).writeAsBytes(bytes, flush: true);
      } catch (e) {
        debugPrint("Error copying database from assets: $e");
      }
    }

    return await openDatabase(path, version: 1);
  }

  /// A stable "verse of the day": walks through [curatedIds] in a fixed
  /// shuffled order, one verse per day, so everyone sees the same verse all
  /// day and a verse doesn't come back until the whole list has been used.
  Future<Verse?> getDailyVerse(int dayEpoch,
      {required List<int> curatedIds}) async {
    if (curatedIds.isEmpty) return null;
    final order = List<int>.of(curatedIds)..shuffle(Random(20250101));
    return getVerseById(order[dayEpoch % order.length]);
  }

  // Get the total number of verses in the database
  Future<int> getVerseCount() async {
    final db = await database;
    final result =
        await db.rawQuery('SELECT COUNT(*) as count FROM bible_table');
    if (result.isNotEmpty) {
      return result.first['count'] as int;
    }
    return 0;
  }

  // Fetch verse by ID
  Future<Verse?> getVerseById(int id) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'bible_table',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (maps.isNotEmpty) {
      return CuratedVerses.instance.apply(Verse.fromMap(maps.first));
    }
    return null;
  }

  // Add verse to favorites
  Future<int> addFavorite(int verseId) async {
    final db = await database;
    return await db.insert(
      'favorites',
      {'verse_id': verseId},
      conflictAlgorithm: ConflictAlgorithm.ignore,
    );
  }

  // Remove verse from favorites
  Future<int> removeFavorite(int verseId) async {
    final db = await database;
    return await db.delete(
      'favorites',
      where: 'verse_id = ?',
      whereArgs: [verseId],
    );
  }

  // Check if verse is favorite
  Future<bool> isFavorite(int verseId) async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'favorites',
      where: 'verse_id = ?',
      whereArgs: [verseId],
      limit: 1,
    );
    return maps.isNotEmpty;
  }

  // ----- Reading plan -----

  // Total number of days in the reading plan.
  Future<int> getPlanLength() async {
    final db = await database;
    final result =
        await db.rawQuery('SELECT MAX(day) as max FROM reading_plan');
    if (result.isNotEmpty && result.first['max'] != null) {
      return result.first['max'] as int;
    }
    return 0;
  }

  // The three reading segments (ot, nt, psalm) for a given day.
  Future<List<ReadingSegment>> getPlanForDay(int day) async {
    final db = await database;
    final maps = await db.query(
      'reading_plan',
      where: 'day = ?',
      whereArgs: [day],
    );
    final segments = maps.map((m) => ReadingSegment.fromMap(m)).toList();
    // Stable display order: OT, NT, Psalm.
    const order = {'ot': 0, 'nt': 1, 'psalm': 2};
    segments.sort((a, b) => (order[a.stream] ?? 99) - (order[b.stream] ?? 99));
    return segments;
  }

  // All verses belonging to a reading segment, in canonical order.
  // The OT stream excludes Psalms (book 19) so a passage that spans the
  // Job -> Proverbs boundary never bleeds Psalm verses into the reading.
  Future<List<Verse>> getPassageVerses(ReadingSegment segment) async {
    final db = await database;
    final psalmFilter = segment.stream == 'ot' ? 'AND book_number != 19' : '';
    final maps = await db.rawQuery(
      'SELECT * FROM bible_table '
      'WHERE id BETWEEN ? AND ? $psalmFilter ORDER BY id',
      [segment.startId, segment.endId],
    );
    return maps.map((m) => Verse.fromMap(m)).toList();
  }

  // Completed reading segments for an explicit set of plan days, day DESC.
  // Days may be finished out of order, so the caller supplies the exact ones.
  Future<Map<int, List<ReadingSegment>>> getSegmentsForDays(
      Iterable<int> days) async {
    final wanted = days.where((d) => d > 0).toSet().toList()..sort();
    if (wanted.isEmpty) return {};

    final db = await database;
    const order = {'ot': 0, 'nt': 1, 'psalm': 2};
    final result = <int, List<ReadingSegment>>{};

    // Keep each query well under SQLite's bound-variable limit.
    const chunk = 400;
    for (var start = 0; start < wanted.length; start += chunk) {
      final slice = wanted.sublist(start, min(start + chunk, wanted.length));
      final placeholders = List.filled(slice.length, '?').join(',');
      final maps = await db.rawQuery(
        'SELECT * FROM reading_plan WHERE day IN ($placeholders) '
        'ORDER BY day DESC',
        slice,
      );
      for (final m in maps) {
        final seg = ReadingSegment.fromMap(m);
        result.putIfAbsent(seg.day, () => []).add(seg);
      }
    }

    for (final segs in result.values) {
      segs.sort((a, b) => (order[a.stream] ?? 99) - (order[b.stream] ?? 99));
    }
    return result;
  }

  // ----- Bible browser / reader -----

  /// Get all distinct books ordered canonically (1-66).
  Future<List<Map<String, dynamic>>> getBooks() async {
    final db = await database;
    return await db.rawQuery('''
      SELECT DISTINCT book_number, book_name_en, book_name_hr
      FROM bible_table ORDER BY book_number
    ''');
  }

  /// Get all chapters for a given book.
  Future<List<int>> getChapters(String bookNameEn) async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT DISTINCT chapter FROM bible_table
      WHERE book_name_en = ? ORDER BY chapter
    ''', [bookNameEn]);
    return result.map((r) => r['chapter'] as int).toList();
  }

  /// Get all verses for a specific book + chapter, in verse order.
  Future<List<Verse>> getChapterVerses(String bookNameEn, int chapter) async {
    final db = await database;
    final maps = await db.query(
      'bible_table',
      where: 'book_name_en = ? AND chapter = ?',
      whereArgs: [bookNameEn, chapter],
      orderBy: 'verse',
    );
    return maps.map((m) => Verse.fromMap(m)).toList();
  }

  /// Full-text search across verse text. Returns up to [limit] results.
  Future<List<Verse>> searchVerses(String query,
      {String lang = 'en', int limit = 200}) async {
    if (query.trim().isEmpty) return [];
    final db = await database;
    final textCol = lang == 'hr' ? 'text_hr' : 'text_en';
    final maps = await db.rawQuery('''
      SELECT * FROM bible_table
      WHERE $textCol LIKE ? ORDER BY book_number, chapter, verse
      LIMIT ?
    ''', ['%$query%', limit]);
    return maps.map((m) => Verse.fromMap(m)).toList();
  }

  // Delete all favorites from the database (used by app reset)
  Future<void> clearFavorites() async {
    final db = await database;
    await db.delete('favorites');
  }

  // Get all favorite verses
  Future<List<Verse>> getFavorites() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.rawQuery('''
      SELECT b.* FROM bible_table b
      INNER JOIN favorites f ON b.id = f.verse_id
    ''');

    return maps
        .map((map) => CuratedVerses.instance.apply(Verse.fromMap(map)))
        .toList();
  }
}
