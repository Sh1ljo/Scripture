import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

/// The two locked copies of the journal key (see JournalCrypto).
class JournalVault {
  final Uint8List pinSalt;
  final Uint8List pinLockedKey;
  final Uint8List recoverySalt;
  final Uint8List recoveryLockedKey;

  const JournalVault({
    required this.pinSalt,
    required this.pinLockedKey,
    required this.recoverySalt,
    required this.recoveryLockedKey,
  });
}

/// Reads and writes the journal. Everything passed to the database here is
/// already encrypted; it has its own file so bible.db stays replaceable.
class JournalStore {
  static const _deviceSecretKey = 'journal_device_secret';
  static const _failuresKey = 'journal_failures';
  static const _lockedUntilKey = 'journal_locked_until';

  static const _secure = FlutterSecureStorage(
    // A backup restored on another phone brings values its hardware can't
    // decrypt. Treat those as missing; the recovery code still works.
    aOptions: AndroidOptions(resetOnError: true),
    iOptions: IOSOptions(
      accessibility: KeychainAccessibility.unlocked_this_device,
    ),
  );

  Future<Database>? _database;

  Future<Database> _open() async => openDatabase(
        join(await getDatabasesPath(), 'journal.db'),
        version: 1,
        onCreate: (db, _) async {
          await db.execute('''
            CREATE TABLE vault (
              id INTEGER PRIMARY KEY CHECK (id = 1),
              pin_salt BLOB NOT NULL,
              pin_locked_key BLOB NOT NULL,
              recovery_salt BLOB NOT NULL,
              recovery_locked_key BLOB NOT NULL
            )
          ''');
          await db.execute('''
            CREATE TABLE entries (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              data BLOB NOT NULL
            )
          ''');
        },
      );

  Future<Database> get _db async {
    try {
      return await (_database ??= _open());
    } catch (_) {
      _database = null; // let the next call try again
      rethrow;
    }
  }

  Future<JournalVault?> readVault() async {
    final rows = await (await _db).query('vault', limit: 1);
    if (rows.isEmpty) return null;
    final row = rows.first;
    return JournalVault(
      pinSalt: row['pin_salt'] as Uint8List,
      pinLockedKey: row['pin_locked_key'] as Uint8List,
      recoverySalt: row['recovery_salt'] as Uint8List,
      recoveryLockedKey: row['recovery_locked_key'] as Uint8List,
    );
  }

  Future<void> writeVault(JournalVault vault) async {
    await (await _db).insert(
      'vault',
      {
        'id': 1,
        'pin_salt': vault.pinSalt,
        'pin_locked_key': vault.pinLockedKey,
        'recovery_salt': vault.recoverySalt,
        'recovery_locked_key': vault.recoveryLockedKey,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<Map<int, Uint8List>> readEntries() async {
    final rows = await (await _db).query('entries');
    return {
      for (final row in rows) row['id'] as int: row['data'] as Uint8List,
    };
  }

  Future<int> insertEntry(Uint8List data) async =>
      (await _db).insert('entries', {'data': data});

  Future<void> updateEntry(int id, Uint8List data) async {
    await (await _db)
        .update('entries', {'data': data}, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> deleteEntry(int id) async {
    await (await _db).delete('entries', where: 'id = ?', whereArgs: [id]);
  }

  Future<Uint8List?> readDeviceSecret() async {
    final value = await _secure.read(key: _deviceSecretKey);
    return value == null ? null : base64Decode(value);
  }

  Future<void> writeDeviceSecret(Uint8List secret) =>
      _secure.write(key: _deviceSecretKey, value: base64Encode(secret));

  Future<(int, DateTime?)> readAttempts() async {
    final failures = await _secure.read(key: _failuresKey);
    final until = await _secure.read(key: _lockedUntilKey);
    return (
      failures == null ? 0 : int.parse(failures),
      until == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(int.parse(until)),
    );
  }

  Future<void> writeAttempts(int failures, DateTime? lockedUntil) async {
    await _secure.write(key: _failuresKey, value: '$failures');
    if (lockedUntil == null) {
      await _secure.delete(key: _lockedUntilKey);
    } else {
      await _secure.write(
        key: _lockedUntilKey,
        value: '${lockedUntil.millisecondsSinceEpoch}',
      );
    }
  }

  /// Deletes every entry and every key.
  Future<void> erase() async {
    await (await _db).transaction((txn) async {
      await txn.delete('entries');
      await txn.delete('vault');
    });
    await _secure.delete(key: _deviceSecretKey);
    await _secure.delete(key: _failuresKey);
    await _secure.delete(key: _lockedUntilKey);
  }
}
