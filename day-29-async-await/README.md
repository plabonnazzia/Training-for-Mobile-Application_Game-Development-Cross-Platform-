# Day 29 — `async` and `await` in Practice

## Goal
Apply `async`/`await` cleanly across CLI services, parallel waits (`Future.wait`), and async unit tests.

## Course Topics Covered
- 'async' and 'await' (assumed split: 4h of 6h)

> **Boundary note:** Days 27–29 overlap in the public outline (`"Day 27-28 The 'Future' function (6hr)"` and `"Day 28-29 'async' and 'await' (6hr)"`). Day 29 covers the final 4h of `async`/`await`.

## What I Built
Runnable code and tests live in **C0 (`apps/00-dart-fundamentals`)**:
- [apps/00-dart-fundamentals/example/03_async_await.dart](../apps/00-dart-fundamentals/example/03_async_await.dart)
- [apps/00-dart-fundamentals/lib/src/commands/dartkit_runner.dart](../apps/00-dart-fundamentals/lib/src/commands/dartkit_runner.dart)
- [apps/00-dart-fundamentals/bin/dartkit.dart](../apps/00-dart-fundamentals/bin/dartkit.dart)
- [apps/00-dart-fundamentals/test/dartkit_test.dart](../apps/00-dart-fundamentals/test/dartkit_test.dart)

## How To Run
```bash
cd apps/00-dart-fundamentals
dart run bin/dartkit.dart todo add "Practice async/await"
dart run bin/dartkit.dart todo list
dart test
```

## Key Concepts Learned
- Always `await` async operations inside `try` blocks—returning an unawaited `Future` from inside `try` skips the `catch` block if it fails later.
- Use `try { ... } finally { service.close(); }` in CLI entrypoints so HTTP clients always close cleanly.
- Dart `test()` callbacks can be `async` and await `expectLater(..., throwsA(...))` cleanly.
- Returning `Future<int>` exit codes from `DartKitRunner.run` makes CLI commands testable without calling `exit()`.
- `Stream` / `Future` composition underpins both CLI file storage and Flutter network screens.

## Common Mistakes
- Returning `return someAsyncCall();` inside `try { ... } catch (e)` instead of `return await someAsyncCall();` (exceptions bypass `catch`).
- Calling `exit(1)` deep inside library code, making unit tests terminate the test runner.
- Leaving `http.Client` open after CLI execution.

## Exercise For The Reader
Add a `todo clear-done` subcommand to `DartKitRunner` using `async`/`await` and write a unit test for it.
