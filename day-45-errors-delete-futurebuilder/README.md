# Day 45 — Error Handling, Optimistic Favorites, Async Orders & FutureBuilder

## Goal
Add optimistic favorite status toggling with rollback, wire `OrdersProvider` to `OrderRepository` (`fetchAndSetOrders` + `addOrder`), and build `OrdersScreen` using `FutureBuilder` with cached future and retry handling.

## Course Topics Covered
- Error Handling for Delete & Favorites
- Storing Orders in the Web
- Fetching Orders & Using `FutureBuilder`

## What I Built
- Updated `ProductItem` and `ProductsProvider.toggleFavoriteStatus` for optimistic favorite toggling with rollback and `SnackBar` feedback.
- Wired `OrdersProvider` to `OrderRepository` (`MockOrderRepository` / `HttpOrderRepository`).
- Updated `CartScreen` with an async `_OrderNowButton` spinner and error handling.
- Updated `OrdersScreen` to use a cached `_ordersFuture` in `FutureBuilder<void>` with loading spinner, retry button on error, and `Consumer<OrdersProvider>`.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- Storing the `Future` in `initState` (`late Future<void> _ordersFuture`) prevents `FutureBuilder` from re-firing HTTP requests on unrelated widget rebuilds.
- Optimistic favorite toggling flips UI state instantly and only notifies with an error `SnackBar` after rolling back on failure.
- Checking `snapshot.connectionState == ConnectionState.waiting` and `snapshot.hasError` cleanly handles loading and failure states inside `FutureBuilder`.
- Keeping order creation async in `CartScreen` disables double-submission while the request is in flight.
- Separating `OrderRepository` from `ProductRepository` keeps product catalog and checkout workflows decoupled.

## Common Mistakes
- Passing `provider.fetchAndSetOrders()` directly into `FutureBuilder(future: ...)` inside `build()`, causing infinite re-fetches whenever `notifyListeners()` triggers.
- Calling `cart.clear()` before `await ordersProvider.addOrder(...)` succeeds, which wipes the cart even when checkout fails.
- Not checking `mounted` in `finally` before clearing `_isPlacing`.

## Exercise For The Reader
Add a `RefreshIndicator` inside the populated `OrdersScreen` `ListView` to re-fetch orders from `backend/mock-api`.
