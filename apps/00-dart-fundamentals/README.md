# C0 — DartKit (`apps/00-dart-fundamentals`)

A pure Dart command-line capstone and runnable teaching suite covering asynchronous Dart, `package:http`, and JSON model serialization.

## Origin
**My own capstone built from outline days 27–31 topics** (not assigned as a standalone project in the public course outline).

## Purpose
Consolidate Dart fundamentals (`Future`, `async`/`await`, collections, `extends` vs `with` mixins, `http`, and typed `fromJson`/`toJson` models) in a testable pure Dart CLI before applying those patterns inside Flutter apps.

## Features
- `todo add|list|done|remove`: JSON-file-backed task manager (`TodoStore`).
- `fetch-news`: Fetches headlines via `package:http` when `NEWS_API_KEY` is provided, and falls back to bundled sample JSON offline / without keys.
- `parse <file.json>`: Inspects and pretty-prints `Article`, `Product`, `Todo`, or generic JSON payloads.
- `help`: Prints command usage.
- 7 standalone teaching examples under `example/`.

## Course Days Used
- Day 27: `Future`
- Day 28: `Future` + `async`/`await`
- Day 29: `async`/`await`
- Day 30: `http` package
- Day 31: Model Class and JSON parsing

## How To Run

Run CLI subcommands:
```bash
cd apps/00-dart-fundamentals
dart pub get
dart run bin/dartkit.dart help
dart run bin/dartkit.dart todo add "Review Future.wait"
dart run bin/dartkit.dart todo list
dart run bin/dartkit.dart fetch-news
dart run bin/dartkit.dart parse assets/sample_products.json
```

Run an example script:
```bash
dart run example/03_async_await.dart
dart run example/06_http_fetch.dart
```

Run analyzer and tests (zero network calls):
```bash
dart analyze --fatal-infos
dart test
```

## Architecture Note
- `lib/src/models/`: Immutable `Article`, `Product`, and `Todo` value classes with defensive `fromJson` / `toJson`.
- `lib/src/services/`: `TodoStore` (file persistence), `NewsService` (injected `http.Client` for `MockClient` testability + bundled fallback), and `JsonParserService`.
- `lib/src/commands/dartkit_runner.dart`: Pure command dispatcher accepting injected output sinks and services so CLI behavior can be unit-tested without spawning subprocesses.

## Known Limitations
- `TodoStore` reads and rewrites the whole JSON file on each mutation (fine for personal lists, not concurrent multi-process writes).
- Live `fetch-news` targets NewsAPI's `us` top-headlines endpoint only when `NEWS_API_KEY` is exported in the environment.

## Screenshot Placeholders
See [screenshots/README.md](../../screenshots/README.md) for terminal output captures to record manually later:
- `c0-help.png`
- `c0-todo.png`
- `c0-fetch-news.png`

---

## Case Study

- **Problem**: Outline Days 27–31 cover asynchronous programming, HTTP calls, and JSON models without a dedicated standalone Dart project to tie them together before starting Flutter UI apps.
- **Approach**: Built a modular pure Dart CLI (`DartKit`) alongside 7 focused `example/` scripts so every concept can be executed in a terminal in milliseconds.
- **Architecture Decisions**: Injected `http.Client`, `File`, and output callbacks into `DartKitRunner` and `NewsService` so `dart test` exercises CLI commands, file storage, and HTTP parsing with `MockClient` and temp directories rather than hitting real APIs.
- **Challenges**: Supporting both NewsAPI's nested `source.name` shape and flattened `sourceName` JSON during round-trip serialization without breaking type safety.
- **Lessons Learned**: Designing services around injectable clients and pure Dart models from day one makes the jump to Flutter `Repository` classes in C1 and C2 seamless.
