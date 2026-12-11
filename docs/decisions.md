# Architecture Decision Records (ADRs)

This document captures key technical decisions, trade-offs, and package compatibility choices across the 50-day repository.

## ADR-001: Pinning Dart SDK Constraint to Installed Toolchain
- **Context**: Rule 4 requires pinning the Dart SDK constraint to the installed version (`Flutter 3.50.3` / `Dart 3.14.3` in the build environment).
- **Decision**: Every `pubspec.yaml` declares `environment: sdk: ^3.14.3` (equivalent to `>=3.14.3 <4.0.0`).
- **Consequence**: Guarantees reproducible static analysis and sound null-safety behavior across `scripts/verify.sh` and CI.

## ADR-002: Using `ChangeNotifierProxyProvider` for Outline's "ProxyProvider"
- **Context**: Day 47 of the public outline refers to `ProxyProvider` for attaching auth tokens to `Products` and `Orders`.
- **Decision**: Use `ChangeNotifierProxyProvider<AuthProvider, ProductsProvider>` (and `OrdersProvider`) from `package:provider`.
- **Consequence**: Plain `ProxyProvider` does not automatically subscribe to or dispose `ChangeNotifier` instances; `ChangeNotifierProxyProvider` preserves reactive UI updates and proper lifecycle management.

## ADR-003: Repository Pattern + `USE_MOCK` Compile-Time Flag
- **Context**: Capstone apps must run immediately with zero API keys or running backend servers, while still supporting real HTTP integration against `backend/mock-api`.
- **Decision**: Abstract data access behind repository interfaces (`ProductRepository`, `AuthRepository`, `OrderRepository`) and select `MockRepository` vs `HttpRepository` using `const bool.fromEnvironment('USE_MOCK', defaultValue: true)`.
- **Consequence**: Web demos (GitHub Pages), unit/widget tests, and offline evaluations work out of the box, while `--dart-define=USE_MOCK=false` exercises the Express backend.

## ADR-004: Sample Image Placeholders with Offline `errorBuilder` Fallbacks
- **Context**: Sample data must not commit third-party copyrighted artwork, and apps must render gracefully offline.
- **Decision**: Sample product and news items use deterministic placeholder image URLs paired with `Image.network(..., errorBuilder: ...)` (and `FadeInImage` placeholders in C1) that fall back to local Material icons/containers when offline.
- **Consequence**: Apps never crash or display broken image assertions without network access.

## ADR-005: Token Storage (`shared_preferences` vs `flutter_secure_storage`)
- **Context**: Day 47 stores auth tokens locally for auto-login across app restarts.
- **Decision**: Use `shared_preferences` in this learning portfolio for cross-platform simplicity (including Web `localStorage` and desktop targets).
- **Consequence**: In a production application, tokens and sensitive credentials **must** use encrypted platform storage such as `flutter_secure_storage` (Keychain on iOS/macOS, EncryptedSharedPreferences/Keystore on Android) rather than plaintext `shared_preferences`.

## ADR-006: Package Selection & Cross-Platform Compatibility

| Package | Purpose | Supported Platforms (pub.dev) | Justification |
|---|---|---|---|
| `material_ui` | Material 3 widgets (`MaterialApp`, `Scaffold`, etc.) | Android, iOS, Web, Windows, macOS, Linux | Required in Flutter 3.47+/3.50+ where `package:flutter/material.dart` is deprecated |
| `cupertino_ui` | Cupertino widgets (`CupertinoButton`, `CupertinoAlertDialog`) | Android, iOS, Web, Windows, macOS, Linux | Required in Flutter 3.47+/3.50+ for adaptive Apple UI alongside `material_ui` |
| `provider` | State management (`ChangeNotifier`, `ChangeNotifierProxyProvider`) | Android, iOS, Web, Windows, macOS, Linux | Core outline package |
| `http` | REST calls & `MockClient` testing | Android, iOS, Web, Windows, macOS, Linux | Core outline package |
| `shared_preferences` | Local key-value persistence | Android, iOS, Web, Windows, macOS, Linux | Cross-platform persistence |
| `url_launcher` | Opening news articles in browser | Android, iOS, Web, Windows, macOS, Linux | Core outline package (Days 33–34) |
| `intl` | Currency (`৳`), dates, ARB localization | Android, iOS, Web, Windows, macOS, Linux | Required for `en`/`bn` & `৳` formatting |
| `flutter_localizations` | Material/Cupertino delegates for `en` & `bn` | Android, iOS, Web, Windows, macOS, Linux | Standard Flutter SDK localization |
| `flutter_lints` / `lints` | Static analysis rules | All Dart/Flutter targets | Standard lint enforcement |

## ADR-007: Dedicated `OrderRepository` Alongside `ProductRepository` & `AuthRepository`
- **Context**: C1 (`apps/01-shop-app`) could either place order endpoints inside `ProductRepository` or isolate them in a dedicated `OrderRepository`.
- **Decision**: Separated `OrderRepository` (`lib/repositories/order_repository.dart`) from `ProductRepository` and `AuthRepository`.
- **Consequence**: Keeps each repository small, single-purpose, and independently mockable in provider and widget tests.

## ADR-008: Custom `CustomPaint` Chart in C4 (`apps/04-hisab-khata`)
- **Context**: C4 requires a 7-day bar chart summarizing daily income vs expenses.
- **Decision**: Implemented `WeeklyBarChart` using Flutter's built-in `CustomPaint` / `CustomPainter` instead of adding a third-party charting dependency.
- **Consequence**: Zero external chart package maintenance, crisp rendering on all platforms, and direct practice of Flutter canvas coordinates.

*(Additional packages, if any are introduced in later phases, will be logged here with a one-line justification.)*
