# Capstone Portfolio Definition of Done (DoD)

All 5 capstone projects (**1 pure Dart CLI + 4 Flutter apps**) are tracked below. A box is checked **only** after the artifact has been implemented, verified, and audited in this repository.

## Portfolio Overview

| ID | Folder | Type | Name | Origin | Days Covered | Min Tests |
|----|--------|------|------|--------|--------------|-----------|
| C0 | `apps/00-dart-fundamentals` | Pure Dart CLI | DartKit | My own capstone built from outline days 27–31 topics | 27–31 | >= 12 |
| C1 | `apps/01-shop-app` | Flutter (Flagship) | Dokan | FOLLOWS outline (eCommerce practical sessions) | 38–49 | >= 20 |
| C2 | `apps/02-news-reader` | Flutter | Khobor | FOLLOWS outline (News API, `url_launcher`, `Hero`) | 32–35, 36 | >= 8 |
| C3 | `apps/03-weather-bd` | Flutter | Abohawa BD | MY EXTENSION (not in outline) | 27–32 ext | >= 8 |
| C4 | `apps/04-hisab-khata` | Flutter | Hisab Khata | MY EXTENSION (not in outline) | 12–26, 39–42 ext | >= 10 |

Support service: `backend/mock-api` (Node + Express) supporting C1 (`apps/01-shop-app`) for Days 43–47.

---

## Definition of Done Checklist

| DoD Criterion | C0 (`DartKit`) | C1 (`Dokan`) | C2 (`Khobor`) | C3 (`Abohawa BD`) | C4 (`Hisab Khata`) |
|---|---|---|---|---|---|
| 1. Complete README (Purpose, Origin, Features, Days, Run, Architecture, Limitations, Screenshots, Case Study) | [x] | [x] | [x] | [x] | [x] |
| 2. Runs with NO API keys (bundled sample data) + `.env.example` present (no `.env`) | [x] | [x] | [x] | [x] | [x] |
| 3. Analyzer clean (`dart analyze` / `flutter analyze` with `lints` / `flutter_lints`) | [x] | [x] | [x] | [x] | [x] |
| 4. Minimum tests passing (C0 >= 12, C1 >= 20, C2 >= 8, C3 >= 8, C4 >= 10) | [x] | [x] | [x] | [x] | [x] |
| 5. No live network in unit/widget tests (fakes / `MockClient`) | [x] | [x] | [x] | [x] | [x] |
| 6. Covered by `scripts/verify.sh` and CI workflow | [x] | [x] | [x] | [x] | [x] |
| 7. Screenshots listed in `screenshots/README.md` (no fake images) | [x] | [x] | [x] | [x] | [x] |
| 8. Accessibility basics (`Semantics` labels on icon buttons, >=48dp tap targets; N/A for CLI C0) | N/A | [x] | [x] | [x] | [x] |
| 9. Listed in root `README.md` apps table and `docs/curriculum-map.md` | [x] | [x] | [x] | [x] | [x] |

---

## Audit Log

- **Phase 1 (Scaffold)**: Tracker created; no capstone applications built yet.
- **Audit #1 (Phase 7)**: All 5 capstones (`C0` 14 tests, `C1` 20 tests, `C2` 10 tests, `C3` 10 tests, `C4` 11 tests) and `backend/mock-api` (1 smoke test) implemented and verified offline with 0 analyzer issues; CI workflow (#6) and final README update pending Phase 8.
- **Audit #2 (Phase 8)**: Final pre-packaging audit passed — `./scripts/verify.sh` (32/32 packages), `.github/workflows/{ci,pages,release}.yml`, root `README.md` with Mermaid diagram & C1 case study, and `apps/01-shop-app` Web release build (`--dart-define=USE_MOCK=true`) verified.
