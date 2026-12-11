# Day 45 Changes (`apps/01-shop-app`)

- Updated `lib/providers/orders_provider.dart` to back `fetchAndSetOrders` and `addOrder` with `OrderRepository`
- Updated `lib/screens/orders_screen.dart` to use `FutureBuilder` with cached `_ordersFuture`, error state, and Retry action
- Updated `lib/screens/cart_screen.dart` with async `_OrderNowButton` loading state and error `SnackBar`
- Updated `lib/widgets/product_item.dart` to use optimistic `toggleFavoriteStatus` with error `SnackBar`
- Updated `lib/main.dart` to inject `OrderRepository` and added unit + widget tests in `test/shop_app_test.dart`
