import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dokan_shop_app/main.dart';
import 'package:dokan_shop_app/models/http_exception.dart';
import 'package:dokan_shop_app/models/order.dart';
import 'package:dokan_shop_app/models/product.dart';
import 'package:dokan_shop_app/providers/auth_provider.dart';
import 'package:dokan_shop_app/providers/cart_provider.dart';
import 'package:dokan_shop_app/providers/orders_provider.dart';
import 'package:dokan_shop_app/providers/products_provider.dart';
import 'package:dokan_shop_app/repositories/auth_repository.dart';
import 'package:dokan_shop_app/repositories/order_repository.dart';
import 'package:dokan_shop_app/repositories/product_repository.dart';
import 'package:dokan_shop_app/utils/currency_formatter.dart';

class _FailingDeleteRepo extends MockProductRepository {
  @override
  Future<void> deleteProduct(String id, {String? authToken}) async {
    throw const AppHttpException('Delete rejected by server', statusCode: 500);
  }

  @override
  Future<void> toggleFavorite(
    String id,
    bool isFavorite, {
    String? authToken,
  }) async {
    throw const AppHttpException('Favorite update rejected', statusCode: 500);
  }
}

class _FailingOrderRepo extends MockOrderRepository {
  @override
  Future<List<OrderItem>> fetchOrders({String? authToken}) async {
    throw const AppHttpException('Orders unavailable', statusCode: 503);
  }
}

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

    test('OrdersProvider records non-empty cart orders newest-first',
        () async {
      final orders = OrdersProvider();
      final cart = CartProvider()
        ..addItem(productId: 'p1', title: 'Tote Bag', price: 1000);

      await orders.addOrder(cart.items.values.toList(), cart.totalAmount);
      expect(orders.orders.length, 1);
      expect(orders.orders.first.amount, 1000);

      await orders.fetchAndSetOrders();
      expect(orders.orders.length, 1);
    });

    test('ProductsProvider rolls back favorite toggle when HTTP fails',
        () async {
      final provider = ProductsProvider(
        repository: _FailingDeleteRepo(),
        initialItems: [
          Product(
            id: 'p1',
            title: 'Jamdani Tote Bag',
            description: 'Handwoven cotton tote.',
            price: 1250,
            imageUrl: 'https://picsum.photos/seed/dokan1/400/300',
          ),
        ],
      );

      await expectLater(
        () => provider.toggleFavoriteStatus('p1'),
        throwsA(isA<AppHttpException>()),
      );
      expect(provider.findById('p1').isFavorite, isFalse);
    });

    test('ProductsProvider updates product and rolls back failed delete',
        () async {
      final provider = ProductsProvider(
        repository: _FailingDeleteRepo(),
        initialItems: [
          Product(
            id: 'p1',
            title: 'Jamdani Tote Bag',
            description: 'Handwoven cotton tote.',
            price: 1250,
            imageUrl: 'https://picsum.photos/seed/dokan1/400/300',
          ),
        ],
      );

      await provider.updateProduct(
        'p1',
        Product(
          id: 'p1',
          title: 'Jamdani Tote Bag v2',
          description: 'Updated cotton tote.',
          price: 1350,
          imageUrl: 'https://picsum.photos/seed/dokan1/400/300',
        ),
      );
      expect(provider.findById('p1').title, 'Jamdani Tote Bag v2');
      expect(provider.findById('p1').price, 1350);

      await expectLater(
        () => provider.deleteProduct('p1'),
        throwsA(isA<AppHttpException>()),
      );
      expect(provider.items.length, 1);
      expect(provider.findById('p1').title, 'Jamdani Tote Bag v2');
    });

    test('AuthProvider persists session for tryAutoLogin and clears on logout',
        () async {
      SharedPreferences.setMockInitialValues({});
      final auth = AuthProvider();
      await auth.loginDemo();
      expect(auth.isAuth, isTrue);
      expect(auth.token, 'demo-token-dokan');

      final restored = AuthProvider();
      final ok = await restored.tryAutoLogin();
      expect(ok, isTrue);
      expect(restored.userId, 'demo-user');

      await restored.logout();
      expect(restored.isAuth, isFalse);
      expect(restored.token, isNull);
    });
  });

  group('Shop UI widget tests', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({});
    });

    testWidgets('AuthScreen validates, logs in, and handles auth errors',
        (tester) async {
      await tester.pumpWidget(const DokanApp());
      await tester.pumpAndSettle();

      expect(find.text('Login'), findsOneWidget);

      await tester.tap(find.text('Create a new account'));
      await tester.pumpAndSettle();
      expect(find.text('Confirm Password'), findsOneWidget);

      await tester.tap(find.text('Already have an account? Login'));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byType(TextFormField).at(0),
        'fail@test.com',
      );
      await tester.enterText(find.byType(TextFormField).at(1), 'secret123');
      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();

      expect(find.text('Authentication Failed'), findsOneWidget);
      await tester.tap(find.text('Okay'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Demo Login'));
      await tester.pumpAndSettle();

      expect(find.text('Jamdani Tote Bag'), findsOneWidget);
    });

    testWidgets('ProductsOverviewScreen displays grid and opens product detail',
        (tester) async {
      await tester.pumpWidget(DokanApp(initialSession: AuthSession.demo()));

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
      await tester.pumpWidget(DokanApp(initialSession: AuthSession.demo()));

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
      await tester.pumpWidget(DokanApp(initialSession: AuthSession.demo()));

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
      await tester.pumpWidget(DokanApp(initialSession: AuthSession.demo()));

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

    testWidgets('Pull-to-refresh and optimistic delete rollback UI',
        (tester) async {
      await tester.pumpWidget(
        DokanApp(
          initialSession: AuthSession.demo(),
          productRepository: _FailingDeleteRepo(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.fling(find.byType(GridView), const Offset(0, 300), 1000);
      await tester.pumpAndSettle();
      expect(find.text('Jamdani Tote Bag'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Manage Products'));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      expect(find.text('Deleting failed!'), findsOneWidget);
      expect(find.text('Jamdani Tote Bag'), findsOneWidget);
    });

    testWidgets('OrdersScreen FutureBuilder renders error state and Retry button',
        (tester) async {
      await tester.pumpWidget(
        DokanApp(
          initialSession: AuthSession.demo(),
          orderRepository: _FailingOrderRepo(),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Orders'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Could not load orders:'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('Drawer Logout returns user to AuthScreen', (tester) async {
      await tester.pumpWidget(DokanApp(initialSession: AuthSession.demo()));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();
      expect(find.text('demo@dokan.local'), findsOneWidget);

      await tester.tap(find.text('Logout'));
      await tester.pumpAndSettle();
      expect(find.text('Login'), findsOneWidget);
    });
  });
}
