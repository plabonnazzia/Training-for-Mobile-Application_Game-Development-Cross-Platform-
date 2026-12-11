# Day 30 — The `http` Package

## Goal
Make HTTP GET requests with `package:http`, check status codes safely, inject `http.Client` for offline `MockClient` testing, and provide sample fallback data when no API key is set.

## Course Topics Covered
- The 'http' packages

## What I Built
Runnable code and tests live in **C0 (`apps/00-dart-fundamentals`)**:
- [apps/00-dart-fundamentals/lib/src/services/news_service.dart](../apps/00-dart-fundamentals/lib/src/services/news_service.dart)
- [apps/00-dart-fundamentals/example/06_http_fetch.dart](../apps/00-dart-fundamentals/example/06_http_fetch.dart)
- [apps/00-dart-fundamentals/bin/dartkit.dart](../apps/00-dart-fundamentals/bin/dartkit.dart) (`fetch-news` command)
- [apps/00-dart-fundamentals/test/dartkit_test.dart](../apps/00-dart-fundamentals/test/dartkit_test.dart) (`MockClient` tests)

## How To Run
```bash
cd apps/00-dart-fundamentals
dart run example/06_http_fetch.dart
dart run bin/dartkit.dart fetch-news
dart test
```

## Key Concepts Learned
- `Uri.https(authority, path, queryParameters)` builds properly escaped URLs without string-concatenation bugs.
- `http.get` returns a `http.Response` without throwing on 4xx/5xx status codes—always check `response.statusCode`.
- Injecting `http.Client` through constructor dependency injection lets tests swap in `MockClient` from `package:http/testing.dart`.
- Providing a bundled sample-JSON fallback lets CLI tools and apps run offline with zero API keys.
- Reusing a single `http.Client` across requests avoids opening extra TCP sockets per call.

## Common Mistakes
- Assuming `http.get()` throws on HTTP 401/404/500 responses.
- Interpolating API keys into raw URL strings instead of `Uri.https` query parameters (and never committing keys to source).
- Calling live network endpoints inside `dart test`.

## Exercise For The Reader
Add a `timeout(const Duration(seconds: 5))` onto `_client.get(uri)` in `NewsService` and test timeout handling with a delayed `MockClient`.
