# Architecture Overview

## Repository Structure

```text
flutter-mobile-app-50-days/
├── day-01-... to day-50-...   # 50 daily learning modules (theory, demos, or app-day notes)
├── apps/
│   ├── 00-dart-fundamentals/  # C0: DartKit pure Dart CLI + examples
│   ├── 01-shop-app/           # C1: Dokan flagship e-commerce app
│   ├── 02-news-reader/        # C2: Khobor news reader app
│   ├── 03-weather-bd/         # C3: Abohawa BD weather extension app
│   └── 04-hisab-khata/        # C4: Hisab Khata ledger extension app
├── backend/mock-api/          # Local Express + JSON file store for C1
├── docs/                      # Architecture, ADRs, curriculum map, publishing & testing guides
├── scripts/verify.sh          # Unified Dart/Flutter/Node verification runner
├── screenshots/README.md      # Manual screenshot capture checklist
└── .github/workflows/         # CI, GitHub Pages demo, and demo release builds
```

## Capstone State & Data Flow (`apps/01-shop-app` — Dokan)

- **Presentation Layer**: Material 3 widgets using `Consumer`, `context.watch`, and `context.read`, localized with `en`/`bn` ARB files and supporting light/dark themes.
- **State Layer (`ChangeNotifier`)**:
  - `AuthProvider`: manages signup, login, token persistence in `shared_preferences`, and auto-logout timers.
  - `ProductsProvider` & `OrdersProvider`: wired via `ChangeNotifierProxyProvider<AuthProvider, ...>` so auth tokens and `userId` propagate automatically.
  - `CartProvider`: manages in-memory cart items, totals, and undo support.
- **Data Layer (Repository Pattern)**:
  - Interfaces: `ProductRepository`, `AuthRepository` (plus `OrderRepository` / order methods — recorded in `docs/decisions.md`).
  - Implementations: `HttpRepository` (targets `backend/mock-api`) and `MockRepository` (zero-config in-memory + `shared_preferences` mode enabled by default when `USE_MOCK=true`).

## Cross-Platform Safety Rules

- No unguarded `dart:io` imports in shared app code; platform checks use `kIsWeb`, `defaultTargetPlatform`, or conditional imports.
- API configuration uses `--dart-define=API_BASE=...` and `--dart-define=USE_MOCK=...` rather than hardcoded URLs inside widgets.
- Responsive layouts use `LayoutBuilder` and constrained widths for phone, tablet, and desktop/web viewports.
