# Scripture

An offline Bible, prayer and journal app in Croatian and English (Flutter).
The app itself is in [`scripture/`](scripture/).

## Install or update on a phone

Open this link on the phone and install the file. It always points to the newest
version, and installing it over the old one keeps your data:

<https://github.com/Sh1ljo/Scripture/releases/latest/download/scripture.apk>

GitHub builds that file after every push to `main`
([`apk.yml`](.github/workflows/apk.yml)). It is for arm64 phones, which is nearly
every Android phone still in use.

## Build it yourself

You need Flutter 3.27.1, Java 17 and the signing key (below).

```
cd scripture
dart run tool/build_apk.dart
```

The result is always `dist/scripture.apk`. To install it over USB, from the
repository root:

```
adb install -r dist/scripture.apk
```

Build output stays out of git. `cd scripture`, then `flutter clean`, frees the space it takes.

## Signing key

Android updates an app only if the new APK is signed with the same key as the
installed one. Otherwise the app has to be uninstalled first, **which deletes the
journal and all progress**.

The key is the `debug.keystore` of the computer that built the version already on
the phone: `%USERPROFILE%\.android\debug.keystore` on Windows,
`~/.android/debug.keystore` elsewhere. Back it up and never commit it.

- **Another computer:** copy the file to the same place there.
- **GitHub (once):** on the original computer, copy the key as text with

  ```powershell
  [Convert]::ToBase64String([IO.File]::ReadAllBytes("$env:USERPROFILE\.android\debug.keystore")) | Set-Clipboard
  ```

  and paste it into Settings > Secrets and variables > Actions > New repository
  secret, named `ANDROID_KEYSTORE_BASE64`.

This is enough for installing the APK directly. Google Play would need a proper
release key.
