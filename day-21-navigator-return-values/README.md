# Day 21 — Returning Values via `Navigator`

## Goal
Pass user-entered or selected values back to the calling screen by awaiting `Navigator.of(context).push<T>(...)` and returning data via `Navigator.of(context).pop(result)`.

## Course Topics Covered
- Pass retrieved values using Navigator

## What I Built
`SelectionCallerScreen` (`lib/main.dart`) awaits a `String?` from `CityPickerScreen`. The picker lets the user either tap a preset city (`Dhaka`, `Chattogram`, `Sylhet`) or type a custom city in a `TextField` and return it via `Navigator.pop(trimmed)`.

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
- `Navigator.push<T>` returns a `Future<T?>` that completes when the pushed route is popped.
- `result` is `null` if the user backs out via the system or `AppBar` back button, so callers must handle `null` gracefully.
- Always check `if (!mounted)` after `await Navigator.push(...)` before calling `setState`.
- Typing `MaterialPageRoute<String>` and `push<String>` catches mismatched return types at compile time.
- Returning values via `Navigator` keeps child picker screens reusable and decoupled from parent state.

## Common Mistakes
- Calling `setState` unconditionally with `result!` when the user pressed the back button (`result == null`).
- Forgetting `async`/`await` on the caller side and assigning `Future<String?>` instead of the resolved string.
- Not disposing the `TextEditingController` on the pushed picker screen.

## Exercise For The Reader
Return a custom `CitySelection(name, note)` class instead of a raw `String` by changing the generic route type to `MaterialPageRoute<CitySelection>`.
