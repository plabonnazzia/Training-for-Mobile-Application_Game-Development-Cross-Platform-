# Day 24 — Responsive & Adaptive UI

## Goal
Distinguish **responsive** layout adaptation (resizing/reflowing across screen widths via `LayoutBuilder`) from **adaptive** platform behavior (`Switch.adaptive` and `defaultTargetPlatform`).

## Course Topics Covered
- Introduction
- What does "Responsive" and "Adaptive" Mean?
- Calculating Sizes Dynamically

## What I Built
`ResponsiveAdaptiveScreen` (`lib/main.dart`) using `LayoutBuilder` breakpoints (1 column `<540px`, 2 columns `>=540px`, 3 columns `>=840px`) combined with `SwitchListTile.adaptive` to toggle compact tile aspect ratios.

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
- **Responsive** means adjusting layout geometry, column counts, and spacing to available constraints (`LayoutBuilder` / `MediaQuery`).
- **Adaptive** means adjusting widget conventions and interaction idioms to the host platform (e.g., Cupertino switch on iOS/macOS vs Material on Android/Linux/Web).
- Prefer `LayoutBuilder` over `MediaQuery.sizeOf` when computing widget-local breakpoints inside panes or split views.
- Calculating `crossAxisCount` dynamically eliminates clipped or overly stretched cards on tablets and desktops.
- Testing multiple viewport sizes in widget tests via `tester.view.physicalSize` catches breakpoint regressions automatically.

## Common Mistakes
- Using `MediaQuery.of(context).size.width` inside a sidebar or dialog where the widget's available width is much smaller than the window width.
- Confusing responsive (layout size) with adaptive (platform conventions).
- Forgetting `addTearDown(tester.view.reset)` in viewport-resizing widget tests.

## Exercise For The Reader
Replace the top summary card with a `NavigationRail` on wide screens (`width >= 840`) and a `NavigationBar` on mobile widths.
