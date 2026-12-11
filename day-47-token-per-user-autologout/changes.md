# Day 47 Changes (`apps/01-shop-app`)

- Updated `lib/main.dart` to wire `ChangeNotifierProxyProvider<AuthProvider, ProductsProvider>` and `ChangeNotifierProxyProvider<AuthProvider, OrdersProvider>`
- Added `updateAuth` in `lib/providers/products_provider.dart` and `lib/providers/orders_provider.dart`
- Updated `lib/widgets/app_drawer.dart` with user email title and Logout tile
- Refined `MockProductRepository` user resolution and added auto-login/logout tests in `test/shop_app_test.dart`
