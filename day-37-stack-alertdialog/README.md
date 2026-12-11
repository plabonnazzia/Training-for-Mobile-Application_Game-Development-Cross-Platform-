# Day 37 — `Stack` & `AlertDialog`

## Goal
Layer badges and captions over a card using `Stack` and `Positioned`, and prompt users with a two-button `AlertDialog`.

## Course Topics Covered
- Stack
- 'AlertDialoug' [sic] with buttons

## What I Built
`StackOverlayScreen` (`lib/main.dart`) featuring a gradient card wrapped in `Stack` with a top-right `Positioned` status `Chip` and bottom-left caption, plus a two-button `AlertDialog` (`Cancel` / `Confirm`) that toggles the card's archived state.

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
- `Stack` paints children in list order; later children appear on top of earlier ones.
- `Positioned` anchors a child relative to the `Stack` edges (`top`, `right`, `bottom`, `left`).
- Give `Stack` at least one non-positioned child or wrap it in a sized parent (`SizedBox`) so its dimensions are bounded.
- `showDialog<bool>` awaits the value passed to `Navigator.of(dialogContext).pop(true|false)`.
- Always check `mounted` after awaiting `showDialog` before updating `State`.

## Common Mistakes
- Putting only `Positioned` children inside `Stack` without bounded parent dimensions (causes layout sizing failure).
- Using `AlertDialog` without popping `dialogContext` cleanly on Cancel/Confirm.
- Misspelling `AlertDialog` (noted as `'AlertDialoug' [sic]` in the outline).

## Exercise For The Reader
Add a `Positioned.fill` semi-transparent dark scrim behind the bottom caption text so white text stays high-contrast over bright backgrounds.
