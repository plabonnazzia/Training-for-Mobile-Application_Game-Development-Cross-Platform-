# Dokan (`apps/01-shop-app`) — Flagship E-Commerce Capstone (C1)

> **Origin:** Follows the practical e-commerce curriculum of Days 38–49 in the 50-day outline (*Training for Mobile Application/Game Development (Cross Platform)*, 2021), extended with the Repository pattern (`USE_MOCK` flag), `backend/mock-api` integration, Hind Siliguri typography, `en`/`bn` localization, and dark mode.

---

## Purpose
Dokan ("Shop" in Bengali) is a multi-screen e-commerce Flutter application demonstrating reactive state management (`Provider` + `ChangeNotifierProxyProvider`), form validation, optimistic CRUD with rollback, token-based authentication, animations, and responsive Material 3 UI.

## Features
- **Authentication (`Day 46–47`)**: Login / Sign Up form with animated mode toggle, local token persistence (`shared_preferences`), auto-login gate, expiry-based auto-logout timer, and one-tap **Demo Login**.
- **Catalog & Product Detail (`Day 38–39, 49`)**: Responsive grid (`ProductsOverviewScreen`), All vs Favorites filter, per-item `Consumer<Product>` favorite toggle with optimistic rollback, `Hero` + `SliverAppBar` detail view, and fade-in image placeholders with offline fallbacks.
- **Shopping Cart & Orders (`Day 40, 45, 48–49`)**: `CartBadge` action icon, undo `SnackBar`, `Dismissible` with `confirmDismiss` `AlertDialog`, async checkout, and `FutureBuilder` `OrdersScreen` with animated expandable `OrderCard`.
- **Product Management CRUD (`Day 41–44`)**: `UserProductsScreen` with `RefreshIndicator` pull-to-refresh, `EditProductScreen` with live image URL preview and all-field validation, `POST`/`PATCH` persistence, and optimistic `DELETE` rollback.
- **Localization, Typography & Accessibility**: `en` and `bn` ARB localization (`flutter gen-l10n`), bundled Hind Siliguri OFL font, Light/Dark `ThemeMode` toggle in `AppDrawer`, `Semantics` labels on icon buttons, and `>= 48dp` tap targets.

## Days Covered
- `day-38-shop-planning-provider-intro` .. `day-49-fade-hero-slivers-transitions` (committed and tagged `shop-day-38` through `shop-day-49`).

## How To Run

### Offline / Demo Mode (Default — Zero API Keys)
```bash
cd apps/01-shop-app
flutter pub get
flutter gen-l10n
flutter analyze --no-pub
flutter test --no-pub -j 1
flutter run --dart-define=USE_MOCK=true
```

### Connected to Local Mock API (`backend/mock-api`)
```bash
# Terminal 1
cd backend/mock-api
npm install
npm test
npm start

# Terminal 2
cd apps/01-shop-app
flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE=http://localhost:3000
```

## Architecture
- **Repositories (`lib/repositories/`)**: `AuthRepository`, `ProductRepository`, and `OrderRepository` each provide `Mock*` and `Http*` implementations selected via `AppConfig.useMock`.
- **Providers (`lib/providers/`)**: `AuthProvider`, `ProductsProvider`, `OrdersProvider`, `CartProvider`, and `SettingsProvider`, wired via `MultiProvider` and `ChangeNotifierProxyProvider`.
- **Screens & Widgets (`lib/screens/`, `lib/widgets/`)**: Thin declarative UI consuming state and handling async dialogs/snackbars safely with `mounted` checks.

## Case Study: Problem → Trade-offs → Result
- **Problem**: The outline builds Firebase-style HTTP calls directly inside providers and widgets, making offline unit testing brittle and requiring live cloud credentials for anyone cloning the repo.
- **Trade-offs**: Introducing `ProductRepository`, `OrderRepository`, and `AuthRepository` with `USE_MOCK=true` adds a thin abstraction layer, and using `shared_preferences` keeps Web/desktop demos simple (while noting in `docs/decisions.md` ADR-005 that production apps must use `flutter_secure_storage`). Using `ChangeNotifierProxyProvider` preserves existing `ProductsProvider`/`OrdersProvider` instances on token updates (ADR-002).
- **Result**: Dokan runs out-of-the-box offline with `Mock*` repositories, connects cleanly to `backend/mock-api` when `USE_MOCK=false`, and passes 20 automated offline unit and widget tests with zero analyzer warnings.

## Limitations
- Local `shared_preferences` token storage is for learning/demo purposes only (not production-grade encrypted storage).
- Built-in sample catalog images require network access to load remote photos; offline environments render graceful Material icon placeholders.

## Screenshots
See [`../../screenshots/README.md`](../../screenshots/README.md) for the planned manual capture checklist (`c1-auth.png` through `c1-dark-bn.png`).
