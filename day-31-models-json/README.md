# Day 31 — Model Classes & JSON Parsing

## Goal
Convert raw `jsonDecode` maps/lists into strongly typed Dart model classes (`fromJson` / `toJson`) with defensive null defaults.

## Course Topics Covered
- Model Class and JSON parsing

## What I Built
Runnable code and tests live in **C0 (`apps/00-dart-fundamentals`)**:
- [apps/00-dart-fundamentals/lib/src/models/article.dart](../apps/00-dart-fundamentals/lib/src/models/article.dart)
- [apps/00-dart-fundamentals/lib/src/models/product.dart](../apps/00-dart-fundamentals/lib/src/models/product.dart)
- [apps/00-dart-fundamentals/lib/src/models/todo.dart](../apps/00-dart-fundamentals/lib/src/models/todo.dart)
- [apps/00-dart-fundamentals/lib/src/services/json_parser_service.dart](../apps/00-dart-fundamentals/lib/src/services/json_parser_service.dart)
- [apps/00-dart-fundamentals/example/07_json_parsing.dart](../apps/00-dart-fundamentals/example/07_json_parsing.dart)

## How To Run
```bash
cd apps/00-dart-fundamentals
dart run example/07_json_parsing.dart
dart run bin/dartkit.dart parse assets/sample_products.json
dart run bin/dartkit.dart parse assets/sample_news.json
dart test
```

## Key Concepts Learned
- `dart:convert`'s `jsonDecode` returns `dynamic` (`Map<String, dynamic>` or `List<dynamic>`); model `factory fromJson` constructors restore compile-time type safety.
- Cast JSON numbers via `(json['price'] as num?)?.toDouble()` because JSON integers like `100` decode as `int`, not `double`.
- `DateTime.tryParse(...)` prevents crashes on missing or malformed timestamps.
- Implementing `toJson()` enables round-trip serialization tests and local JSON persistence (`TodoStore`).
- Isolating API shape quirks (such as nested `source['name']` vs `sourceName`) inside `fromJson` keeps UI and business logic clean.

## Common Mistakes
- Casting `(json['price'] as double)` directly when the API sends an integer like `50` (throws `type 'int' is not a subtype of type 'double'`).
- Accessing raw `Map['key']` strings across widgets instead of using typed model classes.
- Not testing `fromJson` -> `toJson` -> `fromJson` round-trips.

## Exercise For The Reader
Add a `Category` enum or `tags` `List<String>` field to `Product` in `lib/src/models/product.dart`, update `fromJson`/`toJson`, and add a round-trip unit test.
