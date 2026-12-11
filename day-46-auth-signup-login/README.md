# Day 46 — User Authentication, Signup/Login, Errors & Token Storage

## Goal
Add `AuthRepository` (`MockAuthRepository` + `HttpAuthRepository`), `AuthProvider` with local token persistence via `shared_preferences`, and `AuthScreen` supporting login, signup, validation, error `AlertDialog`, and one-tap demo sign-in.

## Course Topics Covered
- Introduction
- How Authentication Works
- Prepare Backend
- Adding the Auth Screen
- Adding User Signup
- Allowing Users to Log In
- Handling Authentication Errors
- Managing the Auth Token Locally (in the App)

## What I Built
- Added `lib/repositories/auth_repository.dart` (`AuthSession`, `AuthRepository`, `MockAuthRepository`, `HttpAuthRepository`).
- Added `lib/providers/auth_provider.dart` managing `isAuth`, `token`, `userId`, `signup`, `login`, `tryAutoLogin`, and `logout`.
- Built `lib/screens/auth_screen.dart` with Login/Sign Up mode toggle, confirm-password validation, loading spinner, error `AlertDialog`, and Demo Login button.
- Updated `lib/main.dart` to gate home between `ProductsOverviewScreen` and `_AutoLoginGate` -> `AuthScreen`.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- Token-based auth exchanges credentials once (`POST /auth/login` or `/auth/signup`) and stores a short-lived `AuthSession` locally.
- `AuthProvider.isAuth` validates both token presence and `expiryDate.isAfter(DateTime.now().toUtc())`.
- `AuthScreen` switches between Login and Sign Up without duplicating forms, adding confirm-password validation only in signup mode.
- Mapping `AppHttpException` messages into `AlertDialog` keeps server errors clear (wrong password, duplicate email).
- `SharedPreferences.setMockInitialValues({})` makes session persistence tests fast and deterministic.

## Common Mistakes
- Storing raw passwords in `shared_preferences` instead of only the token, userId, and expiry timestamp.
- Leaving the confirm-password validator active while in Login mode.
- Forgetting to cancel `_authTimer` inside `AuthProvider.dispose()`.

## Exercise For The Reader
Run `backend/mock-api` and create a real account on `AuthScreen` with `--dart-define=USE_MOCK=false`.
