# Day 28 — `Future` Chaining & Transition to `async`/`await`

## Goal
Bridge callback-based `Future` chaining with readable `async`/`await` syntax and see why both compile to the same Dart `Future` machinery.

## Course Topics Covered
- The 'Future' function (2h) + 'async' and 'await' (2h) *(overlap split)*

> **Boundary note:** Days 27–29 overlap in the public outline (`"Day 27-28 The 'Future' function (6hr)"` and `"Day 28-29 'async' and 'await' (6hr)"`). Day 28 covers the remaining 2h of `Future` and the first 2h of `async`/`await`.

## What I Built
Runnable code and tests live in **C0 (`apps/00-dart-fundamentals`)**:
- [apps/00-dart-fundamentals/example/02_future_chaining_errors.dart](../apps/00-dart-fundamentals/example/02_future_chaining_errors.dart)
- [apps/00-dart-fundamentals/example/03_async_await.dart](../apps/00-dart-fundamentals/example/03_async_await.dart)
- [apps/00-dart-fundamentals/lib/src/services/todo_store.dart](../apps/00-dart-fundamentals/lib/src/services/todo_store.dart)

## How To Run
```bash
cd apps/00-dart-fundamentals
dart run example/02_future_chaining_errors.dart
dart run example/03_async_await.dart
dart test
```

## Key Concepts Learned
- Marking a function `async` automatically wraps its return value inside a `Future<T>`.
- `await` pauses only the current `async` function until the awaited `Future` completes—it never blocks the UI thread or isolate.
- Nested `.then()` pyramids become linear, readable statements with `async`/`await`.
- `try` / `catch` / `finally` works natively around `await` expressions just like synchronous code.
- `Future.wait` runs independent `Future`s concurrently instead of awaiting them one after another.

## Common Mistakes
- Writing `await` inside a function without adding `async` to its signature.
- Awaiting independent API calls sequentially when `Future.wait` could run them in parallel.
- Forgetting `Future<void>` return type on `async` functions (defaulting to `dynamic`).

## Exercise For The Reader
Rewrite `02_future_chaining_errors.dart` using `async`/`await` and `try/catch/finally` instead of `.then`/`.catchError`/`.whenComplete`.
