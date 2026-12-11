# Day 11 — ListView.builder & InkWell

## Goal
Render long scrollable lists lazily with `ListView.builder` and add Material ink ripple touch feedback using `InkWell`.

## Course Topics Covered
- Building views using ListView.builder
- Inkwell and its importance

## What I Built
A `TopicsCatalogScreen` (`lib/main.dart`) displaying 25 cards lazily via `ListView.builder`. Each `Card` sets `clipBehavior: Clip.antiAlias` and wraps its body in an `InkWell` that updates the top selection banner and shows a `SnackBar`.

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
- `ListView.builder` instantiates only the items currently visible (plus cache extent), keeping memory and frame build time constant for large lists.
- `InkWell` draws a Material ripple on an ancestor `Material` widget (such as `Card` or `Material`).
- Setting `clipBehavior: Clip.antiAlias` on `Card` keeps the `InkWell` ripple clipped cleanly inside rounded card corners.
- `InkWell` requires a `Material` ancestor; if you wrap an opaque colored `Container` directly around `InkWell`, the `Container`'s color paints *over* the ripple unless `Ink` is used.
- `hideCurrentSnackBar()` prevents queued snackbars from stacking when tapping multiple cards rapidly.

## Common Mistakes
- Wrapping an `InkWell` inside a `Container(color: ...)` instead of `Ink(decoration: ...)` or `Card`, hiding the ripple completely.
- Omitting `itemCount` on `ListView.builder` unintentionally, producing an infinite list.
- Forgetting `clipBehavior: Clip.antiAlias` so the ripple spills outside rounded corners.

## Exercise For The Reader
Add an `onLongPress` handler to `InkWell` that toggles a "bookmarked" star icon on the tapped item.
