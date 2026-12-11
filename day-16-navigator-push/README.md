# Day 16 — `Navigator.push` & `MaterialPageRoute`

## Goal
Navigate between two screens by pushing a `MaterialPageRoute` onto Flutter's imperative `Navigator` stack and passing typed constructor arguments.

## Course Topics Covered
- Navigators and routes
- Applying push() using MaterialPageRoute

## What I Built
Two screens (`FirstScreen` and `SecondScreen` in `lib/main.dart`) where tapping **Go to Second Screen** invokes `Navigator.of(context).push(MaterialPageRoute<void>(...))` and passes `topic` directly through `SecondScreen`'s constructor.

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
- `Navigator` manages a LIFO stack of `Route` objects; `push` adds a route on top with a platform-appropriate transition.
- `MaterialPageRoute` renders a slide-up/horizontal transition depending on `TargetPlatform` and automatically adds a back arrow to the destination `AppBar`.
- Passing arguments via a destination widget's `const` constructor keeps navigation type-safe at compile time.
- Typing `MaterialPageRoute<void>` makes the expected return type explicit for static analysis.
- `MaterialApp` creates the root `Navigator` automatically, so calling `Navigator.of(context)` inside `home` finds it cleanly.

## Common Mistakes
- Calling `Navigator.of(context)` using the `BuildContext` passed to `MaterialApp`'s own parent `build()` (which is *above* `MaterialApp`'s `Navigator`).
- Returning a non-`Scaffold` widget as a pushed route, resulting in black background and missing `Material` text styling.
- Using untyped `MaterialPageRoute` without `<void>` or `<T>` generic parameter.

## Exercise For The Reader
Add a list of 3 topic titles on `FirstScreen` and push `SecondScreen` with whichever topic the user tapped.
