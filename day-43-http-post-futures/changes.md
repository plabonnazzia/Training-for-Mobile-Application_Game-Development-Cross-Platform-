# Day 43 Changes (`apps/01-shop-app` + `backend/mock-api`)

- Built `backend/mock-api` (Express REST endpoints, CORS, JSON storage, `npm test` smoke suite)
- Added `lib/models/http_exception.dart` (`AppHttpException`)
- Added `lib/repositories/product_repository.dart`, `lib/repositories/order_repository.dart`
- Updated `lib/providers/products_provider.dart`, `lib/screens/edit_product_screen.dart`, and `lib/main.dart` for async `addProduct` with loading spinner and error `AlertDialog`
- Added ADR-007 in `docs/decisions.md` documenting separate `OrderRepository`
