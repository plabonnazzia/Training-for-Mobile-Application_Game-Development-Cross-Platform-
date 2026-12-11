# Day 19 — `TextField` & `InputDecoration`

## Goal
Build a clean static form layout with `TextField`, `InputDecoration`, keyboard types, and `obscureText` before wiring input listeners.

## Course Topics Covered
- Using TestField [sic]

## What I Built
A static `StatelessWidget` screen (`lib/main.dart`) showcasing three decorated `TextField`s: full name, email with `TextInputType.emailAddress` and helper text, and masked password input.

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
- `InputDecoration` styles labels, hints, helper text, prefix/suffix icons, and `OutlineInputBorder` consistently.
- `keyboardType` optimizes virtual keyboards on mobile (`emailAddress`, `number`, `phone`).
- `obscureText: true` masks sensitive inputs such as passwords.
- `labelText` floats above the field on focus, whereas `hintText` disappears once typing starts.
- Placing `TextField` inside a scrollable `ListView` prevents bottom overflow when the soft keyboard opens.

## Common Mistakes
- Using `Column` instead of `ListView`/`SingleChildScrollView` around inputs, causing keyboard overflow on small phones.
- Confusing `hintText` (placeholder) with `labelText` (floating field caption).
- Leaving password fields without `obscureText: true`.

## Exercise For The Reader
Add a multiline `TextField` (`maxLines: 3`) for a short bio using `InputDecoration(alignLabelWithHint: true)`.
