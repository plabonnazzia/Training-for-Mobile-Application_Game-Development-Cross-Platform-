# Day 25 — Orientation & Landscape Layouts

## Goal
Control allowed device orientations with `SystemChrome.setPreferredOrientations` and render an alternative side-by-side layout when in landscape mode.

## Course Topics Covered
- Responsiveness
- Controlling the Device Orientation
- Rendering Alternative Landscape Content
- Finishing Landscape Mode

## What I Built
`OrientationAwareScreen` (`lib/main.dart`) inspects `MediaQuery.orientationOf(context)` to switch between a vertical `Column` in portrait and a two-column `Row` in landscape, with a toggle calling `SystemChrome.setPreferredOrientations`.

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
- Calling `WidgetsFlutterBinding.ensureInitialized()` before `SystemChrome.setPreferredOrientations` in `main()` ensures the platform channel is ready.
- `MediaQuery.orientationOf(context)` triggers rebuilds only when orientation changes, avoiding unnecessary rebuilds from unrelated `MediaQuery` fields.
- Landscape mode offers wider horizontal space and shorter vertical height, making side-by-side `Row` layouts far more ergonomic than scrolling tall portrait stacks.
- On web/desktop windows, `Orientation.landscape` simply reflects `width > height` even when `SystemChrome` orientation locking has no effect.
- Always test both `400x800` and `800x400` in widget tests to catch landscape vertical overflows.

## Common Mistakes
- Calling `SystemChrome.setPreferredOrientations` inside `main()` without `WidgetsFlutterBinding.ensureInitialized()`.
- Assuming portrait-only layouts fit comfortably in landscape without checking vertical height constraints.
- Using `MediaQuery.of(context)` instead of `MediaQuery.orientationOf(context)` when only orientation is needed.

## Exercise For The Reader
Give the portrait layout a taller `240px` preview card and the landscape layout a compact two-pane split with a `ListView` on the right.
