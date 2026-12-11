# C2 — Khobor (`apps/02-news-reader`)

A cross-platform Flutter news reader built across Days 32–35 (with `Hero` transitions from Day 36).

## Origin
**FOLLOWS outline** (News API, `url_launcher`, `onTap`, and `Hero` transition from Days 32–36).

## Purpose
Fetch and display news headlines cleanly across loading, empty, error+retry, and data states, fall back to bundled sample headlines when no `NEWS_API_KEY` is supplied, animate article thumbnails into a detail screen with `Hero`, and open full stories in the external browser via `url_launcher`.

## Features
- `HeadlinesScreen`: Loading, empty, error + Retry, pull-to-refresh (`RefreshIndicator`), visible `"Sample data"` banner when offline/unkeyed, and `InkWell` card taps.
- `ArticleDetailScreen`: Shared-element `Hero` thumbnail, source/date metadata, summary, and an accessible 48dp `"Open full article"` button powered by `url_launcher`.
- Offline-safe image fallback via `Image.network(..., errorBuilder: ...)`.
- `Semantics` labels and minimum `48dp` tap targets on interactive controls.

## Course Days Used
- Day 32: Displaying remote Data (News API)
- Day 33: The `url_launcher` package
- Day 34: `url_launcher` + `onTap()`
- Day 35: `onTap()` to News API items
- Day 36: `Hero` Animation

## How To Run

Run with bundled sample headlines (no API key required):
```bash
cd apps/02-news-reader
flutter pub get
flutter run
```

Run with a live NewsAPI key:
```bash
flutter run --dart-define=NEWS_API_KEY=your_api_key_here
```

Run analyzer and unit/widget tests (offline, zero network calls):
```bash
flutter analyze
flutter test
```

## Architecture Note
- `lib/models/article.dart`: `Source` and `Article` immutable models with `fromJson` / `toJson` and deterministic `heroTag`.
- `lib/repositories/news_repository.dart`: `NewsRepository` interface + `HttpNewsRepository` using injected `http.Client`, `assetLoader`, and `--dart-define=NEWS_API_KEY`.
- `lib/services/article_launcher.dart`: Validates `http`/`https` schemes and wraps `launchUrl(..., mode: LaunchMode.externalApplication)` behind an injectable callback.
- `lib/screens/`: `HeadlinesScreen` and `ArticleDetailScreen` using responsive `ConstrainedBox` widths.

## Known Limitations
- NewsAPI's free developer tier restricts browser/CORS requests from production web origins; on web without a proxy, use the bundled sample headlines mode.
- Uses `Image.network` placeholder URLs in `assets/sample_news.json` with local icon fallbacks when offline.

## Screenshot Placeholders
See [screenshots/README.md](../../screenshots/README.md):
- `c2-headlines.png`
- `c2-detail.png`

---

## Case Study

- **Problem**: Remote API apps often break in offline demos, hardcode secret API keys, or lack clear UI feedback when requests fail or return empty lists.
- **Approach**: Built `HttpNewsRepository` to detect an empty `NEWS_API_KEY` and transparently load `assets/sample_news.json` with a visible `"Sample data"` banner, while modeling all four UI states explicitly on `HeadlinesScreen`.
- **Architecture Decisions**: Separated `NewsRepository` and `ArticleLauncher` behind constructor-injectable dependencies so widget tests verify loading, empty, error+retry, `Hero` navigation, and external browser launch without real HTTP or platform channels.
- **Challenges**: Ensuring `Image.network` thumbnails never throw unhandled errors offline and keeping `Hero` tags unique even when sample data lacks image URLs.
- **Lessons Learned**: Designing around repository interfaces and injectable external-intent wrappers (`ArticleLauncher`) turns untestable UI side-effects into fast, deterministic widget tests.
