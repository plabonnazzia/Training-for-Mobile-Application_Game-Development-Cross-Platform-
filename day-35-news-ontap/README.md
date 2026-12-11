# Day 35 — Adding `onTap()` to News Items

## Goal
Connect `InkWell` item taps on `HeadlinesScreen` to `ArticleDetailScreen` with a shared-element `Hero` transition, and complete offline widget/unit tests for C2 (`apps/02-news-reader`).

## Course Topics Covered
- Adding onTap() to NEWS API (assumed split: 4h of 6h)

> **Boundary note:** Days 33–35 overlap in the public outline (`"Day 33-34 The 'url_launcher' package (6hr)"` and `"Day 34-35 Adding onTap() to NEWS API (6hr)"`). Day 35 covers the remaining 4h of `onTap()` navigation and testing in `apps/02-news-reader`.

## What I Built
- Wired `HeadlinesScreen` card `InkWell.onTap` to push `ArticleDetailScreen` via `MaterialPageRoute`.
- Connected matching `Hero(tag: article.heroTag, ...)` wrappers on both screens (applying Day 36's `Hero` animation).
- Expanded `apps/02-news-reader/test/news_reader_test.dart` to 10 offline unit and widget tests, and completed `apps/02-news-reader/README.md`.

## How To Run
```bash
cd ../apps/02-news-reader
flutter pub get
flutter analyze
flutter test
flutter run
```

## Key Concepts Learned
- Wrapping `InkWell` inside a `Card` with `clipBehavior: Clip.antiAlias` provides clean Material touch feedback on article rows.
- Matching `Hero.tag` values across source and destination routes lets Flutter animate the shared thumbnail seamlessly on push and pop.
- Using a deterministic unique `heroTag` (`'article-hero-$url-$title'`) avoids duplicate-Hero exceptions when two articles have null image URLs.
- Testing loading, empty, error+retry, and tap-to-detail flows with a fake repository verifies the full user journey without network flakiness.
- Keeping `ArticleDetailScreen` reachable via `onTap` while leaving external browser launch as an explicit user action respects user intent.

## Common Mistakes
- Reusing a static string like `'article-image'` as `Hero.tag` for every list item (throws duplicate Hero tag errors).
- Launching an external browser immediately on list-item tap without showing an in-app summary screen first.
- Leaving `HeadlinesScreen` without an error retry path.

## Exercise For The Reader
Add a search `TextField` at the top of `HeadlinesScreen` that filters the fetched headlines by title or source name in memory.
