# Instructions for AI agents

The Flutter app is in `scripture/`. Run `flutter` and `dart` commands from there.

## Building

- Installable APKs come from one place: a push to `main` makes GitHub Actions
  build and publish one. See `README.md`.
- The only build command is `dart run tool/build_apk.dart`, and its only output is
  `dist/scripture.apk`. Do not add other build scripts or output folders.
- Never give the user an APK built in a sandbox. It has a different signing key,
  so the phone refuses it as an update. Uninstalling first deletes their journal.
- Never create, replace or commit a keystore, and do not change `applicationId`.
- No Flutter in your environment? Do not install it. Edit the code, say it was not
  compiled, and let the checks on the pull request run it.
- Never commit APKs or anything from `build/`, `dist/`, `.dart_tool/` or `.gradle/`.

## Checks

`flutter analyze` and `flutter test`. Both must pass before a push to `main`,
because a failure blocks the release.

## The picture Bible

- `scripture/lib/services/picture_bible.dart` has the pages, and
  `scripture/lib/widgets/stories/` their drawings.
- Every text needs Croatian and English. A page's `id` is unique and never changes,
  because the bookmark uses it.
- Quotes are taken word for word from `scripture/assets/bible.db`. Croatian verse
  numbers sometimes differ from English ones, so check both.

## Prayers, novenas and litanies

- They live in `scripture/lib/services/`: `prayers_data.dart`,
  `prayer_collection.dart` and `novena_collection.dart`.
- Every text needs Croatian and English. An `id` is unique and never changes,
  because saved progress uses it.
- Do not copy modern translations from websites, they are under copyright. Translate
  from an old source or write an original text, and list the source in
  `scripture/README.md`.
