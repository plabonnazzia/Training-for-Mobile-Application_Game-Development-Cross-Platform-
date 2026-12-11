# Day 44 — Fetching Data, Pull-to-Refresh, PATCH Updates & Optimistic Deleting

## Goal
Fetch products on screen startup, add `RefreshIndicator` pull-to-refresh on both catalog and management screens, implement `PATCH` product updates, and support optimistic delete with rollback on HTTP failure.

## Course Topics Covered
- Fetching Data, initState & "of(context)"
- How to Transform Fetched Data
- Implementing Pull-to-Refresh
- Updating Data via PATCH Requests
- Utilizing Optimistic Updating

## What I Built
- Updated `ProductsOverviewScreen` to call `fetchAndSetProducts` in `initState` (`Future.microtask`) with loading and error-retry UI plus `RefreshIndicator`.
- Added `RefreshIndicator` and optimistic `deleteProduct` with rollback + `SnackBar` feedback in `UserProductsScreen`.
- Verified `ProductsProvider.updateProduct` (`PATCH`) and optimistic delete rollback in `test/shop_app_test.dart`.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- Calling `context.read<ProductsProvider>()` inside `Future.microtask` in `initState` avoids modifying provider state synchronously during widget build.
- `RefreshIndicator` requires a scrollable child (`AlwaysScrollableScrollPhysics`) even when the list is empty so users can still pull to refresh.
- Optimistic updates remove/mutate the local item immediately for snappy UX, keep a backup reference, and restore it inside `catch` if the server rejects the request.
- `PATCH` updates modify only provided fields on the backend while preserving server-owned attributes like `isFavorite`.
- Separating `MockProductRepository` and `HttpProductRepository` makes failure-rollback tests deterministic without real sockets.

## Common Mistakes
- Calling `notifyListeners()` synchronously inside `initState`, triggering `setState() or markNeedsBuild() called during build`.
- Leaving `ListView` non-scrollable when empty, which prevents `RefreshIndicator` from triggering.
- Forgetting to re-insert the deleted item at its original `index` when rolling back.

## Exercise For The Reader
Add a search query parameter to `fetchProducts` so pulling to refresh filters items from `backend/mock-api`.
