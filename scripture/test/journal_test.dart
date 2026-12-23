import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:scripture/providers/journal_provider.dart';
import 'package:scripture/providers/verse_provider.dart';
import 'package:scripture/screens/journal_screen.dart';
import 'package:scripture/services/journal_crypto.dart';
import 'package:scripture/services/journal_store.dart';
import 'package:scripture/theme/app_theme.dart';
import 'package:scripture/widgets/pin_entry.dart';

/// Keeps in memory what the real store keeps on the phone.
class _MemoryStore implements JournalStore {
  JournalVault? vault;
  Uint8List? deviceSecret;
  final rows = <int, Uint8List>{};
  (int, DateTime?) attempts = (0, null);
  int _nextId = 1;

  @override
  Future<JournalVault?> readVault() async => vault;
  @override
  Future<void> writeVault(JournalVault value) async => vault = value;
  @override
  Future<Map<int, Uint8List>> readEntries() async => {...rows};
  @override
  Future<int> insertEntry(Uint8List data) async {
    rows[_nextId] = data;
    return _nextId++;
  }

  @override
  Future<void> updateEntry(int id, Uint8List data) async => rows[id] = data;
  @override
  Future<void> deleteEntry(int id) async => rows.remove(id);
  @override
  Future<Uint8List?> readDeviceSecret() async => deviceSecret;
  @override
  Future<void> writeDeviceSecret(Uint8List secret) async =>
      deviceSecret = secret;
  @override
  Future<(int, DateTime?)> readAttempts() async => attempts;
  @override
  Future<void> writeAttempts(int failures, DateTime? lockedUntil) async =>
      attempts = (failures, lockedUntil);
  @override
  Future<void> erase() async {
    vault = null;
    deviceSecret = null;
    rows.clear();
    attempts = (0, null);
  }
}

const _pin = '482913';
const _code = '7KQ2-M9XD-04TB-WZ5H-R8EA';

void main() {
  late _MemoryStore store;

  Future<JournalProvider> restart() async {
    final journal = JournalProvider(store: store);
    await journal.load();
    return journal;
  }

  setUp(() => store = _MemoryStore());

  test('entries survive a restart and are unreadable without the password',
      () async {
    final journal = await restart();
    expect(journal.status, JournalStatus.setup);
    await journal.create(_pin, _code);
    await journal.saveEntry('Hvala na današnjem danu.');

    final stored = utf8.decode(store.rows.values.single, allowMalformed: true);
    expect(stored, isNot(contains('Hvala')));

    final reopened = await restart();
    expect(reopened.status, JournalStatus.locked);
    expect(reopened.entries, isEmpty);
    expect(await reopened.unlock('135790'), PinResult.wrong);
    expect(reopened.isUnlocked, isFalse);
    expect(await reopened.unlock(_pin), PinResult.correct);
    expect(reopened.entries.single.text, 'Hvala na današnjem danu.');
  });

  test('the noted Bible verse is saved, encrypted, with its entry', () async {
    final journal = await restart();
    await journal.create(_pin, _code);
    const ref = VerseRef(
        bookEn: 'Matthew', bookHr: 'Matej', chapter: 4, verse: 13);
    await journal.saveEntry('Thought', ref: ref);

    final stored = utf8.decode(store.rows.values.single, allowMalformed: true);
    expect(stored, isNot(contains('Matthew')));

    final reopened = await restart();
    expect(await reopened.unlock(_pin), PinResult.correct);
    expect(reopened.entries.single.ref, ref);
    expect(reopened.entries.single.ref!.label(true), 'Matej 4:13');
  });

  test('changing the password keeps the entries', () async {
    final journal = await restart();
    await journal.create(_pin, _code);
    await journal.saveEntry('Thought');

    expect(await journal.changePin('135790', '907156'), PinResult.wrong);
    expect(await journal.changePin(_pin, '907156'), PinResult.correct);

    final reopened = await restart();
    expect(await reopened.unlock(_pin), PinResult.wrong);
    expect(await reopened.unlock('907156'), PinResult.correct);
    expect(reopened.entries.single.text, 'Thought');
  });

  test('the recovery code works even after the phone secret is lost',
      () async {
    final journal = await restart();
    await journal.create(_pin, _code);
    await journal.saveEntry('Prayer');
    store.deviceSecret = null;

    final reopened = await restart();
    expect(await reopened.unlock(_pin), PinResult.deviceSecretMissing);
    expect(await reopened.isRecoveryCode('AAAA-AAAA-AAAA-AAAA-AAAA'), isFalse);
    // Lower case, spaces, and O typed for 0.
    expect(await reopened.resetPin('7kq2 m9xd o4tb wz5h r8ea', '907156'), isTrue);
    expect(reopened.entries.single.text, 'Prayer');

    final again = await restart();
    expect(await again.unlock('907156'), PinResult.correct);
  });

  test('five wrong passwords force a wait that a restart does not reset',
      () async {
    final journal = await restart();
    await journal.create(_pin, _code);
    await journal.lock();
    for (var i = 0; i < 5; i++) {
      expect(await journal.unlock('135790'), PinResult.wrong);
    }
    expect(await journal.unlock(_pin), PinResult.waiting);

    final reopened = await restart();
    expect(reopened.lockedUntil, isNotNull);
    expect(await reopened.unlock(_pin), PinResult.waiting);

    store.attempts = (5, DateTime.now().subtract(const Duration(seconds: 1)));
    final later = await restart();
    expect(await later.unlock(_pin), PinResult.correct);
    expect(store.attempts, (0, null));
  });

  test('locking saves the open entry first', () async {
    final journal = await restart();
    await journal.create(_pin, _code);
    journal.beforeLock = () => journal.saveEntry('Unfinished');
    await journal.lock();
    expect(journal.entries, isEmpty);
    journal.beforeLock = null;

    await journal.unlock(_pin);
    expect(journal.entries.single.text, 'Unfinished');
  });

  test('locking while the password is being checked wins', () async {
    final journal = await restart();
    await journal.create(_pin, _code);
    await journal.lock();
    final unlocking = journal.unlock(_pin);
    await journal.lock();
    await unlocking;
    expect(journal.isUnlocked, isFalse);
    expect(journal.entries, isEmpty);
  });

  test('easily guessed passwords are recognised', () {
    for (final pin in ['000000', '123456', '987654']) {
      expect(JournalCrypto.isWeakPin(pin), isTrue, reason: pin);
    }
    for (final pin in ['482913', '112233', '135790']) {
      expect(JournalCrypto.isWeakPin(pin), isFalse, reason: pin);
    }
  });

  testWidgets('the keypad clears a wrong password and opens on the right one',
      (tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final submitted = <String>[];
    var opened = false;
    await tester.pumpWidget(MaterialApp(
      theme: ThemeData(extensions: const [AppColors.light]),
      home: Scaffold(
        body: PinEntry(
          hr: false,
          title: 'Your journal',
          message: 'Enter your password.',
          onSubmit: (pin) async {
            submitted.add(pin);
            return pin == _pin ? PinReply.open : PinReply.reject;
          },
          onOpened: () => opened = true,
        ),
      ),
    ));

    Future<void> type(String pin) async {
      for (final digit in pin.split('')) {
        await tester.ensureVisible(find.text(digit));
        await tester.tap(find.text(digit));
        await tester.pump();
      }
      await tester.pump(const Duration(milliseconds: 250));
      await tester.pumpAndSettle();
    }

    await type('135790');
    expect(opened, isFalse);
    await type(_pin);
    expect(submitted, ['135790', _pin]);
    expect(opened, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the right password leads to the entries', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('scripture/secure_screen'), (_) async => null);
    final journal = (await tester.runAsync(() async {
      final journal = await restart();
      await journal.create(_pin, _code);
      await journal.saveEntry('Hvala.');
      await journal.lock();
      return journal;
    }))!;
    await tester.pumpWidget(MultiProvider(
      providers: [
        ChangeNotifierProvider<JournalProvider>.value(value: journal),
        ChangeNotifierProvider(create: (_) => VerseProvider(language: 'en')),
      ],
      child: MaterialApp(
        theme: ThemeData(extensions: const [AppColors.light]),
        home: const JournalScreen(),
      ),
    ));
    for (final digit in _pin.split('')) {
      await tester.tap(find.text(digit));
      await tester.pump();
    }
    await tester.pump(const Duration(milliseconds: 250));
    // The password is checked in a real isolate.
    for (var i = 0; i < 200 && !journal.isUnlocked; i++) {
      await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)));
      await tester.pump();
    }
    expect(journal.isUnlocked, isTrue);

    await tester.pumpAndSettle();
    expect(find.text('Hvala.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
