# Day 33 — The `url_launcher` Package

## Goal
Validate external article URLs safely and launch them in the device/system browser using `package:url_launcher`.

## Course Topics Covered
- The 'url_launcher' package (assumed split: 4h of 6h)

> **Boundary note:** Days 33–35 overlap in the public outline (`"Day 33-34 The 'url_launcher' package (6hr)"` and `"Day 34-35 Adding onTap() to NEWS API (6hr)"`). Day 33 covers the first 4h of `url_launcher` in `apps/02-news-reader`.

## What I Built
Added `ArticleLauncher` (`apps/02-news-reader/lib/services/article_launcher.dart`) wrapping `url_launcher`'s `launchUrl(..., mode: LaunchMode.externalApplication)` with HTTP/HTTPS scheme validation and an injectable callback for deterministic offline tests.

## How To Run
```bash
cd ../apps/02-news-reader
flutter pub get
flutter analyze
flutter test
```

## Key Concepts Learned
- Always parse and validate `Uri` schemes (`http` / `https`) before calling `launchUrl`.
- `LaunchMode.externalApplication` opens links in the user's browser rather than trapping them inside an embedded webview.
- Wrapping `launchUrl` in a small service class lets widget and unit tests inject a fake launcher without touching OS platform channels.
- On Android 11+ (API 30+), `<queries>` entries in `AndroidManifest.xml` are required for `canLaunchUrl` checks on `https` intents.
- Returning a `bool` from `openArticleUrl` lets the UI show a friendly `SnackBar` if launching fails.

## Common Mistakes
- Passing raw unvalidated strings into `Uri.parse()` (throws `FormatException` on malformed links).
- Calling `launchUrl` directly inside widgets without `try/catch` or `bool` failure feedback.
- Testing `url_launcher` without mocking the platform call in unit/widget tests.

## Exercise For The Reader
Extend `ArticleLauncher` to reject localhost/intranet URLs or log an analytics event before calling `launchUrl`.
