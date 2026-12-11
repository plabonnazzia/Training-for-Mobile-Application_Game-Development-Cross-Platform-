# Day 42 — Forms, Validation & Product CRUD

## Goal
Complete `EditProductScreen` with live image preview, input validators across all fields, multiline description handling, proper controller/focus cleanup, and full create/update/delete support.

## Course Topics Covered
- Multiline Inputs & Disposing Objects
- Image Input & Image Preview
- Submitting Forms
- Validating User Input
- Adding Validation to All Inputs
- Saving New Products
- Time to Update Products!
- Allowing Users to Delete Products
- Wrap Up

## What I Built
- Added live `Image.network` preview box (with `errorBuilder` fallback) beside the Image URL `TextFormField`.
- Added strict validators for title, numeric price (`> 0`), description (`>= 10` characters), and `http`/`https` image URL.
- Added widget tests verifying both invalid-form error messages and successful new product creation.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- `_formKey.currentState?.validate()` triggers every `TextFormField.validator` in one pass and surfaces inline error text.
- Using `TextEditingController` alongside `FocusNode` makes pre-populating an edit form (`didChangeDependencies`) and live image preview straightforward.
- Multiline `TextInputType.multiline` fields should omit `TextInputAction.next` so the Enter key inserts newlines naturally.
- Always pair `removeListener` with `dispose()` on focus nodes and controllers.
- Checking `Uri.tryParse` scheme + host prevents broken relative URLs from entering product records.

## Common Mistakes
- Using both `initialValue` and `controller` on the same `TextFormField` (Flutter throws an assertion).
- Forgetting to validate numeric conversion (`double.tryParse`) before calling `double.parse`.
- Leaving `Image.network` preview without an `errorBuilder` when typing partial URLs.

## Exercise For The Reader
Tap the edit icon on an existing item in **Manage Products**, change its price, save, and verify the updated price appears in the Shop grid.
