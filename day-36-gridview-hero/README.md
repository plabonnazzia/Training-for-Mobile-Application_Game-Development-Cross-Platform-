# Day 36 — `GridView` & `Hero` Animation

## Goal
Build a responsive 2D grid using `GridView.builder` and animate a shared element smoothly across routes using `Hero` (also applied in `apps/02-news-reader`).

## Course Topics Covered
- GridView
- The 'HERO' Animation

## What I Built
`GridGalleryScreen` (`lib/main.dart`) displaying 4 landmark tiles inside a responsive `GridView.builder` (`2` columns on mobile, `4` on wide screens). Tapping a tile navigates to `GalleryDetailScreen` with a matching `Hero(tag: 'gallery-${item.id}')` avatar transition.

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
- `GridView.builder` pairs a `SliverGridDelegateWithFixedCrossAxisCount` (or `MaxCrossAxisExtent`) with lazy item construction.
- `Hero` requires identical `tag` objects on both the source and destination routes.
- Combining `LayoutBuilder` with `GridView.builder` prevents cramped tiles on phones and oversized tiles on tablets/desktops.
- Keep `Hero` subtrees lightweight (icon/avatar/image) rather than wrapping entire text cards whose bounds change abruptly mid-flight.
- `Hero` animations run automatically on both `Navigator.push` and `Navigator.pop`.

## Common Mistakes
- Giving every item in a grid the same `Hero` tag (triggers duplicate-tag assertion errors).
- Wrapping `Text` inside a `Hero` whose font size differs drastically without a `Material` ancestor, causing yellow underline glitches during flight.
- Hardcoding `crossAxisCount: 2` without checking available width on desktop/web.

## Exercise For The Reader
Switch `SliverGridDelegateWithFixedCrossAxisCount` to `SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 220)` and resize the window to see automatic column reflow.
