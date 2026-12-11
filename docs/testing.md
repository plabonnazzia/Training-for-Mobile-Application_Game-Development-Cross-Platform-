# Testing Guide

## Principles

1. **Zero live network calls in automated tests**: Every HTTP-dependent test uses `package:http/testing.dart` (`MockClient`) or a fake repository implementation.
2. **Every lesson demo has at least one widget test**: Lesson-demo folders (`day-03` to `day-26`, `day-36`, `day-37`) verify rendering and primary user interactions without needing generated `android/` or `ios/` folders.
3. **Minimum Capstone Test Targets**:
   - **C0 (`apps/00-dart-fundamentals`)**: >= 12 unit tests (`dart test`)
   - **C1 (`apps/01-shop-app`)**: >= 20 unit & widget tests (`flutter test`)
   - **C2 (`apps/02-news-reader`)**: >= 8 unit & widget tests (`flutter test`)
   - **C3 (`apps/03-weather-bd`)**: >= 8 unit & widget tests (`flutter test`)
   - **C4 (`apps/04-hisab-khata`)**: >= 10 unit & widget tests (`flutter test`)
   - **Backend (`backend/mock-api`)**: `npm test` smoke tests (`node --test`)

## Commands

Run the full repository verification suite:

```bash
./scripts/verify.sh
```

Run checks for a single package:

```bash
# Pure Dart (C0)
cd apps/00-dart-fundamentals
dart pub get
dart analyze --fatal-infos
dart test

# Any Flutter app or lesson demo
cd apps/01-shop-app
flutter pub get
flutter analyze
flutter test
```
