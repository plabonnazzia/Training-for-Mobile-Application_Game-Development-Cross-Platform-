# Day 04 — MaterialApp, Scaffold & AppBar

## Goal
Compose a clean Material 3 Profile screen using `MaterialApp`, `Scaffold`, `AppBar` action buttons, body layout, and a `FloatingActionButton`.

## Course Topics Covered
- Widget and their role in a flutter app
- The Material App and Scaffold widget
- AppBar

## What I Built
A responsive Profile screen (`lib/main.dart`) featuring an `AppBar` with notification-toggle and share actions, a centered profile card body, and a `FloatingActionButton.extended` that updates the status message.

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
- `MaterialApp` configures root theming, localization delegates, and top-level navigation.
- `Scaffold` provides the standard Material visual layout structure (`appBar`, `body`, `floatingActionButton`, `drawer`, `SnackBar` host).
- `AppBar.actions` places compact icon triggers in the top bar; adding `tooltip` improves accessibility and hover hints.
- `FloatingActionButton.extended` pairs an icon with a short label for primary screen actions.
- Wrapping body content in `ConstrainedBox` keeps mobile-first screens readable on wide desktop and web viewports.

## Common Mistakes
- Calling `ScaffoldMessenger.of(context)` using a `BuildContext` that sits *above* `Scaffold` instead of inside its subtree.
- Leaving `IconButton` without a `tooltip` or semantic label.
- Forgetting `MaterialApp` at the root, causing `Directionality` or `MediaQuery` lookup errors.

## Exercise For The Reader
Add a `bottomNavigationBar` with two destinations (`Profile` and `Activity`) to `Scaffold` and switch the body content when tapped.
