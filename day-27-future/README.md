# Day 27 — The `Future` Function

## Goal
Understand how Dart represents single asynchronous values with `Future<T>`, callbacks (`.then`), error handling (`.catchError`), and `.whenComplete()`.

## Course Topics Covered
- The 'Future' function (assumed split: 4h of 6h)

> **Boundary note:** Days 27–29 overlap in the public outline (`"Day 27-28 The 'Future' function (6hr)"` and `"Day 28-29 'async' and 'await' (6hr)"`). As documented in [docs/curriculum-map.md](../docs/curriculum-map.md), Day 27 covers the first 4h of `Future`.

## What I Built
No duplicate `pubspec.yaml` here—runnable Dart code and unit tests live in **C0 (`apps/00-dart-fundamentals`)**:
- [apps/00-dart-fundamentals/example/01_future_basics.dart](../apps/00-dart-fundamentals/example/01_future_basics.dart)
- [apps/00-dart-fundamentals/example/02_future_chaining_errors.dart](../apps/00-dart-fundamentals/example/02_future_chaining_errors.dart)
- [apps/00-dart-fundamentals/test/dartkit_test.dart](../apps/00-dart-fundamentals/test/dartkit_test.dart)

## How To Run
```bash
cd apps/00-dart-fundamentals
dart pub get
dart run example/01_future_basics.dart
dart run example/02_future_chaining_errors.dart
dart test
```

## Key Concepts Learned
- A `Future<T>` represents a value (or error) that will be available asynchronously in the Dart event loop.
- Synchronous code in `main()` runs to completion before microtasks/event-queue `Future.then` callbacks execute.
- `.then()` transforms the resolved value into a new `Future`, enabling pipeline chaining.
- `.catchError()` handles asynchronous errors thrown anywhere upstream in the chain.
- `.whenComplete()` acts like `finally` for cleanup regardless of success or failure.

## Common Mistakes
- Expecting a `Future.delayed` callback to run synchronously before the next line in `main()`.
- Attaching `.catchError()` without returning a compatible fallback type when chaining further `.then()` steps.
- Ignoring unawaited `Future` errors (always handle errors or `await` them).

## Exercise For The Reader
Modify `01_future_basics.dart` to chain two `.then()` calls that convert the greeting to uppercase and append its length.
