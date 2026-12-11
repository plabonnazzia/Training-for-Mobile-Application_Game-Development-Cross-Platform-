# Day 03 — Widget Tree, Element Tree & `build()`

## Goal
Observe how Flutter separates immutable Widgets from persistent Elements and why `const` constructors shrink rebuild scope when `setState` runs.

## Course Topics Covered
- Introduction
- Widget Tree & Element Tree - What, Why and How?
- How Flutter Rebuilds & Repaints the Screen
- How Flutter Executes build()

## What I Built
A counter screen (`lib/main.dart`) that tracks parent `build()` invocations alongside two child widgets: a `const` child banner whose `build()` runs only once, and a non-`const` child banner that rebuilds every time the parent calls `setState`.

## How To Run
Run static analysis and the widget test directly (no platform folders needed):
```bash
flutter pub get
flutter analyze
flutter test
```
To launch on a device, emulator, or browser, generate platform runners once:
```bash
flutter create .
flutter run
```

## Key Concepts Learned
- Widgets are lightweight immutable blueprints recreated frequently; Elements are the long-lived tree nodes holding `State` and references to RenderObjects.
- Calling `setState` marks the owning Element dirty, scheduling its `build()` method for the next frame.
- Passing a `const` widget instance lets Flutter short-circuit reconciliation because `identical(oldWidget, newWidget)` is `true`.
- Pushing state down into leaf `StatefulWidget`s prevents unrelated ancestor subtrees from rebuilding.
- `build()` must stay pure and fast because Flutter can invoke it on every state or dependency change.

## Common Mistakes
- Doing heavy I/O, HTTP calls, or controller creation inside `build()`.
- Omitting `const` on static subtrees inside frequently rebuilt widgets.
- Assuming recreating a `Widget` destroys its `State`—Flutter preserves `State` on the Element when widget `runtimeType` and `key` match.

## Exercise For The Reader
Extract the `Counter` text and `FloatingActionButton` into their own `StatefulWidget` leaf so tapping `+` no longer triggers the parent's `build()` method.
