# Day 39 — Provider Deep Dive

## Goal
Use nested `ChangeNotifierProvider.value` per product item, `Consumer<Product>` for targeted rebuilds, `extends` vs `with ChangeNotifier`, and separate local filter state from app-wide provider state.

## Course Topics Covered
- Working with Providers & Listeners
- Inheritance ("extends") vs Mixins ("with")
- Providing non-Objects
- Listening in Different Places & Ways
- Using Nested Models & Providers
- Exploring Alternative Provider Syntaxes
- Using "Consumer" instead of "Provider.of"
- Local State vs App-wide State

## What I Built
- Updated `ProductsGrid` to wrap each `ProductItem` in `ChangeNotifierProvider<Product>.value`.
- Refactored `ProductItem` to use `Provider.of<Product>(context, listen: false)` for static metadata and `Consumer<Product>` around the favorite icon button only.
- Converted `ProductsOverviewScreen` to hold local `_showOnlyFavorites` filter state via `PopupMenuButton`.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- `class Product with ChangeNotifier` (mixin) leaves a model free to `extend` another base class, whereas `extends ChangeNotifier` uses single inheritance.
- `ChangeNotifierProvider.value` should be used inside `ListView.builder` / `GridView.builder` for existing objects so recycled list items stay synced without recreating providers.
- Wrapping only the favorite icon in `Consumer<Product>` keeps the rest of `ProductItem` from rebuilding when toggled.
- `context.watch<T>()` subscribes to rebuilds; `context.read<T>()` reads once inside callbacks (matching `Provider.of<T>(context, listen: false)`).
- Screen-specific UI toggles like "Only Favorites" belong in local `StatefulWidget` state rather than global providers.

## Common Mistakes
- Using `ChangeNotifierProvider(create: ...)` instead of `.value` inside `GridView.builder` / `ListView.builder`, which can attach stale items when widgets recycle.
- Calling `context.watch<T>()` inside an `onPressed` callback (throws a Provider listener error).
- Putting ephemeral screen filter flags into global providers unnecessarily.

## Exercise For The Reader
Add a `Consumer<Product>` favorite toggle button onto `ProductDetailScreen`'s `AppBar` actions as well.
