# Day 34 — Connecting `url_launcher` & `onTap()`

## Goal
Build `ArticleDetailScreen` with an `"Open full article"` action backed by `ArticleLauncher` and prepare `HeadlinesScreen` items for tap navigation.

## Course Topics Covered
- The 'url_launcher' package (2h) + Adding onTap() to NEWS API (2h) *(overlap split)*

> **Boundary note:** Days 33–35 overlap in the public outline (`"Day 33-34 The 'url_launcher' package (6hr)"` and `"Day 34-35 Adding onTap() to NEWS API (6hr)"`). Day 34 covers the remaining 2h of `url_launcher` and the first 2h of `onTap()` integration.

## What I Built
- Added `ArticleDetailScreen` (`apps/02-news-reader/lib/screens/article_detail_screen.dart`) displaying the full article summary, date, cover image (with offline `errorBuilder` fallback), and an accessible 48dp `"Open full article"` button.
- Cleaned up `ArticleLauncher` initializing formal parameter.

## How To Run
```bash
cd ../apps/02-news-reader
flutter pub get
flutter analyze
flutter test
```

## Key Concepts Learned
- Separating `ArticleDetailScreen` from `HeadlinesScreen` keeps each screen focused on one responsibility.
- Using `context.mounted` after `await launcher.openArticleUrl(...)` prevents `SnackBar` calls on unmounted widgets.
- Minimum 48dp button height and `Semantics` labels improve accessibility for touch and screen-reader users.
- Wrapping `Image.network` with `errorBuilder` ensures offline users still get a clean detail layout.
- Injecting `ArticleLauncher` into `ArticleDetailScreen` keeps browser-launch interactions unit-testable.

## Common Mistakes
- Calling `ScaffoldMessenger.of(context)` after `await` without checking `context.mounted`.
- Hardcoding a height below `48.0` on primary action buttons.
- Passing `article.url` directly without handling empty/invalid URLs gracefully.

## Exercise For The Reader
Add a `"Copy link"` `OutlinedButton` next to `"Open full article"` using `Clipboard.setData(ClipboardData(text: article.url))`.
