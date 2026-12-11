# Day 41 — Snackbars, AlertDialogs, Manage Products & Form Focus

## Goal
Add undo `SnackBar` support for cart additions, confirmation `AlertDialog`s on destructive actions, a "Manage Products" screen, and an `EditProductScreen` `Form` with `FocusNode` traversal.

## Course Topics Covered
- Introduction
- Snackbars & Undoing "Add to Cart" Actions
- Showing Alert Dialogs
- Adding a "Manage Products" Page
- "Edit Product" Screen & A Problem
- Using Forms & Working with Form Inputs
- ListView or Column
- Managing Form Input Focus

## What I Built
- Updated `ProductItem` to show an `UNDO` `SnackBar` calling `CartProvider.removeSingleItem`.
- Added `confirmDismiss` `AlertDialog` to `CartItemTile`.
- Added `UserProductsScreen`, `UserProductItem` (with delete confirmation dialog), and `EditProductScreen` using `Form`, `TextFormField`, and chained `FocusNode`s.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- Calling `hideCurrentSnackBar()` before `showSnackBar()` prevents stale toast queues when tapping rapidly.
- `Dismissible.confirmDismiss` expects a `Future<bool?>` (from `showDialog<bool>`) so canceling leaves the row intact.
- Use `ListView` (not `Column`) inside `Form` for short-to-medium forms so long fields stay scrollable above soft keyboards—remembering that `ListView` lazily disposes offscreen children if forms grow very long (`SingleChildScrollView + Column` avoids losing offscreen field state).
- Every `FocusNode` and `TextEditingController` allocated in `State` must be disposed in `dispose()`.
- Chaining `textInputAction: TextInputAction.next` with `FocusScope.of(context).requestFocus(...)` gives smooth keyboard traversal.

## Common Mistakes
- Forgetting `hideCurrentSnackBar()` when chaining undo actions across multiple grid items.
- Allocating `FocusNode`s inside `build()` instead of `State`, losing focus on rebuilds.
- Putting `EditProductScreen` inputs in a non-scrollable `Column`, causing keyboard overflow.

## Exercise For The Reader
Tap **Add to Cart** on a product, tap **UNDO** in the `SnackBar`, and verify the cart badge returns to `0`.
