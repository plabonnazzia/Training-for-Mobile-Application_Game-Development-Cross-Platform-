# Day 26 — `MediaQuery` & Custom Adaptive Widgets

## Goal
Inspect `MediaQuery` viewport metrics (`size`, `padding`, `viewInsets`), use `Switch.adaptive`, and build custom adaptive dialog and button abstractions.

## Course Topics Covered
- Showing Different Content Based on Device Orientation
- Respecting Softkeyboard, device size, MediaQuery Device Platform, OS etc
- Creating Custom Adaptive Widgets
- Adaptive Widgets
- Wrap up

## What I Built
- A live `MediaQuery` metrics card (`sizeOf`, `paddingOf`, `viewInsetsOf`, and `defaultTargetPlatform`).
- `Switch.adaptive` toggle.
- `AdaptiveActionButton` and `showAdaptiveConfirmationDialog` choosing between `CupertinoButton`/`CupertinoAlertDialog` on Apple targets and `FilledButton`/`AlertDialog` elsewhere.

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
- Use granular `MediaQuery.sizeOf`, `paddingOf`, and `viewInsetsOf` instead of `MediaQuery.of(context)` so widgets rebuild only for the metric they actually read.
- `viewInsets.bottom` grows when the soft keyboard appears; `padding` reflects system bars, notches, and navigation areas.
- Building custom adaptive wrappers (`AdaptiveActionButton`, `showAdaptiveConfirmationDialog`) isolates platform branching into one place rather than scattering `if (isApple)` across screens.
- `debugDefaultTargetPlatformOverride` lets widget tests verify iOS/Cupertino branches on a Linux/Windows CI runner.
- `Switch.adaptive` adapts automatically without manual platform branching.

## Common Mistakes
- Reading `MediaQuery.of(context).size` inside animations where keyboard `viewInsets` change on every frame, causing redundant rebuilds.
- Using `dart:io` `Platform.isIOS` inside widget trees instead of `defaultTargetPlatform` (crashes on Flutter Web).
- Leaving `debugDefaultTargetPlatformOverride` set after a test without `addTearDown`.

## Exercise For The Reader
Add an `AdaptiveLoadingSpinner` widget that returns `CupertinoActivityIndicator` on iOS/macOS and `CircularProgressIndicator` on Android/Web/Desktop.
