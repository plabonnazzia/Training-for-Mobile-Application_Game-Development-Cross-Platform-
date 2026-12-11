# Day 17 — `Navigator.pop()` & `PopScope`

## Goal
Pop routes off the navigation stack programmatically, handle system/AppBar back buttons, and confirm exit when unsaved edits exist using `PopScope`.

## Course Topics Covered
- Applying pop()

## What I Built
A two-screen demo (`lib/main.dart`) where `DetailConfirmScreen` wraps its `Scaffold` in `PopScope(canPop: !_hasUnsavedChanges, onPopInvokedWithResult: ...)` and shows an `AlertDialog` before calling `Navigator.of(context).pop()`.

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
- `Navigator.of(context).pop()` removes the top route from the stack (used for both screens and modal dialogs).
- `PopScope` replaces the deprecated `WillPopScope` to intercept predictive system back gestures cleanly.
- Checking `if (didPop) return;` inside `onPopInvokedWithResult` prevents showing the confirmation dialog a second time after a successful pop.
- Always check `if (mounted)` after an `await` (such as `await showDialog`) before calling `Navigator.of(context).pop()`.
- Using the dialog's own `dialogContext` for `Navigator.of(dialogContext).pop(true)` avoids accidentally popping the wrong route.

## Common Mistakes
- Using the deprecated `WillPopScope` widget in modern Flutter apps.
- Popping the root route when `Navigator.canPop(context)` is `false`, leaving a black screen.
- Forgetting `if (didPop) return;` in `onPopInvokedWithResult`, causing duplicate dialogs.

## Exercise For The Reader
Tap the `AppBar` back button instead of the **Go Back (pop)** button while `Simulate unsaved changes` is enabled, and verify `PopScope` intercepts both identically.
