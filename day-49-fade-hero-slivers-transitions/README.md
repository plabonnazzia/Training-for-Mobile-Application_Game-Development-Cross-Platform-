# Day 49 — Image Fade-In, Hero, Slivers, Custom Route Transitions & Polish

## Goal
Complete Dokan (`apps/01-shop-app`) with smooth image fade-in placeholders, `Hero` + `SliverAppBar` detail transitions, animated order cards, custom page route transitions, Hind Siliguri font, `en`/`bn` localization, and dark mode.

## Course Topics Covered
- Fading Loaded Images In (And Showing a Placeholder)
- Adding a "Hero" Transition
- Working with Slivers
- Animating Order Boxes
- Implementing Custom Route Transitions
- Wrap Up

## What I Built
- Added fade-in `frameBuilder` + offline `errorBuilder` fallback and `Hero(tag: product.id)` to `ProductItem`.
- Upgraded `ProductDetailScreen` to `CustomScrollView` + `SliverAppBar` + `Hero` + `SliverList`.
- Added `AnimatedContainer` expansion in `OrderCard` and `CustomPageTransitionsBuilder` in `lib/helpers/custom_route.dart`.
- Bundled official Hind Siliguri OFL fonts, `en`/`bn` ARB localizations (`lib/l10n/`), `SettingsProvider` (dark mode + locale persistence), and expanded `test/shop_app_test.dart` to 20 tests.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- `SliverAppBar` with `FlexibleSpaceBar` integrates smoothly with `Hero` transitions for collapsing product headers.
- `Image.network` `frameBuilder` combined with `AnimatedOpacity` gives smooth image fade-in without external asset dependencies.
- `PageTransitionsTheme` applies a unified `CustomPageTransitionsBuilder` across all named routes from one central place.
- `flutter gen-l10n` generates type-safe `AppLocalizations` from ARB files so toggling `Locale('bn')` updates the UI immediately.
- Pairing `HindSiliguri` with `en` and `bn` text ensures consistent Bangla and Latin typography in light and dark themes.

## Common Mistakes
- Using two `Hero` widgets with duplicate tags inside the same route tree.
- Placing non-sliver widgets directly inside `CustomScrollView.slivers` instead of wrapping them with `SliverToBoxAdapter` or `SliverList`.
- Forgetting `GlobalMaterialLocalizations.delegate` alongside `AppLocalizations.delegate`.

## Exercise For The Reader
Add a custom `SlidePageRoute` option for `EditProductScreen` while keeping fade transitions for catalog navigation.
