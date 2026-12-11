# flutter-mobile-app-50-days

A 50-day, 200-hour (4h/day) Flutter & Dart learning portfolio organized into **50 daily modules** (`day-01-...` through `day-50-...`), **5 complete capstone projects** (1 pure Dart CLI + 4 Flutter apps), and a **local Node/Express mock API**.

> **Honesty Statement:** Self-study project following the public outline of *Training for Mobile Application/Game Development (Cross Platform)* (2021). This repository is an independent learning portfolio and carries no claim of a certificate, employer, client, or official affiliation.

---

## Capstone Portfolio

| ID | Folder | Type | Name | Origin | Days | Verified Tests |
|---|---|---|---|---|---|---|
| C0 | [`apps/00-dart-fundamentals`](apps/00-dart-fundamentals) | Pure Dart CLI | **DartKit** | Personal capstone built from outline days 27–31 | 27–31 | 14 passed |
| C1 | [`apps/01-shop-app`](apps/01-shop-app) | Flutter (Flagship) | **Dokan** | Follows outline (eCommerce practical sessions) | 38–49 | 20 passed |
| C2 | [`apps/02-news-reader`](apps/02-news-reader) | Flutter | **Khobor** | Follows outline (News API, `url_launcher`, `Hero`) | 32–35, 36 | 10 passed |
| C3 | [`apps/03-weather-bd`](apps/03-weather-bd) | Flutter | **Abohawa BD** | Personal extension (not in outline) | 27–32 ext | 10 passed |
| C4 | [`apps/04-hisab-khata`](apps/04-hisab-khata) | Flutter | **Hisab Khata** | Personal extension (not in outline) | 12–26, 39–42 ext | 11 passed |

Support service: [`backend/mock-api`](backend/mock-api) — Node.js + Express JSON-file mock API with CORS and `npm test` (1 smoke test passed).

---

## Flagship Case Study: Dokan (`apps/01-shop-app`)

- **Problem:** The 2021 curriculum writes Firebase HTTP calls directly inside `ChangeNotifier` providers, which couples UI state to live network sockets and requires external credentials for anyone cloning the repo.
- **Trade-offs:** Introduced `AuthRepository`, `ProductRepository`, and `OrderRepository` behind `--dart-define=USE_MOCK=true` (defaulting to in-memory `Mock*` implementations for tests and GitHub Pages while supporting `Http*` calls to `backend/mock-api` when `USE_MOCK=false`). Used `ChangeNotifierProxyProvider` (ADR-002) to preserve loaded items across token updates, and `shared_preferences` for demo token persistence (ADR-005 notes `flutter_secure_storage` for production).
- **Result:** Ships with zero API keys required, runs against a real local Express backend on demand, supports `en` / `bn` localization with Hind Siliguri OFL typography, Dark Mode, `Hero` + `SliverAppBar` transitions, optimistic rollback, and **20 passing offline tests** with 0 analyzer issues.

### Architecture Overview

```mermaid
flowchart LR
  UI["Flutter Screens & Widgets\n(Auth, Catalog, Cart, Orders, Manage)"]
  PROV["Providers\nAuthProvider -> ChangeNotifierProxyProvider\n(ProductsProvider, OrdersProvider, CartProvider, SettingsProvider)"]
  REPO["Repository Interfaces\nAuthRepository | ProductRepository | OrderRepository"]
  MOCK["Mock Repositories\n(USE_MOCK=true, offline & Web demo)"]
  HTTP["Http Repositories\n(USE_MOCK=false)"]
  API["backend/mock-api\nExpress + JSON store (localhost:3000)"]

  UI --> PROV
  PROV --> REPO
  REPO -->|default| MOCK
  REPO -->|USE_MOCK=false| HTTP
  HTTP -->|REST + Bearer Token| API
```

---

## Repository Layout

- `day-01-introduction-macos-setup/` .. `day-50-publishing/` — 50 daily folders:
  - Theory + checklist (`01`, `02`, `50`), theory + checklist + demo (`07`, `08`)
  - Standalone lesson demos (`03`–`26`, `36`, `37`) with `pubspec.yaml` + widget tests
  - Dart notes (`27`–`31`) linking to `apps/00-dart-fundamentals`
  - Incremental app-day docs + `changes.md` (`32`–`35` tagged `news-day-32`..`35`; `38`–`49` tagged `shop-day-38`..`49`)
- `apps/` — 5 capstone applications (`00-dart-fundamentals` through `04-hisab-khata`)
- `backend/mock-api/` — Local Node.js + Express REST server for C1
- `.github/workflows/` — [`ci.yml`](.github/workflows/ci.yml), [`pages.yml`](.github/workflows/pages.yml), [`release.yml`](.github/workflows/release.yml)
- `docs/` — [`curriculum-map.md`](docs/curriculum-map.md), [`capstone.md`](docs/capstone.md), [`architecture.md`](docs/architecture.md), [`decisions.md`](docs/decisions.md), [`testing.md`](docs/testing.md), [`troubleshooting.md`](docs/troubleshooting.md), [`flutter-alternatives.md`](docs/flutter-alternatives.md), [`publishing-android.md`](docs/publishing-android.md), [`publishing-ios.md`](docs/publishing-ios.md)
- `scripts/verify.sh` — Runs `pub get`, `analyze`, `test` across all 31 Dart/Flutter packages plus `npm test` on `backend/mock-api`
- `screenshots/README.md` — Manual screenshot checklist (no fake images)
- `PROGRESS.md` — Full checklist, platform matrix, and executed command log

---

## Quick Verification

```bash
# Verify every Dart, Flutter, and Node package in the repository
./scripts/verify.sh
```

Run Dokan (`apps/01-shop-app`) against the local mock API:

```bash
# Terminal 1
cd backend/mock-api && npm install && npm test && npm start

# Terminal 2
cd apps/01-shop-app && flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE=http://localhost:3000
```

---

## License & Author

- License: [MIT](LICENSE)
- Maintainer: `{NAME}` (`https://github.com/{GITHUB_USER}`)
