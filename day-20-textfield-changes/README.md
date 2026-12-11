# Day 20 — Handling Changes to a `TextField`

## Goal
React to text input in real time using both `onChanged` callbacks and a `TextEditingController`, and clean up the controller in `dispose()`.

## Course Topics Covered
- Handling changes to a TextField

## What I Built
`LiveTextPreviewScreen` (`lib/main.dart`), pairing an `onChanged`-driven name field with a `TextEditingController`-backed bio field (with a clear button and character count) and proper listener removal + `dispose()`.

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
- `onChanged` is ideal when you only need to read incoming strings into state; `TextEditingController` is needed to read, pre-fill, select, or programmatically clear text.
- Every `TextEditingController` allocates listener resources and must be disposed in `State.dispose()`.
- Removing custom listeners before calling `controller.dispose()` prevents notifications firing on an unmounted widget.
- Updating UI on every keystroke via `setState` enables live validation, character counters, and instant search previews.
- `controller.clear()` triggers attached listeners automatically without calling `setState` manually.

## Common Mistakes
- Creating `TextEditingController()` inside `build()` instead of as a `State` field (wipes user input on every rebuild).
- Forgetting to call `_controller.dispose()`, leaking memory across screen pushes.
- Using both `initialValue` (in `TextFormField`) and `controller` at the same time (throws an assertion error).

## Exercise For The Reader
Pre-fill `_bioController.text = 'Learning Flutter'` in `initState()` and add a remaining-character indicator out of 120 characters.
