# Day 48 — Animations from Scratch, AnimatedBuilder & AnimatedContainer

## Goal
Implement manual controller-driven animations (`AnimationController`, `AnimatedBuilder`, `FadeTransition`, `SlideTransition`) alongside implicit `AnimatedContainer` transitions on `AuthScreen` and `OrderCard`.

## Course Topics Covered
- Introduction
- Animations From Scratch (Completely Manually Controlled)
- Using the "AnimatedBuilder" Widget
- Working with the "AnimatedContainer"
- More Built-in Animation & Transition Widgets

## What I Built
- Updated `lib/screens/auth_screen.dart` with `SingleTickerProviderStateMixin`, an `AnimationController` driving `FadeTransition`, `SlideTransition`, and `AnimatedBuilder`, plus `AnimatedContainer` for smooth login/signup card transitions.
- Combined `AnimatedContainer` + `AnimatedCrossFade` in `OrderCard` for expanding/collapsing order line items.
- Verified auth-mode animation toggle in `test/shop_app_test.dart`.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- Implicit widgets like `AnimatedContainer` manage their own `AnimationController` internally when layout properties change.
- Explicit animations (`AnimationController` + `AnimatedBuilder`) give fine-grained timing, curves, and coordinated multi-widget transitions (`FadeTransition` + `SlideTransition`).
- `AnimatedBuilder` accepts a `child` parameter so non-animating subtrees are not rebuilt on every animation frame.
- Always dispose `AnimationController` inside `State.dispose()` to prevent ticker leaks in widget tests and production.
- Clipping (`ClipRect`) prevents overflowing text fields while `AnimatedContainer` animates height between `0` and expanded bounds.

## Common Mistakes
- Forgetting `SingleTickerProviderStateMixin` or forgetting to call `_controller.dispose()`, causing Flutter test assertions.
- Leaving `enabled: true` on a collapsed `TextFormField` so screen readers/focus traversal can still tab into hidden fields.
- Rebuilding expensive widget trees inside `AnimatedBuilder.builder` instead of passing them via `child`.

## Exercise For The Reader
Add an animated badge pulse (`TweenSequence` + `ScaleTransition`) on `CartBadge` whenever `totalQuantity` increases.
