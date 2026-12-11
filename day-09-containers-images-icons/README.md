# Day 09 — Containers, Images & Icons

## Goal
Style a profile card using `Container` (`BoxDecoration`), load a local asset image via `Image.asset`, load a remote image safely with `Image.network` + `errorBuilder`, and display vector `Icons`.

## Course Topics Covered
- Containers and their role
- Importing images from network and assets
- Adding icons to widgets

## What I Built
A `ProfileCardScreen` (`lib/main.dart`) featuring:
- A styled `Container` with `BoxDecoration` (border radius, border, shadow).
- A bundled self-generated PNG (`assets/images/badge.png`) loaded via `Image.asset`.
- An `Image.network` cover banner with an `errorBuilder` fallback so offline execution never breaks the UI.
- Material vector `Icons` inside the header and metadata chips.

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
- `Container` combines padding, margin, alignment, sizing, and `BoxDecoration` into one convenience widget.
- Asset paths must be declared under `flutter: assets:` in `pubspec.yaml` before `Image.asset` can resolve them.
- `Image.network` should always define `errorBuilder` so offline environments and broken URLs degrade gracefully.
- `ClipRRect` rounds rectangular images cleanly without requiring `BoxDecoration` image painting.
- `Icons` render crisp vector glyphs from Material's icon font at any density.

## Common Mistakes
- Passing `color:` directly on `Container` *and* inside `BoxDecoration` (causes a runtime assertion—put `color` inside `BoxDecoration`).
- Wrong indentation under `flutter: assets:` in `pubspec.yaml`.
- Leaving `Image.network` without `errorBuilder`, resulting in uncaught image-codec errors offline.

## Exercise For The Reader
Add a `loadingBuilder` to `Image.network` that displays a centered `CircularProgressIndicator` while image bytes are still downloading.
