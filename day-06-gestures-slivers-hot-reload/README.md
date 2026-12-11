# Day 06 — Gestures, Slivers, Splash & Hot Reload

## Goal
Combine `GestureDetector`, `CustomScrollView` with `SliverAppBar`, a widget-based animated splash screen, and a UI-only recreation of Flutter's default counter screen.

## Course Topics Covered
- Advanced UI -slivers, gestures, splash screen
- Hot reload and Hot restart, the tricks of the trade
- Recreating the default flutter app (UI only)

## What I Built
- `AnimatedSplashGate`: an in-app animated splash widget using `AnimationController` + `FadeTransition` + `ScaleTransition` (native OS splash screens are configured via Android/iOS platform files and not committed here).
- `SliversAndGesturesHome`: `CustomScrollView` with a pinned `SliverAppBar`, a `GestureDetector` box supporting tap, double-tap, long-press, and pan drag, and a `SliverList`.
- `DefaultCounterUiOnlyScreen`: static UI layout of the default Flutter counter app (wired with real state on Day 15).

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
- **Hot Reload** injects updated code into the running Dart VM while preserving `State`; **Hot Restart** resets `State` from `main()`.
- `CustomScrollView` coordinates scrolling across multiple sliver widgets (`SliverAppBar`, `SliverToBoxAdapter`, `SliverList`).
- `GestureDetector` captures low-level pointer gestures without adding Material ink ripples (unlike `InkWell`).
- A widget-based splash screen runs *after* Flutter's engine initializes; true cold-start splash branding requires native Android `LaunchTheme` / iOS `LaunchScreen.storyboard`.
- Separating static UI layout from state logic helps validate widget trees early before wiring `StatefulWidget`.

## Common Mistakes
- Expecting Hot Reload to re-run `initState()` or `main()` (use Hot Restart when changing initial state or routes).
- Nesting an unbounded `ListView` directly inside a `SliverToBoxAdapter` instead of using `SliverList`.
- Attaching both `onTap` and `onDoubleTap` without realizing single-tap detection incurs a short disambiguation delay.

## Exercise For The Reader
Add a `SliverGrid` section below the `GestureDetector` card showing 6 colored tiles before the `SliverList`.
