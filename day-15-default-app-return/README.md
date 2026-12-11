# Day 15 — Returning to the Default Flutter App

## Goal
Revisit the UI-only counter template from Day 06 and bring it to life with `StatefulWidget`, `_counter`, and `setState()` (plus a reset action).

## Course Topics Covered
- Returning to the default flutter app

## What I Built
The complete default Flutter counter app (`lib/main.dart`) with `MyHomePage`, `widget.title`, `_incrementCounter`, and a reset `IconButton` in the `AppBar`.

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
- `State` accesses immutable inputs from its companion widget via `widget.<property>` (such as `widget.title`).
- Moving from Day 06 (`StatelessWidget` placeholder) to Day 15 (`StatefulWidget`) shows the exact separation between UI layout and mutable state.
- `Theme.of(context).colorScheme.inversePrimary` and `textTheme.headlineMedium` adapt automatically to the app's seed theme.
- Hot Reload preserves `_counter` across edits inside `build()`, whereas Hot Restart resets `_counter` back to `0`.
- Disabling the reset action when `_counter == 0` gives clear affordance without extra dialog prompts.

## Common Mistakes
- Accessing `title` directly inside `_MyHomePageState` instead of `widget.title`.
- Confusing Hot Reload with Hot Restart when verifying initial `_counter` values.
- Omitting `const` on static `Text` labels inside `build()`.

## Exercise For The Reader
Add a second `FloatingActionButton` (or `Row` of buttons) to decrement `_counter` without allowing negative numbers.
