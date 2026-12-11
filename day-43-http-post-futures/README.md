# Day 43 — HTTP POST, Futures, Loading Indicators & Error Handling

## Goal
Introduce the Repository pattern (`ProductRepository`, `OrderRepository`) with `HttpProductRepository` and `MockProductRepository`, add async product creation with loading spinners, and catch errors cleanly with `AlertDialog`.

## Course Topics Covered
- Introduction
- On-Device vs Web Storage
- How to Connect Flutter to a Database
- Preparing Our Backend
- How To Send Http Requests
- Sending POST Requests
- Working with Futures in Dart
- Futures & Async Code
- Http Requests & Futures
- Showing a Loading Indicator
- Handling Errors Gracefully

## What I Built
- Created `backend/mock-api` (Express + JSON file store + `node:test` smoke test).
- Added `AppHttpException`, `ProductRepository` (`MockProductRepository`, `HttpProductRepository`), and `OrderRepository` (`MockOrderRepository`, `HttpOrderRepository`).
- Wired `ProductsProvider.addProduct` and `EditProductScreen` saving spinner + error dialog.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```
To test against the local Express backend:
```bash
cd ../backend/mock-api && npm install && npm start
cd ../../apps/01-shop-app && flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE=http://localhost:3000
```

## Key Concepts Learned
- Isolating HTTP calls inside `Repository` implementations keeps widgets independent of transport details and allows zero-network `MockRepository` demos.
- `AppConfig.useMock` (`bool.fromEnvironment('USE_MOCK', defaultValue: true)`) lets Web demos and tests run without a running backend.
- Wrapping `await provider.addProduct(...)` in `try` / `catch` / `finally` ensures `_isSaving` always resets even when requests fail.
- Always check `mounted` after an `await` before showing an `AlertDialog` or popping a route.
- Never connect Flutter directly to a database with embedded DB credentials—always talk through a REST/HTTP backend.

## Common Mistakes
- Forgetting `finally { if (mounted) setState(() => _isSaving = false); }`, leaving the spinner stuck forever after an error.
- Hardcoding `http://10.0.2.2:3000` inside repository code instead of `AppConfig.apiBaseUrl`.
- Calling `Navigator.pop()` before the `POST` Future completes, losing error feedback.

## Exercise For The Reader
Run `backend/mock-api` locally and point Dokan to it with `--dart-define=USE_MOCK=false`.
