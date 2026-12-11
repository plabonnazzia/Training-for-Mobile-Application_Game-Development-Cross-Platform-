# Day 40 — Cart, Orders & Side Drawer

## Goal
Connect `MultiProvider` across `ProductsProvider`, `CartProvider`, and `OrdersProvider`, add a `CartScreen` with `Dismissible` items, build an expandable `OrdersScreen`, and wire an `AppDrawer`.

## Course Topics Covered
- Adding Shopping Cart Data
- Working with Multiple Providers
- Connecting the Cart Provider
- Working on the Shopping Cart & Displaying a Total
- Displaying a List of Cart Items
- Making Cart Items Dismissible
- Adding Product Detail Data
- Providing an Orders Object
- Adding Orders
- Adding an Orders Screen
- Using a Side Drawer
- Making Orders Expandable & Stateful Widgets vs Providers
- Wrap Up

## What I Built
- Added `CartItem`, `OrderItem`, `CartProvider`, and `OrdersProvider` wired via `MultiProvider` in `lib/main.dart`.
- Added `CartBadge`, `CartItemTile` (`Dismissible`), `OrderCard` (expandable `StatefulWidget`), `AppDrawer`, `CartScreen`, and `OrdersScreen`.
- Added cart quick-add on `ProductItem` and `"Add to Cart"` on `ProductDetailScreen`.

## How To Run
```bash
cd ../apps/01-shop-app
flutter analyze
flutter test
flutter run --dart-define=USE_MOCK=true
```

## Key Concepts Learned
- `MultiProvider` registers independent `ChangeNotifier` providers cleanly at the root without deep nesting.
- `Dismissible` requires a unique `Key` (`ValueKey(item.id)`) so Flutter never removes the wrong list row after dismissal.
- Keep `OrderCard`'s `_expanded` toggle as local `StatefulWidget` state—it is pure UI state that doesn't belong in `OrdersProvider`.
- Using `Navigator.pushReplacementNamed` inside `AppDrawer` prevents an infinitely growing back stack when switching top-level sections.
- Computing derived values (`totalAmount`, `totalQuantity`) via getters on `CartProvider` guarantees totals never drift out of sync.

## Common Mistakes
- Passing `List` index as `Dismissible.key` instead of a stable unique item ID.
- Using `Navigator.pushNamed` in `AppDrawer`, stacking Shop -> Orders -> Shop endlessly.
- Leaving `OrdersScreen` without an empty-state message when no orders exist yet.

## Exercise For The Reader
Swipe a `CartItemTile` left in `CartScreen` and verify the total card updates immediately.
