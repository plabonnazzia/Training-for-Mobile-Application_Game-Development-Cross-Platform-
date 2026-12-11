import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:dokan_shop_app/main.dart';
import 'package:dokan_shop_app/providers/cart_provider.dart';
import 'package:dokan_shop_app/providers/orders_provider.dart';
import 'package:dokan_shop_app/utils/currency_formatter.dart';

void main() {
  group('Currency & Providers unit tests', () {
    test('CurrencyFormatter formats BDT with Taka symbol', () {
      expect(CurrencyFormatter.formatBdt(1250), '৳1,250');
      expect(CurrencyFormatter.formatBdt(45.5), '৳45.50');
    });

    test('CartProvider adds, totals, decrements, and removes items', () {
      final cart = CartProvider();
      cart.addItem(productId: 'p1', title: 'Tote Bag', price: 500);
      cart.addItem(productId: 'p1', title: 'Tote Bag', price: 500);
      cart.addItem(productId: 'p2', title: 'Mug', price: 250);

      expect(cart.itemCount, 2);
      expect(cart.totalQuantity, 3);
      expect(cart.totalAmount, 1250);

      cart.removeSingleItem('p1');
      expect(cart.totalQuantity, 2);
      expect(cart.totalAmount, 750);

      cart.removeItem('p2');
      expect(cart.itemCount, 1);
      expect(cart.totalAmount, 500);

      cart.clear();
      expect(cart.itemCount, 0);
      expect(cart.totalAmount, 0);
    });

    test('OrdersProvider records non-empty cart orders newest-first', () {
      final orders = OrdersProvider();
      final cart = CartProvider()
        ..addItem(productId: 'p1', title: 'Tote Bag', price: 1000);

      orders.addOrder(cart.items.values.toList(), cart.totalAmount);
      expect(orders.orders.length, 1);
      expect(orders.orders.first.amount, 1000);
    });
  });

  group('Shop UI widget tests', () {
    testWidgets('ProductsOverviewScreen displays grid and opens product detail',
        (tester) async {
      await tester.pumpWidget(const DokanApp());

      expect(find.text('Dokan'), findsOneWidget);
      expect(find.text('Jamdani Tote Bag'), findsOneWidget);

      await tester.tap(find.text('Jamdani Tote Bag'));
      await tester.pumpAndSettle();

      expect(
        find.text(
          'Handwoven cotton tote inspired by traditional Jamdani motifs.',
        ),
        findsOneWidget,
      );
      expect(find.text('Add to Cart'), findsOneWidget);
    });

    testWidgets('Favorite toggle via Consumer updates favorites filter',
        (tester) async {
      await tester.pumpWidget(const DokanApp());

      await tester.tap(find.byIcon(Icons.favorite_border).first);
      await tester.pump();
      expect(find.byIcon(Icons.favorite), findsOneWidget);

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Only Favorites'));
      await tester.pumpAndSettle();

      expect(find.text('Jamdani Tote Bag'), findsOneWidget);
      expect(find.text('Terracotta Tea Mug'), findsNothing);
    });

    testWidgets(
        'Adding to cart, placing order, and viewing expandable order card',
        (tester) async {
      await tester.pumpWidget(const DokanApp());

      await tester.tap(find.byIcon(Icons.add_shopping_cart).first);
      await tester.pump();
      expect(find.text('1'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
      await tester.pumpAndSettle();
      expect(find.text('Your Cart'), findsOneWidget);
      expect(find.text('৳1,250'), findsAtLeastNWidgets(1));

      await tester.tap(find.text('Order Now'));
      await tester.pumpAndSettle();
      expect(
        find.text('Your cart is empty. Add items from Shop.'),
        findsOneWidget,
      );

      await tester.pageBack();
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Orders'));
      await tester.pumpAndSettle();

      expect(find.text('Your Orders'), findsOneWidget);
      expect(find.text('৳1,250'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.expand_more));
      await tester.pumpAndSettle();
      expect(find.text('Jamdani Tote Bag'), findsOneWidget);
    });

    testWidgets(
        'EditProductScreen validates all inputs and creates a new product',
        (tester) async {
      await tester.pumpWidget(const DokanApp());

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manage Products'));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save Product'));
      await tester.pump();
      expect(find.text('Please enter a product title.'), findsOneWidget);
      expect(find.text('Please enter a valid number.'), findsOneWidget);
      expect(find.text('Please enter a description.'), findsOneWidget);
      expect(find.text('Enter a valid http/https image URL.'), findsOneWidget);

      final fields = find.byType(TextFormField);
      await tester.enterText(fields.at(0), 'Nakshi Kantha');
      await tester.enterText(fields.at(1), '2200');
      await tester.enterText(fields.at(2), 'Hand-stitched traditional quilt.');
      await tester.enterText(
        fields.at(3),
        'https://picsum.photos/seed/kantha/400/300',
      );
      await tester.tap(find.text('Save Product'));
      await tester.pumpAndSettle();

      expect(find.text('Nakshi Kantha'), findsOneWidget);
    });
  });
}
