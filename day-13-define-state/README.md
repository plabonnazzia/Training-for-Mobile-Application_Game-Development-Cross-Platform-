# Day 13 — Defining a `State` Class

## Goal
Model a minimal piece of local UI state (`bool _isLiked`) inside a `State<FavoriteToggleScreen>` class and reflect it in the rendered icon and label.

## Course Topics Covered
- Define a 'State'

## What I Built
A `FavoriteToggleScreen` (`lib/main.dart`) whose `State` object holds `bool _isLiked = false` and flips between an outlined gray heart and a filled pink heart on tap.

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
- State is any data that can change over the lifetime of a widget and affects what the UI renders.
- `createState()` links a `StatefulWidget` to its `State` instance once when mounted into the Element tree.
- Keeping state fields private (`_isLiked`) enforces mutation only through explicit widget methods.
- Derived UI text (`_isLiked ? 'Liked!' : ...`) should be computed in `build()`, not stored as redundant duplicate state.
- `IconButton` automatically provides a minimum 48x48 tap target and accessibility tooltip support.

## Common Mistakes
- Storing derived values (like `_statusText`) in `State` alongside `_isLiked` and forgetting to keep both in sync.
- Defining `_isLiked` inside `build()` instead of as a field on `State`, causing it to reset on every rebuild.
- Making the `State` class public unnecessarily when only the widget needs to be exported.

## Exercise For The Reader
Add an integer `_likeCount` alongside `_isLiked` that increments when liked and decrements when unliked.
