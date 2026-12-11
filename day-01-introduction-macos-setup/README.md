# Day 01 — Introduction & macOS Setup

## Goal
Understand what Flutter is, how its layered architecture and Dart compilation pipeline produce native apps, how release channels work, and what is required on macOS.

## Course Topics Covered
- Introduction
- What is Flutter?
- Understanding the Flutter Architecture
- How Flutter & Dart Code Gets Compiled to Native Apps
- Understanding Flutter Versions
- Flutter macOS Setup
- macOS Development Environment

## Summary Notes
- **What is Flutter?** A cross-platform UI toolkit from Google using the Dart language and its own rendering engine (Skia / Impeller) instead of wrapping OEM UI controls.
- **Layered Architecture**: Embedder (platform host) -> C++ Engine (rendering, text layout, Dart VM/runtime) -> Dart Framework (Material/Cupertino, Widgets, Rendering, Foundation).
- **Compilation**: Debug builds use **JIT (Just-In-Time)** compilation for sub-second Stateful Hot Reload. Release builds use **AOT (Ahead-Of-Time)** compilation to ARM/x64 machine code (or JS/Wasm on the web) for fast startup and predictable frame times.
- **Release Channels**: `stable` (production), `beta` (preview), `master`/`main` (bleeding edge). Always pin SDK ranges in `pubspec.yaml`.
- **macOS Setup**: Requires Xcode + Command Line Tools (`xcode-select --install`), CocoaPods for iOS/macOS plugins, and `flutter doctor` verification.

## Key Concepts Learned
- Flutter owns every pixel on screen via its engine, which avoids OEM widget drift across OS versions.
- JIT enables developer velocity in debug mode, whereas AOT delivers native runtime performance in release mode.
- The Widget tree describes configuration; the Engine handles rasterization and platform event loops through the Embedder.
- Staying on the `stable` channel avoids breaking framework changes mid-project.
- `flutter doctor` is the single source of truth for diagnosing missing SDKs, licenses, or IDE plugins.

## Common Mistakes
- Benchmarking app performance in debug mode (JIT runs slower than AOT `--release` / `--profile`).
- Skipping `sudo xcodebuild -runFirstLaunch` or license acceptance after installing Xcode.
- Tracking `master` channel for learning or production projects instead of `stable`.

## Exercise For The Reader
Run `flutter --version` and `flutter doctor -v` on your machine, note your installed Dart SDK version, and compare how debug vs release builds differ in binary size on a starter app.
