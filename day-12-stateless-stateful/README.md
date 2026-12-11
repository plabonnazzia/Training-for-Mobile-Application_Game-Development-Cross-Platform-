# Day 12 — Stateless vs Stateful Widgets

## Goal
Contrast a `StatelessWidget` (driven strictly by immutable constructor inputs) with a `StatefulWidget` (paired with a persistent `State` object) side by side.

## Course Topics Covered
- Stateless vs Stateful widgets

## What I Built
A responsive comparison screen (`lib/main.dart`) rendering `_StatelessCounterCard` next to `_StatefulCounterCard`. Tapping **Increment** updates only the stateful card while the stateless card stays fixed at its constructor input.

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
- `StatelessWidget` has no mutable `State` object; its UI changes only when a parent passes new constructor arguments.
- `StatefulWidget` itself is still immutable—its mutable fields live inside a separate `State<T>` object attached to the Element.
- Splitting a `StatefulWidget` into two classes lets Flutter recreate the lightweight widget configuration while keeping `State` alive across rebuilds.
- Prefer `StatelessWidget` whenever a widget only formats inputs or composes child widgets.
- Keeping mutable state in the lowest shared ancestor (or leaf widget) minimizes unnecessary rebuilds.

## Common Mistakes
- Adding mutable non-`final` fields onto a `StatelessWidget` or `StatefulWidget` subclass instead of the `State` class.
- Converting an entire screen to `StatefulWidget` when only one small button or badge changes.
- Expecting `StatelessWidget` to remember user interactions on its own.

## Exercise For The Reader
Pass a callback from a stateful parent into `_StatelessCounterCard` so a parent button can update the stateless card's `count` prop from outside.
