# Troubleshooting Guide

## 1. Running Lesson Demos on a Device or Emulator
Lesson-demo directories (`day-03` to `day-26`, `day-36`, `day-37`) omit platform runner directories (`android/`, `ios/`, `web/`, etc.) to keep the repository lightweight.
- `flutter analyze` and `flutter test` work without platform folders.
- To launch a demo on a device/emulator/browser, run inside that day's folder:
  ```bash
  flutter create .
  flutter run
  ```

## 2. Android Emulator Cannot Reach Local Mock API
Android emulators map `127.0.0.1` to the emulator itself, not the host machine.
- Use `http://10.0.2.2:3000` when running `apps/01-shop-app` on an Android emulator with `USE_MOCK=false`:
  ```bash
  flutter run --dart-define=USE_MOCK=false --dart-define=API_BASE=http://10.0.2.2:3000
  ```
- On Web or desktop on the same host, pass `http://localhost:3000`.

## 3. Web Build CORS Errors Against Local Backend
`backend/mock-api` enables CORS headers (`Access-Control-Allow-Origin: *`) for local development. Ensure the Express server is running on port `3000` before launching with `--dart-define=USE_MOCK=false`.

## 4. `dart:io` Compilation Error on Flutter Web
Never import `dart:io` directly in shared widgets or services. Use `kIsWeb` from `package:flutter/foundation.dart` or conditional exports (`import 'platform_stub.dart' if (dart.library.io) 'platform_io.dart'`).

## 5. Missing `NEWS_API_KEY` or Offline Mode
Both C0 (`DartKit`) and C2 (`Khobor`) fall back to bundled sample JSON automatically when `NEWS_API_KEY` is omitted or empty.
