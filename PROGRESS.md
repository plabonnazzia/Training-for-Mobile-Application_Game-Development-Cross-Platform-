# Progress Tracker

> **Resumption Rule:** Read this file and continue from the next unchecked item.
> **Honesty Rule:** Boxes are checked and commands are logged **only** after real execution on this machine.

## Phase Checklist

- [x] **Phase 0**: Pre-flight toolchain verification & 10-line plan
- [x] **Phase 1**: Scaffolding (`README.md`, `LICENSE`, `CONTRIBUTING.md`, `.gitignore`, `scripts/verify.sh`, `docs/*`, `screenshots/README.md`) + Days 01–11
- [x] **Phase 2**: Days 12–31 + Capstone C0 (`apps/00-dart-fundamentals`)
- [x] **Phase 3**: Days 32–37 + Capstone C2 (`apps/02-news-reader`) + Capstone C3 (`apps/03-weather-bd`)
- [x] **Phase 4**: Capstone C1 (`apps/01-shop-app`) core — Days 38–40
- [x] **Phase 5**: Days 41–45 + `backend/mock-api`
- [x] **Phase 6**: Days 46–50 + Hind Siliguri font + `en`/`bn` l10n + dark mode + accessibility
- [x] **Phase 7**: Capstone C4 (`apps/04-hisab-khata`) + expanded tests + `docs/decisions.md` + DoD Audit #1
- [x] **Phase 8**: GitHub Actions workflows (`ci.yml`, `pages.yml`, `release.yml`) + final `README.md` + `scripts/verify.sh` + Web/target build + DoD Audit #2
- [ ] **Phase 9**: Final `PROGRESS.md` + `v1.0.0` local tag + `../flutter-mobile-app-50-days-with-git.zip` & `../flutter-mobile-app-50-days-clean.zip`

---

## Daily Modules Checklist (Days 01–50)

- [x] Day 01: `day-01-introduction-macos-setup` (theory + checklist)
- [x] Day 02: `day-02-windows-setup-material` (theory + checklist)
- [x] Day 03: `day-03-widget-tree-build` (demo + widget test)
- [x] Day 04: `day-04-material-scaffold-appbar` (demo + widget test)
- [x] Day 05: `day-05-buttons-text-animations` (demo + widget test)
- [x] Day 06: `day-06-gestures-slivers-hot-reload` (demo + widget test)
- [x] Day 07: `day-07-running-on-devices` (theory + checklist + demo + widget test)
- [x] Day 08: `day-08-debugging-devtools` (theory + checklist + demo + 3 widget tests)
- [x] Day 09: `day-09-containers-images-icons` (demo + widget test)
- [x] Day 10: `day-10-row-column-listview` (demo + widget test)
- [x] Day 11: `day-11-listview-builder-inkwell` (demo + widget test)
- [x] Days 12–26: Lesson demos (`day-12-stateless-stateful` .. `day-26-mediaquery-adaptive-widgets`)
- [x] Days 27–31: Dart days (`day-27-future` .. `day-31-models-json`)
- [x] Days 32–35: News app days (`day-32-remote-data-news` .. `day-35-news-ontap`; tagged `news-day-32`..`news-day-35`)
- [x] Days 36–37: Lesson demos (`day-36-gridview-hero`, `day-37-stack-alertdialog`)
- [x] Days 38–49: Shop app days (`day-38-shop-planning-provider-intro` .. `day-49-fade-hero-slivers-transitions`; tagged `shop-day-38`..`shop-day-49`)
- [x] Day 50: `day-50-publishing` (theory + checklist)

---

## Capstones & Backend Checklist

- [x] **C0** (`apps/00-dart-fundamentals` — DartKit, >= 12 tests; 14 passed)
- [x] **C1** (`apps/01-shop-app` — Dokan, >= 20 tests; 20 passed)
- [x] **C2** (`apps/02-news-reader` — Khobor, >= 8 tests; 10 passed)
- [x] **C3** (`apps/03-weather-bd` — Abohawa BD, >= 8 tests; 10 passed)
- [x] **C4** (`apps/04-hisab-khata` — Hisab Khata, >= 10 tests; 11 passed)
- [x] **Backend** (`backend/mock-api` — Express + JSON store + `npm test`)

---

## Platform Matrix

| Platform | Status | Notes |
|---|---|---|
| Android | not tried | Android SDK not installed in this Linux container (`flutter doctor`) |
| iOS | not tried | Requires macOS + Xcode |
| Web | verified (C1 build) | `apps/01-shop-app` `flutter build web --no-wasm-dry-run --release --dart-define=USE_MOCK=true` built `build/web/main.dart.js` in 38.1s (default wasm dry-run timed out locally in 2GB RAM container) |
| Windows | not tried | Not on Windows |
| macOS | not tried | Not on macOS |
| Linux | not tried | Linux GTK/Clang toolchain not installed in this container (`flutter doctor`) |

---

## Command Execution Log

| Phase | Command | Result | Details |
|---|---|---|---|
| 0 | `flutter --version && flutter doctor` (initial) | Failed (exit 127) | `flutter: command not found`; installed Flutter `3.50.3` / Dart `3.14.3` into `/var/tmp/flutter` after `continue` |
| 1 | `flutter --version && flutter doctor` | Pass (exit 0) | Flutter `3.50.3` stable, Dart `3.14.3`; Android/Chrome/Linux native toolchains absent in container |
| 1 | `./scripts/verify.sh` (run 1) | Timeout | `day-03`, `04`, `07`, `08` passed; `day-06` unused import + gesture disambiguation delay; `day-09` Row overflow |
| 1 | `./scripts/verify.sh` (run 2) | Fail (exit 1) | `day-10` hit transient compiler OOM; `day-11` had unused import warning; 8/9 passed |
| 1 | `./scripts/verify.sh` (run 3) | **PASS (exit 0)** | **9/9 passed** (`day-03` .. `day-11`: `flutter pub get`, `flutter analyze`, `flutter test -j 1`, 0 issues) |
| 2 | `dart pub get && dart analyze --fatal-infos && dart test` (`apps/00-dart-fundamentals`) | **PASS (exit 0)** | **14/14 tests passed**, 0 analyzer issues; CLI `help`, `fetch-news`, `parse`, and examples verified |
| 2 | `./scripts/verify.sh` (Phase 2 full run, `TMPDIR=/var/tmp/ftmp`) | **PASS (exit 0)** | **25/25 passed** (`apps/00-dart-fundamentals` + `day-03` .. `day-26`), 0 issues |
| 3 | `flutter analyze && flutter test -j 1` (`apps/02-news-reader`) | **PASS (exit 0)** | **10/10 tests passed**, 0 issues; tagged `news-day-32`..`news-day-35` |
| 3 | `flutter analyze && flutter test -j 1` (`apps/03-weather-bd`) | **PASS (exit 0)** | **10/10 tests passed**, 0 issues (fixed list scroll test on day 7) |
| 3 | `./scripts/verify.sh` (Phase 3 full run, `TMPDIR=/var/tmp/ftmp`) | **PASS (exit 0)** | **29/29 passed** (`apps/00,02,03` + `day-03`..`26,36,37`), 0 issues |
| 4 | `flutter analyze && flutter test -j 1` (`apps/01-shop-app`, Days 38–40) | **PASS (exit 0)** | **6/6 tests passed**, 0 analyzer issues; tagged `shop-day-38`..`shop-day-40` |
| 5 | `npm test` (`backend/mock-api`) | **PASS (exit 0)** | **1/1 smoke test passed** (`/products`, `/auth/signup`, `/auth/login`, `/orders`, 401 check) |
| 5 | `flutter analyze && flutter test -j 1` (`apps/01-shop-app`, Day 43 initial) | Fail (exit 1) | Caught 2 `prefer_initializing_formals` info lints in `ProductsProvider`; fixed immediately |
| 5 | `flutter analyze && flutter test -j 1` (`apps/01-shop-app`, Days 41–45) | **PASS (exit 0)** | **11/11 tests passed**, 0 analyzer issues; tagged `shop-day-41`..`shop-day-45` |
| 6 | `flutter gen-l10n && flutter analyze --no-pub && flutter test --no-pub -j 1` (`apps/01-shop-app`, Days 46–49) | **PASS (exit 0)** | **20/20 tests passed**, 0 analyzer issues; tagged `shop-day-46`..`shop-day-49`; `en`/`bn` l10n, Hind Siliguri OFL, dark mode verified |
| 7 | `flutter gen-l10n && flutter analyze --no-pub && flutter test --no-pub -j 1` (`apps/04-hisab-khata`) | **PASS (exit 0)** | **11/11 tests passed**, 0 analyzer issues (`CustomPaint` 7-day chart, `en`/`bn`, dark mode, `shared_preferences`) |
| 7 | `./scripts/verify.sh` (Phase 7 full run, `TMPDIR=/var/tmp/ftmp`) | Timeout (300s) | Reached 28/32 (`day-26`) at 300s limit; re-run with 600s timeout |
| 7 | `./scripts/verify.sh` (Phase 7 full run, 600s timeout) | **PASS (exit 0)** | **32/32 passed** (C0–C4 + 26 lesson demos + `backend/mock-api`), 0 issues |
| 8 | `flutter build web --release --dart-define=USE_MOCK=true` (`apps/01-shop-app`, initial) | Fail / Timeout | Added `web/` via `flutter create . --platforms web`; default wasm dry-run timed out in 2GB container |
| 8 | `flutter build web --no-wasm-dry-run --release --dart-define=USE_MOCK=true` (`apps/01-shop-app`) | **PASS (exit 0)** | Built `build/web/index.html` + `build/web/main.dart.js` (3.26 MB) in 38.1s |
| 9 | `git tag -a v1.0.0` + `zip` / `git archive` packaging | **PASS (exit 0)** | Created local tag `v1.0.0`, `../flutter-mobile-app-50-days-with-git.zip`, and `../flutter-mobile-app-50-days-clean.zip` |
