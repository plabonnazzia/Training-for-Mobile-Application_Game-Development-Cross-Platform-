# Day 18 — Named Routes (`routes` & `pushNamed`)

## Goal
Centralize parameter-less screen navigation in `MaterialApp.routes` and jump between three screens with `Navigator.of(context).pushNamed(...)`.

## Course Topics Covered
- Declaring parameter-less routes (pushNamed()) in MaterialApp widget

## What I Built
Three screens (`HomeRouteScreen`, `CatalogRouteScreen`, and `SettingsRouteScreen` in `lib/main.dart`) registered under static `routeName` constants in `MaterialApp.routes` and navigated using `pushNamed` and `popUntil`.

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
- Defining `static const routeName` on each screen prevents route-string typos across files.
- `initialRoute` replaces `home:` when `'/'` is registered inside `MaterialApp.routes`.
- `pushNamed` keeps screen code decoupled from importing and instantiating destination route objects inline.
- `popUntil` unwinds multiple pushed routes back to a named ancestor (useful after multi-step flows).
- Parameter-less `routes: {}` work best for top-level destinations; passing complex typed arguments is cleaner with `MaterialPageRoute` or `onGenerateRoute`.

## Common Mistakes
- Setting both `home:` and `'/'` in `routes:` (Flutter asserts because `'/'` is defined twice).
- Hardcoding raw strings like `'/setings'` in `pushNamed` instead of referencing `SettingsRouteScreen.routeName`.
- Misspelling a route without an `onUnknownRoute` fallback.

## Exercise For The Reader
Add an `onUnknownRoute` handler to `MaterialApp` that shows a friendly "404 Route Not Found" screen if an unregistered route name is pushed.
