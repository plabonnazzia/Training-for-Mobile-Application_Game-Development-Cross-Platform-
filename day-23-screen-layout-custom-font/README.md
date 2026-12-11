# Day 23 — Basic Screen Layout & Custom Font

## Goal
Build a structured screen layout and bundle the **Hind Siliguri** Regular font locally (with its official SIL Open Font License) via `pubspec.yaml`.

## Course Topics Covered
- The Basic Screen layout
- Applying custom Font

## What I Built
- Bundled `assets/fonts/HindSiliguri-Regular.ttf` and `assets/fonts/OFL.txt` from the official Google Fonts repository.
- Registered the `HindSiliguri` font family in `pubspec.yaml` and applied it globally via `ThemeData(fontFamily: 'HindSiliguri')` in `lib/main.dart`, displaying both English and Bangla text.

## How To Run
```bash
flutter pub get
flutter analyze
flutter test
```
To run on a device or browser:
```bash
flutter create .
flutter run
```

## Key Concepts Learned
- Custom `.ttf` / `.otf` fonts are declared under `flutter: fonts:` with `family:` and `fonts: - asset: ...` in `pubspec.yaml`.
- Setting `fontFamily` on `ThemeData` applies the typeface across `textTheme` automatically.
- Hind Siliguri supports both Latin and Bengali scripts cleanly, making it ideal for bilingual (`en`/`bn`) apps.
- Always commit the font's `OFL.txt` (or applicable license) alongside bundled font files.
- `ConstrainedBox` + `Padding` + `Card` produces a clean, readable layout across mobile and desktop viewports.

## Common Mistakes
- Mismatching the `family:` string in `pubspec.yaml` vs `ThemeData(fontFamily: ...)`.
- Incorrect YAML indentation under `flutter: fonts:`.
- Forgetting to include the font license file (`OFL.txt`) when redistributing bundled fonts.

## Exercise For The Reader
Register `HindSiliguri-Bold.ttf` with `weight: 700` under the same `HindSiliguri` family in `pubspec.yaml` and compare bold headings.
