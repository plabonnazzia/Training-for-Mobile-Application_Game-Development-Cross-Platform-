# Day 32 — Displaying Remote Data (News API)

## Goal
Connect the JSON models and `http` package from Days 30–31 to a real Flutter `ListView.builder` screen with loading, empty, error+retry, pull-to-refresh, and offline sample-data states.

## Course Topics Covered
- Displaying remote Data (News API)

## What I Built
Started **C2 (`apps/02-news-reader` — Khobor)** with `Source`/`Article` models, `NewsRepository` + `HttpNewsRepository` (with bundled `assets/sample_news.json` fallback when `NEWS_API_KEY` is unset), and `HeadlinesScreen`.

## How To Run
```bash
cd ../apps/02-news-reader
flutter pub get
flutter analyze
flutter test
flutter run
```

## Key Concepts Learned
- Passing API keys via `--dart-define=NEWS_API_KEY=...` keeps secrets out of source control.
- Rendering an explicit `"Sample data"` banner makes offline fallback transparent to users.
- Every network-backed screen needs four explicit UI states: loading, empty, error+retry, and data.
- `RefreshIndicator` pairs naturally with `ListView.builder` for pull-to-refresh.
- `Image.network(..., errorBuilder: ...)` prevents broken image assertions when offline.

## Common Mistakes
- Committing real API keys inside Dart source files.
- Showing a blank white screen when an API fails or returns zero articles.
- Calling `setState` after an `await` without checking `if (!mounted)`.

## Exercise For The Reader
Add a category selector (`technology`, `business`, `science`) to `HttpNewsRepository.fetchTopHeadlines()`.
