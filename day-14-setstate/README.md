# Day 14 — The `setState` Method

## Goal
Update multiple pieces of local UI state safely using `setState()`, guarding lower bounds on a quantity stepper and cycling through a color palette.

## Course Topics Covered
- The setState Method

## What I Built
A `StepperAndColorScreen` (`lib/main.dart`) with `-` / `+` quantity buttons (clamped at minimum `1`) and a **Switch Color** button that cycles a preview swatch through four Material colors.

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
- `setState(() { ... })` mutates state synchronously and notifies Flutter that the Element needs a rebuild on the next frame.
- Perform input validation/clamping (like `_quantity > 1`) before calling `setState` so invalid states never trigger redundant rebuilds.
- Passing `null` to `onPressed` automatically disables the button and applies Material's disabled styling.
- Multiple state fields (`_quantity`, `_colorIndex`) can live on the same `State` object when they control the same cohesive component.
- Never run asynchronous (`async`) work inside the callback passed to `setState`; await first, check `mounted`, then call `setState`.

## Common Mistakes
- Making the callback passed to `setState` `async` (`setState(() async { ... })` throws a framework error).
- Mutating `_quantity++` *without* calling `setState`, leaving the screen stale.
- Calling `setState` directly inside `build()`, creating an infinite rebuild loop.

## Exercise For The Reader
Add a **Reset** `TextButton` that sets `_quantity = 1` and `_colorIndex = 0` inside a single `setState` call.
