# flutter-mobile-app-50-days

A 50-day, 200-hour (4h/day) Flutter & Dart learning portfolio organized as daily modules and a 5-project capstone portfolio (1 pure Dart CLI + 4 Flutter apps).

> **Honesty Statement:** Self-study project following the public outline of *Training for Mobile Application/Game Development (Cross Platform)* (2021). This repository is an independent learning portfolio and carries no claim of a certificate, employer, client, or official affiliation.

---

## Status

Currently completing **Phase 1** (Repository Scaffolding + Days 01–11). Full capstone apps, backend mock API, workflows, and final verification will be added across Phases 2–9. See [PROGRESS.md](PROGRESS.md) and [docs/capstone.md](docs/capstone.md) for live progress.

## Capstone Portfolio (Planned & In Progress)

| ID | Folder | Type | Name | Origin | Days | Status |
|---|---|---|---|---|---|---|
| C0 | `apps/00-dart-fundamentals` | Pure Dart CLI | DartKit | My own capstone built from outline days 27–31 topics | 27–31 | Planned (Phase 2) |
| C1 | `apps/01-shop-app` | Flutter (Flagship) | Dokan | FOLLOWS outline (eCommerce practical sessions) | 38–49 | Planned (Phases 4–6) |
| C2 | `apps/02-news-reader` | Flutter | Khobor | FOLLOWS outline (News API, `url_launcher`, `Hero`) | 32–35, 36 | Planned (Phase 3) |
| C3 | `apps/03-weather-bd` | Flutter | Abohawa BD | MY EXTENSION (not in outline) | 27–32 ext | Planned (Phase 3) |
| C4 | `apps/04-hisab-khata` | Flutter | Hisab Khata | MY EXTENSION (not in outline) | 12–26, 39–42 ext | Planned (Phase 7) |

## Repository Layout

- `day-01-...` to `day-50-...` — 50 daily learning modules (theory checklists, small runnable demos, and app-day change logs).
- `apps/` — 5 capstone projects (`00-dart-fundamentals` through `04-hisab-khata`).
- `backend/mock-api/` — Local Node + Express JSON-file mock API supporting `apps/01-shop-app` (Phase 5).
- `docs/` — [curriculum-map.md](docs/curriculum-map.md), [capstone.md](docs/capstone.md), [architecture.md](docs/architecture.md), [decisions.md](docs/decisions.md), [testing.md](docs/testing.md), [troubleshooting.md](docs/troubleshooting.md), [flutter-alternatives.md](docs/flutter-alternatives.md), [publishing-android.md](docs/publishing-android.md), [publishing-ios.md](docs/publishing-ios.md).
- `scripts/verify.sh` — Runs `pub get`, `analyze`, and `test` across all Dart/Flutter packages.
- `screenshots/README.md` — Manual screenshot checklist.

## Quick Verification

```bash
./scripts/verify.sh
```

## License & Contact

- License: [MIT](LICENSE)
- Maintainer: `{NAME}` (`https://github.com/{GITHUB_USER}`)
