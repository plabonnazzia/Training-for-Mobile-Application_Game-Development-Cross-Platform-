# Day 05 — Buttons, Text Styling & Implicit Animations

## Goal
Explore Material button hierarchy, rich `TextStyle` decorations, and implicit animations (`AnimatedOpacity` and `TweenAnimationBuilder`) without managing manual `AnimationController`s yet.

## Course Topics Covered
- Uses of Buttons
- More widget - Text styling and decoration
- Animations

## What I Built
A single-screen gallery (`lib/main.dart`) showing `ElevatedButton`, `TextButton`, `OutlinedButton`, and `IconButton` with live feedback, three `TextStyle` decoration samples, and a card driven by `AnimatedOpacity` + `TweenAnimationBuilder`.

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
- Button variants signal visual hierarchy: `ElevatedButton` (high emphasis), `OutlinedButton` (medium), `TextButton` (low), and `IconButton` (compact action).
- `TextStyle` supports `fontWeight`, `letterSpacing`, `decoration` (`underline`, `lineThrough`), and `decorationStyle`.
- Implicitly animated widgets (`AnimatedOpacity`, `AnimatedContainer`) automatically interpolate whenever target properties change inside `setState`.
- `TweenAnimationBuilder<T>` animates arbitrary values cleanly without needing a `TickerProviderStateMixin`.
- Passing a static `child` into `TweenAnimationBuilder.builder` avoids rebuilding non-animated subtrees on every animation tick.

## Common Mistakes
- Passing `onPressed: null` unintentionally and wondering why the button looks grayed out (that disables it).
- Rebuilding heavy child widgets inside `TweenAnimationBuilder.builder` instead of passing them via the `child` parameter.
- Using `pump()` instead of `pumpAndSettle()` in tests when asserting post-animation state.

## Exercise For The Reader
Add a `FilledButton` to the `Wrap` gallery and animate the banner's background color using `AnimatedContainer`.
