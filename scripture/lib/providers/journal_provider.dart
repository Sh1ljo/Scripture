import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter/foundation.dart';
import '../services/journal_crypto.dart';
import '../services/journal_store.dart';

enum JournalStatus {
  /// Not read from storage yet.
  loading,

  /// No password has been set.
  setup,
  locked,
  unlocked,
}

enum PinResult {
  correct,
  wrong,

  /// Too many wrong attempts; see [JournalProvider.lockedUntil].
  waiting,

  /// The phone's secret is gone (e.g. restored from a backup), so no password
  /// can work any more. Only the recovery code can open the journal.
  deviceSecretMissing,
}

/// The Bible passage noted with an entry: a verse, or a whole chapter when
/// [verse] is null.
class VerseRef {
  final String bookEn;
  final String bookHr;
  final int chapter;
  final int? verse;

  const VerseRef({
    required this.bookEn,
    required this.bookHr,
    required this.chapter,
    this.verse,
  });

  factory VerseRef.fromJson(Map<String, dynamic> json) => VerseRef(
        bookEn: json['en'] as String,
        bookHr: json['hr'] as String,
        chapter: json['ch'] as int,
        verse: json['v'] as int?,
      );

  Map<String, dynamic> toJson() =>
      {'en': bookEn, 'hr': bookHr, 'ch': chapter, 'v': verse};

  /// "Matthew 4:13" or "Psalms 23".
  String label(bool hr) =>
      '${hr ? bookHr : bookEn} $chapter${verse == null ? '' : ':$verse'}';

  @override
  bool operator ==(Object other) =>
      other is VerseRef &&
      other.bookEn == bookEn &&
      other.chapter == chapter &&
      other.verse == verse;

  @override
  int get hashCode => Object.hash(bookEn, chapter, verse);
}

class JournalEntry {
  final int id;
  final DateTime createdAt;
  final String text;
  final VerseRef? ref;

  const JournalEntry({
    required this.id,
    required this.createdAt,
    required this.text,
    this.ref,
  });
}

/// The password-protected journal. The key and the readable entries exist in
/// memory only while it is unlocked.
class JournalProvider with ChangeNotifier {
  final JournalStore _store;

  JournalProvider({JournalStore? store}) : _store = store ?? JournalStore();

  static const _freeAttempts = 5;
  static const _delays = [
    Duration(seconds: 30),
    Duration(minutes: 1),
    Duration(minutes: 5),
    Duration(minutes: 15),
    Duration(hours: 1),
  ];

  JournalStatus _status = JournalStatus.loading;
  JournalVault? _vault;
  SecretKey? _key;
  List<JournalEntry> _entries = const [];
  int _unreadable = 0;
  int _failures = 0;
  DateTime? _lockedUntil;

  /// Counts lock requests, so an unlock that finishes after the app went to
  /// the background is thrown away.
  int _lockRequests = 0;
  Future<void>? _locking;

  /// Set by the open editor: saves its text before the key is dropped.
  Future<void> Function()? beforeLock;

  JournalStatus get status => _status;
  bool get isUnlocked => _status == JournalStatus.unlocked;
  bool get hasPassword => _vault != null;

  /// Newest first.
  List<JournalEntry> get entries => _entries;

  /// Entries that could not be decrypted (damaged storage).
  int get unreadableEntries => _unreadable;

  /// When the next attempt is allowed, or null if it is allowed now.
  DateTime? get lockedUntil {
    final until = _lockedUntil;
    return until != null && until.isAfter(DateTime.now()) ? until : null;
  }

  Future<void> load() async {
    final vault = await _store.readVault();
    final (failures, until) = await _store.readAttempts();
    _vault = vault;
    _failures = failures;
    _lockedUntil = until;
    _status = vault == null ? JournalStatus.setup : JournalStatus.locked;
    notifyListeners();
  }

  /// Creates the journal and leaves it unlocked.
  Future<void> create(String pin, String recoveryCode) async {
    final key = await JournalCrypto.newJournalKey();
    final deviceSecret = JournalCrypto.randomBytes(32);
    final recoverySalt = JournalCrypto.randomBytes(16);
    final recoveryKey =
        await JournalCrypto.keyFromRecoveryCode(recoveryCode, recoverySalt);
    final pinSalt = JournalCrypto.randomBytes(16);
    final pinKey =
        await JournalCrypto.keyFromPin(pin, deviceSecret, pinSalt);
    final keyBytes = await key.extractBytes();
    final vault = JournalVault(
      pinSalt: pinSalt,
      pinLockedKey: await JournalCrypto.encrypt(keyBytes, pinKey),
      recoverySalt: recoverySalt,
      recoveryLockedKey: await JournalCrypto.encrypt(keyBytes, recoveryKey),
    );

    await _store.writeDeviceSecret(deviceSecret);
    await _clearAttempts();
    await _store.writeVault(vault);
    _vault = vault;
    await _openWith(key, _lockRequests);
  }

  Future<PinResult> unlock(String pin) async {
    final request = _lockRequests;
    final (result, key) = await _checkPin(pin);
    if (key != null) await _openWith(key, request);
    return result;
  }

  Future<PinResult> verifyPin(String pin) async => (await _checkPin(pin)).$1;

  Future<PinResult> changePin(String currentPin, String newPin) async {
    final (result, key) = await _checkPin(currentPin);
    if (key != null) await _setPin(newPin, key);
    return result;
  }

  Future<bool> isRecoveryCode(String code) async =>
      await _keyFromRecoveryCode(code) != null;

  /// Sets a new password using the recovery code and unlocks the journal.
  /// The recovery code stays the same. Returns false if the code is wrong.
  Future<bool> resetPin(String recoveryCode, String newPin) async {
    final request = _lockRequests;
    final key = await _keyFromRecoveryCode(recoveryCode);
    if (key == null) return false;
    await _setPin(newPin, key);
    await _clearAttempts();
    await _openWith(key, request);
    return true;
  }

  /// Saves any open text, then forgets the key. If that save fails the journal
  /// stays unlocked, because locking would throw the text away.
  Future<void> lock() {
    _lockRequests++;
    if (!isUnlocked) return Future.value();
    return _locking ??= _lock().whenComplete(() => _locking = null);
  }

  Future<void> _lock() async {
    try {
      await beforeLock?.call();
    } catch (e, st) {
      debugPrint('Journal not locked, saving the entry failed: $e\n$st');
      return;
    }
    // It may have been erased while the entry was being saved.
    if (!isUnlocked) return;
    _key = null;
    _entries = const [];
    _unreadable = 0;
    _status = JournalStatus.locked;
    notifyListeners();
  }

  /// Deletes the whole journal, password included.
  Future<void> erase() async {
    await _store.erase();
    _vault = null;
    _key = null;
    _entries = const [];
    _unreadable = 0;
    _failures = 0;
    _lockedUntil = null;
    _status = JournalStatus.setup;
    notifyListeners();
  }

  /// Adds an entry, or replaces the text and passage of [existing].
  Future<JournalEntry> saveEntry(String text,
      {VerseRef? ref, JournalEntry? existing}) async {
    final key = _requireKey();
    final createdAt = existing?.createdAt ?? DateTime.now();
    final data = await JournalCrypto.encrypt(
      utf8.encode(jsonEncode({
        'at': createdAt.millisecondsSinceEpoch,
        'text': text,
        if (ref != null) 'ref': ref.toJson(),
      })),
      key,
    );
    final int id;
    if (existing == null) {
      id = await _store.insertEntry(data);
    } else {
      id = existing.id;
      await _store.updateEntry(id, data);
    }
    final entry =
        JournalEntry(id: id, createdAt: createdAt, text: text, ref: ref);
    if (isUnlocked) {
      _entries = _sorted([..._entries.where((e) => e.id != id), entry]);
      notifyListeners();
    }
    return entry;
  }

  Future<void> deleteEntry(JournalEntry entry) async {
    _requireKey();
    await _store.deleteEntry(entry.id);
    _entries = [..._entries.where((e) => e.id != entry.id)];
    notifyListeners();
  }

  SecretKey _requireKey() {
    final key = _key;
    if (key == null) throw StateError('The journal is locked.');
    return key;
  }

  Future<(PinResult, SecretKey?)> _checkPin(String pin) async {
    if (lockedUntil != null) return (PinResult.waiting, null);
    final vault = _vault!;
    final deviceSecret = await _store.readDeviceSecret();
    if (deviceSecret == null) return (PinResult.deviceSecretMissing, null);

    // Count the attempt before checking it, so closing the app at the right
    // moment doesn't buy a free guess.
    _failures++;
    if (_failures >= _freeAttempts) {
      final step = (_failures - _freeAttempts).clamp(0, _delays.length - 1);
      _lockedUntil = DateTime.now().add(_delays[step]);
    }
    await _store.writeAttempts(_failures, _lockedUntil);

    final pinKey =
        await JournalCrypto.keyFromPin(pin, deviceSecret, vault.pinSalt);
    final bytes = await JournalCrypto.decrypt(vault.pinLockedKey, pinKey);
    if (bytes == null) return (PinResult.wrong, null);
    await _clearAttempts();
    return (PinResult.correct, SecretKey(bytes));
  }

  Future<SecretKey?> _keyFromRecoveryCode(String code) async {
    final vault = _vault!;
    final recoveryKey =
        await JournalCrypto.keyFromRecoveryCode(code, vault.recoverySalt);
    final bytes =
        await JournalCrypto.decrypt(vault.recoveryLockedKey, recoveryKey);
    return bytes == null ? null : SecretKey(bytes);
  }

  Future<void> _setPin(String pin, SecretKey key) async {
    final vault = _vault!;
    var deviceSecret = await _store.readDeviceSecret();
    if (deviceSecret == null) {
      deviceSecret = JournalCrypto.randomBytes(32);
      await _store.writeDeviceSecret(deviceSecret);
    }
    final salt = JournalCrypto.randomBytes(16);
    final pinKey = await JournalCrypto.keyFromPin(pin, deviceSecret, salt);
    final updated = JournalVault(
      pinSalt: salt,
      pinLockedKey:
          await JournalCrypto.encrypt(await key.extractBytes(), pinKey),
      recoverySalt: vault.recoverySalt,
      recoveryLockedKey: vault.recoveryLockedKey,
    );
    await _store.writeVault(updated);
    _vault = updated;
  }

  Future<void> _clearAttempts() async {
    _failures = 0;
    _lockedUntil = null;
    await _store.writeAttempts(0, null);
  }

  Future<void> _openWith(SecretKey key, int request) async {
    final entries = <JournalEntry>[];
    var unreadable = 0;
    for (final MapEntry(key: id, value: data)
        in (await _store.readEntries()).entries) {
      final bytes = await JournalCrypto.decrypt(data, key);
      if (bytes == null) {
        unreadable++;
        continue;
      }
      final json = jsonDecode(utf8.decode(bytes)) as Map<String, dynamic>;
      entries.add(JournalEntry(
        id: id,
        createdAt: DateTime.fromMillisecondsSinceEpoch(json['at'] as int),
        text: json['text'] as String,
        ref: json['ref'] == null
            ? null
            : VerseRef.fromJson(json['ref'] as Map<String, dynamic>),
      ));
    }
    if (request != _lockRequests) {
      // Locked again in the meantime.
      _status = JournalStatus.locked;
    } else {
      _key = key;
      _entries = _sorted(entries);
      _unreadable = unreadable;
      _status = JournalStatus.unlocked;
    }
    notifyListeners();
  }

  static List<JournalEntry> _sorted(List<JournalEntry> entries) =>
      entries..sort((a, b) => b.createdAt.compareTo(a.createdAt));
}
