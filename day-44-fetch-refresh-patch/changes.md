# Day 44 Changes (`apps/01-shop-app`)

- Updated `lib/screens/products_overview_screen.dart` with `initState` `fetchAndSetProducts`, loading/error-retry UI, and `RefreshIndicator`
- Updated `lib/screens/user_products_screen.dart` with `RefreshIndicator` and optimistic `deleteProduct` rollback `SnackBar`
- Added unit and widget tests in `test/shop_app_test.dart` for `PATCH` update, pull-to-refresh, and optimistic delete rollback
