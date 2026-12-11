# Day 46 Changes (`apps/01-shop-app`)

- Added `lib/repositories/auth_repository.dart` (`AuthSession`, `MockAuthRepository`, `HttpAuthRepository`)
- Added `lib/providers/auth_provider.dart` with `signup`, `login`, `loginDemo`, `tryAutoLogin`, and `shared_preferences` persistence
- Added `lib/screens/auth_screen.dart` with Login/Sign Up switch, validation, error `AlertDialog`, and Demo Login
- Updated `lib/main.dart` and `test/shop_app_test.dart` with auth gating and auth UI tests
