# Day 47 — ProxyProvider Token Propagation, Per-User Data, Auto-Login & Auto-Logout

## Goal
Connect `AuthProvider` to `ProductsProvider` and `OrdersProvider` using `ChangeNotifierProxyProvider`, isolate per-user favorites/products/orders, add drawer Logout, and verify auto-login and expiry-based auto-logout.

## Course Topics Covered
- Using the "ProxyProvider" and Attaching the Token to Outgoing Http Requests
- Adding the Token to All Requests
- Connecting the "Favorite" Status to Users
- Attaching Products to Users & Filtering By Creator
- Attaching Orders to Users
- Adding a Logout Functionality
- Automatically Logging Users Out (After Some Time)
- Automatically Logging Users In

## What I Built
- Replaced static providers in `lib/main.dart` with `ChangeNotifierProxyProvider<AuthProvider, ProductsProvider>` and `ChangeNotifierProxyProvider<AuthProvider, OrdersProvider>`.
- Added `updateAuth` on `ProductsProvider` and `OrdersProvider` so token updates preserve existing state instead of recreating the provider.
- Added user email header and Logout tile in `lib/widgets/app_drawer.dart`.
- Added unit and widget tests for `tryAutoLogin`, `logout`, and drawer Logout navigation.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- `ChangeNotifierProxyProvider` is preferred over plain `ProxyProvider` when the dependent object is a `ChangeNotifier` (documented in `docs/decisions.md` ADR-002).
- Reusing the `previous` provider instance inside `update` prevents losing loaded catalog/order state when `AuthProvider` notifies listeners.
- Auto-login reads a serialized `AuthSession` from `shared_preferences` and rejects expired tokens immediately.
- Auto-logout schedules a `Timer` for `expiryDate.difference(DateTime.now().toUtc())` and clears stored session state when triggered.
- Always navigate back to `/` before calling `logout()` so nested pushed routes do not remain stacked above `AuthScreen`.

## Common Mistakes
- Instantiating a brand-new `ProductsProvider(...)` on every `ChangeNotifierProxyProvider.update` call, discarding loaded items and breaking listeners.
- Leaving the drawer open during logout without popping/replacing routes.
- Storing tokens in `shared_preferences` in production instead of `flutter_secure_storage` (see `docs/decisions.md` ADR-005).

## Exercise For The Reader
Set token expiry to 5 seconds in `MockAuthRepository` and observe `DokanApp` automatically return to `AuthScreen`.
