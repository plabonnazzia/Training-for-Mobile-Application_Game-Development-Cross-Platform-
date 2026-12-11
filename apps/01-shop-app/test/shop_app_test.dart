import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:dokan_shop_app/main.dart';
import 'package:dokan_shop_app/models/cart_item.dart';
import 'package:dokan_shop_app/models/http_exception.dart';
import 'package:dokan_shop_app/models/order.dart';
import 'package:dokan_shop_app/models/product.dart';
import 'package:dokan_shop_app/providers/auth_provider.dart';
import 'package:dokan_shop_app/providers/cart_provider.dart';
import 'package:dokan_shop_app/providers/orders_provider.dart';
import 'package:dokan_shop_app/providers/products_provider.dart';
import 'package:dokan_shop_app/providers/settings_provider.dart';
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

    test('Product and OrderItem JSON roundtrip serialization', () {
      final product = Product(
        id: 'p9',
        title: 'Muslin Scarf',
        description: 'Fine woven scarf.',
        price: 950,
        imageUrl: 'https://picsum.photos/seed/muslin/400/300',
        isFavorite: true,
        ownerId: 'u1',
      );
      final parsedProduct = Product.fromJson(product.toJson());
      expect(parsedProduct.id, 'p9');
      expect(parsedProduct.title, 'Muslin Scarf');
      expect(parsedProduct.isFavorite, isTrue);

      final order = OrderItem(
        id: 'o1',
        amount: 950,
        products: const [
          CartItem(
            id: 'c1',
            productId: 'p9',
            title: 'Muslin Scarf',
            quantity: 1,
            price: 950,
          ),
        ],
        dateTime: DateTime.utc(2026, 12, 11),
        userId: 'u1',
      );
      final parsedOrder = OrderItem.fromJson(order.toJson());
      expect(parsedOrder.id, 'o1');
      expect(parsedOrder.products.single.title, 'Muslin Scarf');
    });

    test('SettingsProvider persists dark mode and Bangla locale', () async {
      SharedPreferences.setMockInitialValues({});
      final settings = SettingsProvider();
      await settings.toggleDarkMode(true);
      await settings.toggleLocale();

      expect(settings.isDarkMode, isTrue);
      expect(settings.isBangla, isTrue);

      final restored = SettingsProvider();
      await restored.loadPreferences();
      expect(restored.themeMode, ThemeMode.dark);
      expect(restored.locale, const Locale('bn'));
    });

    test('HttpProductRepository fetches and creates via MockClient', () async {
      final client = MockClient((request) async {
        if (request.method == 'GET' && request.url.path == '/products') {
          return http.Response(
            jsonEncode([
              {
                'id': 'p10',
                'title': 'Clay Pot',
                'description': 'Handcrafted pot',
                'price': 320,
                'imageUrl': 'https://picsum.photos/seed/clay/400/300',
              },
            ]),
            200,
          );
        }
        if (request.method == 'POST' && request.url.path == '/products') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({...body, 'id': 'p11'}),
            201,
          );
        }
        return http.Response('Not found', 404);
      });

      final repo = HttpProductRepository(
        baseUrl: 'http://localhost:3000',
        client: client,
      );
      final fetched = await repo.fetchProducts(authToken: 'tok');
      expect(fetched.single.title, 'Clay Pot');

      final created = await repo.createProduct(
        Product(
          id: '',
          title: 'Brass Lamp',
          description: 'Traditional lamp',
          price: 1500,
          imageUrl: 'https://picsum.photos/seed/lamp/400/300',
        ),
        authToken: 'tok',
      );
      expect(created.id, 'p11');
      expect(created.title, 'Brass Lamp');
    });

    test('HttpOrderRepository fetches and creates via MockClient', () async {
      final client = MockClient((request) async {
        if (request.method == 'GET' && request.url.path == '/orders') {
          return http.Response(
            jsonEncode([
              {
                'id': 'o99',
                'amount': 500,
                'dateTime': DateTime.utc(2026, 12, 11).toIso8601String(),
                'products': [
                  {
                    'id': 'c1',
                    'productId': 'p1',
                    'title': 'Mug',
                    'quantity': 1,
                    'price': 500,
                  },
                ],
              },
            ]),
            200,
          );
        }
        if (request.method == 'POST' && request.url.path == '/orders') {
          final body = jsonDecode(request.body) as Map<String, dynamic>;
          return http.Response(
            jsonEncode({
              'id': 'o100',
              'amount': body['amount'],
              'dateTime': DateTime.utc(2026, 12, 11).toIso8601String(),
              'products': body['products'],
            }),
            201,
          );
        }
        return http.Response('Not found', 404);
      });

      final repo = HttpOrderRepository(
        baseUrl: 'http://localhost:3000',
        client: client,
      );
      final fetched = await repo.fetchOrders(authToken: 'tok');
      expect(fetched.single.id, 'o99');

      final created = await repo.createOrder(
        products: const [
          CartItem(
            id: 'c1',
            productId: 'p1',
            title: 'Mug',
            quantity: 1,
            price: 500,
          ),
        ],
        amount: 500,
        authToken: 'tok',
      );
      expect(created.id, 'o100');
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

    testWidgets('Drawer switches Dark Mode and Bangla (bn) localization live',
        (tester) async {
      await tester.pumpWidget(DokanApp(initialSession: AuthSession.demo()));
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Dark Mode'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Language: English'));
      await tester.pumpAndSettle();

      expect(find.text('অর্ডারসমূহ'), findsOneWidget);
      expect(find.text('ডার্ক মোড'), findsOneWidget);
    });

    testWidgets('ProductDetailScreen renders Hero and SliverAppBar',
        (tester) async {
      await tester.pumpWidget(DokanApp(initialSession: AuthSession.demo()));
      await tester.pumpAndSettle();

      expect(find.byType(Hero), findsNWidgets(4));

      await tester.tap(find.text('Jamdani Tote Bag'));
      await tester.pumpAndSettle();

      expect(find.byType(SliverAppBar), findsOneWidget);
      expect(find.byType(Hero), findsOneWidget);
    });
  });
}
