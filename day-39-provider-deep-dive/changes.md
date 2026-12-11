# Day 39 Changes (`apps/01-shop-app`)

- Updated `lib/providers/products_provider.dart` with `toggleFavoriteLocal(String id)`
- Updated `lib/widgets/products_grid.dart` to provide nested `Product` via `ChangeNotifierProvider<Product>.value` and `context.watch`
- Updated `lib/widgets/product_item.dart` to use `Consumer<Product>` on the favorite `IconButton` with `Semantics` and >=48dp tap target
- Updated `lib/screens/products_overview_screen.dart` with local `_showOnlyFavorites` filter menu
- Added favorite & filter widget test in `test/shop_app_test.dart`
