import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';

/// The cryptography behind the journal.
///
/// Entries are encrypted with one random *journal key*. That key is stored
/// twice, each copy locked by a different secret:
///  - the password, stretched with Argon2id and mixed with a random secret
///    held in the phone's secure storage. A 6-digit password alone could be
///    guessed offline in no time; without the phone's secret it is useless.
///  - the recovery code, which is random and long enough to stand on its own.
class JournalCrypto {
  JournalCrypto._();

  static final _aes = AesGcm.with256bits();
  static final _random = Random.secure();

  static const pinLength = 6;

  /// No I, L, O or U, so a handwritten code is hard to misread.
  static const _codeAlphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
  static const _codeLength = 20; // 5 bits each: 100 bits

  static Uint8List randomBytes(int length) => Uint8List.fromList(
      [for (var i = 0; i < length; i++) _random.nextInt(256)]);

  static Future<SecretKey> newJournalKey() => _aes.newSecretKey();

  /// A new recovery code, e.g. `7KQ2-M9XD-04TB-WZ5H-R8EA`.
  static String newRecoveryCode() {
    final code = StringBuffer();
    for (var i = 0; i < _codeLength; i++) {
      if (i > 0 && i % 4 == 0) code.write('-');
      code.write(_codeAlphabet[_random.nextInt(_codeAlphabet.length)]);
    }
    return code.toString();
  }

  /// Forgives lower case, missing dashes and look-alike characters.
  static String normalizeRecoveryCode(String input) => input
      .toUpperCase()
      .replaceAll('O', '0')
      .replaceAll(RegExp('[IL]'), '1')
      .replaceAll(RegExp('[^0-9A-Z]'), '');

  /// Repeated digits and straight runs are the first things anyone tries.
  static bool isWeakPin(String pin) {
    final steps = {
      for (var i = 1; i < pin.length; i++)
        pin.codeUnitAt(i) - pin.codeUnitAt(i - 1),
    };
    return steps.length == 1 && steps.single.abs() <= 1;
  }

  /// Deliberately slow, so it runs in its own isolate to keep the animation
  /// smooth.
  static Future<SecretKey> keyFromPin(
      String pin, List<int> deviceSecret, List<int> salt) async {
    final bytes = await Isolate.run(() async {
      final argon2 = Argon2id(
        parallelism: 1,
        memory: 19456, // KiB
        iterations: 2,
        hashLength: 32,
      );
      final key = await argon2.deriveKey(
        secretKey: SecretKey([...utf8.encode(pin), ...deviceSecret]),
        nonce: salt,
      );
      return key.extractBytes();
    });
    return SecretKey(bytes);
  }

  static Future<SecretKey> keyFromRecoveryCode(String code, List<int> salt) =>
      Hkdf(hmac: Hmac.sha256(), outputLength: 32).deriveKey(
        secretKey: SecretKey(utf8.encode(normalizeRecoveryCode(code))),
        nonce: salt,
        info: utf8.encode('scripture journal recovery'),
      );

  static Future<Uint8List> encrypt(List<int> data, SecretKey key) async {
    final box = await _aes.encrypt(data, secretKey: key);
    return Uint8List.fromList(box.concatenation());
  }

  /// Returns null when [key] is not the key [sealed] was encrypted with, or
  /// when the data was altered.
  static Future<List<int>?> decrypt(Uint8List sealed, SecretKey key) async {
    final box = SecretBox.fromConcatenation(sealed,
        nonceLength: 12, macLength: 16);
    try {
      return await _aes.decrypt(box, secretKey: key);
    } on SecretBoxAuthenticationError {
      return null;
    }
  }
}
