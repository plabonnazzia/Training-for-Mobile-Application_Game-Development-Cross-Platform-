# Day 10 — Row, Column, ListView & ListTile

## Goal
Arrange horizontal and vertical layouts with `Row` and `Column`, and display scrollable items cleanly using `ListView` and `ListTile`.

## Course Topics Covered
- Understanding Row and Column
- ListView and ListTile

## What I Built
A `ContactsScreen` (`lib/main.dart`) combining a header `Row` inside a `Column` with an `Expanded` `ListView` rendering `ListTile` entries for a small contact list.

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
- `Row` lays out children horizontally (`mainAxis` = horizontal, `crossAxis` = vertical); `Column` reverses those axes.
- Putting a `ListView` inside a `Column` requires wrapping the `ListView` in `Expanded` (or `Flexible`) so it receives a bounded height constraint.
- `ListTile` implements Material's standard leading-title-subtitle-trailing row anatomy out of the box.
- Plain `ListView(children: [...])` eagerly builds all children upfront, which works for short static lists.
- `Expanded` inside a `Row` prevents long titles from overflowing narrow screens.

## Common Mistakes
- Placing `ListView` directly inside `Column` without `Expanded`, causing `"Vertical viewport was given unbounded height"`.
- Forgetting `mainAxisSize: MainAxisSize.min` when placing a `Column` inside a `Dialog` or `Card` that shouldn't stretch vertically.
- Using `ListView(children: ...)` for hundreds of dynamic items instead of `ListView.builder`.

## Exercise For The Reader
Add a search `Text` summary or filter chip bar inside another `Row` above the `Divider` and show each contact's department icon on the `trailing` side.
