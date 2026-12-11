# Day 22 — Applying `ThemeData`

## Goal
Configure global Material 3 themes with `ColorScheme.fromSeed`, brightness modes (`light` and `dark`), and component themes, and switch themes at runtime.

## Course Topics Covered
- Applying ThemeData

## What I Built
`ThemeDataDemoApp` (`lib/main.dart`) offering a runtime `SegmentedButton` that toggles between **Light**, **Dark**, and **Custom** (emerald seed + custom `CardThemeData`) `ThemeData` presets.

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
- `ColorScheme.fromSeed` derives accessible primary, secondary, surface, and container tokens from one seed color.
- Passing `brightness: Brightness.dark` generates a complete dark-mode palette without manually overriding every color.
- Reading `Theme.of(context).colorScheme` and `textTheme` keeps widgets theme-aware across light and dark modes.
- Component themes (`CardThemeData`, `ElevatedButtonThemeData`) enforce consistent shapes across the entire app.
- Holding the active theme preset above `MaterialApp` makes live theme switching instantaneous.

## Common Mistakes
- Hardcoding `Colors.white` or `Colors.black` on cards and text, breaking dark mode legibility.
- Setting `ThemeData(primarySwatch: ...)` alongside `ColorScheme.fromSeed` in Material 3 instead of using `colorScheme` consistently.
- Using `CardTheme` instead of `CardThemeData` when configuring `ThemeData.cardTheme` in recent Flutter versions.

## Exercise For The Reader
Add `themeMode: ThemeMode.system` support alongside explicit light/dark overrides using `MediaQuery.platformBrightnessOf(context)`.
