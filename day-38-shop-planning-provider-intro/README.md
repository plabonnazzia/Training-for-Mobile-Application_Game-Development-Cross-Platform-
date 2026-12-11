# Day 38 — Shop App Planning & Provider Introduction

## Goal
Plan the flagship **Dokan** (`apps/01-shop-app`) architecture, define the `Product` model, render a responsive products grid, configure global theming/routes, and introduce `ChangeNotifierProvider`.

## Course Topics Covered
- Introduction
- Planning the App
- Defining a Data Model
- Working on the "Products" Grid & Item Widgets
- Styling & Theming the App
- Adding Navigation to the App
- Why State Management? And what is "State" and "State Management"?
- Understanding the "Provider" Package & Approach

## What I Built
Started **C1 (`apps/01-shop-app` — Dokan)** with `Product` model, `ProductsProvider`, `ProductsOverviewScreen`, responsive `ProductsGrid` + `ProductItem`, `ProductDetailScreen`, `CurrencyFormatter` (`৳`), and `AppConfig` (`--dart-define=USE_MOCK`).

## How To Run
```bash
cd ../apps/01-shop-app
flutter pub get
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- Lifting shared catalog state out of individual widgets into `ProductsProvider` avoids prop-drilling across screens.
- `ChangeNotifierProvider` creates and disposes a `ChangeNotifier` tied to the widget tree's lifecycle.
- Responsive `LayoutBuilder` breakpoints adapt `ProductsGrid` cleanly from 2 columns on phones to 4 on desktop/web.
- Centralizing `AppConfig` (`USE_MOCK`, `API_BASE`) keeps environment logic out of UI widgets.
- `CurrencyFormatter` wraps `intl` `NumberFormat` so prices consistently render with `৳`.

## Common Mistakes
- Constructing `ProductsProvider()` inside `build()` without `Provider` (recreating state on every rebuild).
- Passing full `Product` objects via named-route strings instead of passing `product.id` and reading from `ProductsProvider`.
- Hardcoding `crossAxisCount: 2` without considering wide tablet/desktop viewports.

## Exercise For The Reader
Add a 5th sample product to `sampleSeedProducts` and verify it appears automatically in `ProductsGrid`.
