# Day 07 — Running Apps on Different Devices

## Goal
Understand how to run Flutter apps on real Android/iOS devices and emulators/simulators, and inspect target platforms safely across mobile, desktop, and web.

## Course Topics Covered
- Introduction
- Running the App on a Real Android Device
- Running the App on an Android Emulator
- Running the App on a Real iOS Device
- Running the App on an iOS Emulator

## What I Built
A cross-platform device inspector demo (`lib/main.dart`) that displays `defaultTargetPlatform`, `kIsWeb`, and OS details obtained via a conditional export (`lib/platform_info.dart`) so `dart:io` never breaks Flutter Web compilation.

## Device Setup Notes
- **Real Android Device**: Enable *Developer Options* + *USB Debugging*, connect via USB, accept the RSA prompt, and verify with `flutter devices`.
- **Android Emulator**: Create an AVD in Android Studio Device Manager and launch with `flutter emulators --launch <id>`.
- **Real iOS Device (macOS only)**: Trust the computer, sign the `Runner` target in Xcode with an Apple ID / developer profile, and trust the developer certificate in iOS Settings.
- **iOS Simulator (macOS only)**: Launch via `open -a Simulator` and `flutter run`.

## How To Run
```bash
flutter pub get
flutter analyze
flutter test
```
To run on a device or browser:
```bash
flutter create .
flutter run
```

## Key Concepts Learned
- Always use `defaultTargetPlatform` and `kIsWeb` inside UI widgets instead of unguarded `dart:io` `Platform`.
- Conditional imports (`if (dart.library.io)`) isolate `dart:io` code so the same codebase compiles cleanly for Web and Native targets.
- `flutter devices` lists every connected physical device, emulator, desktop, and browser target.
- Android USB debugging requires accepting the host RSA fingerprint dialog on the phone screen.
- iOS physical device deployment requires valid code signing in Xcode even for local debug testing.

## Common Mistakes
- Importing `dart:io` directly in a shared widget file, breaking `flutter build web`.
- Assuming `TargetPlatform` tells you whether the app is running on the web (`defaultTargetPlatform` still reports the host OS on web, so check `kIsWeb` first).
- Forgetting to switch USB mode on Android (e.g., charging-only cable without data lines).

## Exercise For The Reader
Extend `lib/platform_info_io.dart` and `lib/platform_info_stub.dart` to return the Dart runtime version string (`Platform.version` on IO vs `'Web JS/Wasm'` on web).
