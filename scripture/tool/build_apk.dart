// The one way to build the APK, on any computer and in GitHub Actions.
//
// Run from the scripture/ folder:  dart run tool/build_apk.dart
//
// The result is always <repo>/dist/scripture.apk. The version code is the number
// of git commits, so a build from a later commit installs over an earlier one.
import 'dart:io';

Future<void> main() async {
  if (!File('pubspec.yaml').existsSync()) {
    _fail('Run this from the scripture/ folder.');
  }

  // Android only updates an installed app when the signing key is the same.
  // Gradle would silently create a new key here, so stop instead.
  final home =
      Platform.environment[Platform.isWindows ? 'USERPROFILE' : 'HOME'];
  final keystore = File('$home/.android/debug.keystore');
  if (!keystore.existsSync()) {
    _fail('Missing ${keystore.path}. Copy the shared key there first '
        '(see "Signing key" in README.md).');
  }

  // A shallow clone would give a version code that is far too low.
  if (await _git(['rev-parse', '--is-shallow-repository']) == 'true') {
    _fail('This is a shallow clone. Run: git fetch --unshallow');
  }
  final versionCode = await _git(['rev-list', '--count', 'HEAD']);

  await _flutter(['pub', 'get']);
  await _flutter([
    'build',
    'apk',
    '--release',
    // Every current phone is arm64. Leaving out the other processors makes the
    // file far smaller.
    '--target-platform',
    'android-arm64',
    '--build-number',
    versionCode,
  ]);

  Directory('../dist').createSync();
  final apk = File('build/app/outputs/flutter-apk/app-release.apk')
      .copySync('../dist/scripture.apk');
  final megabytes = (apk.lengthSync() / (1024 * 1024)).toStringAsFixed(1);
  stdout.writeln('dist/scripture.apk: $megabytes MB, build $versionCode');
}

Future<String> _git(List<String> arguments) async {
  final result = await Process.run('git', arguments);
  if (result.exitCode != 0) {
    _fail('git ${arguments.join(' ')}: ${result.stderr}');
  }
  return (result.stdout as String).trim();
}

Future<void> _flutter(List<String> arguments) async {
  final process = await Process.start(
    'flutter',
    arguments,
    mode: ProcessStartMode.inheritStdio,
    runInShell: true, // flutter is a .bat file on Windows
  );
  final code = await process.exitCode;
  if (code != 0) _fail('flutter ${arguments.join(' ')} failed ($code).');
}

Never _fail(String message) {
  stderr.writeln(message);
  exit(1);
}
