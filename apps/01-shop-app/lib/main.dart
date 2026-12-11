import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'config/app_config.dart';
import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/orders_provider.dart';
import 'providers/products_provider.dart';
import 'repositories/auth_repository.dart';
import 'repositories/order_repository.dart';
import 'repositories/product_repository.dart';
import 'screens/auth_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/edit_product_screen.dart';
import 'screens/orders_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/products_overview_screen.dart';
import 'screens/user_products_screen.dart';

void main() {
  runApp(const DokanApp());
}

class DokanApp extends StatelessWidget {
  const DokanApp({
    super.key,
    this.authRepository,
    this.productRepository,
    this.orderRepository,
    this.initialSession,
  });

  final AuthRepository? authRepository;
  final ProductRepository? productRepository;
  final OrderRepository? orderRepository;
  final AuthSession? initialSession;

  AuthRepository _resolveAuthRepository() {
    if (authRepository != null) return authRepository!;
    if (AppConfig.useMock) return MockAuthRepository();
    return HttpAuthRepository(baseUrl: AppConfig.apiBaseUrl);
  }

  ProductRepository _resolveProductRepository() {
    if (productRepository != null) return productRepository!;
    if (AppConfig.useMock) return MockProductRepository();
    return HttpProductRepository(baseUrl: AppConfig.apiBaseUrl);
  }

  OrderRepository _resolveOrderRepository() {
    if (orderRepository != null) return orderRepository!;
    if (AppConfig.useMock) return MockOrderRepository();
    return HttpOrderRepository(baseUrl: AppConfig.apiBaseUrl);
  }

  @override
  Widget build(BuildContext context) {
    final resolvedAuthRepo = _resolveAuthRepository();
    final resolvedProductRepo = _resolveProductRepository();
    final resolvedOrderRepo = _resolveOrderRepository();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(
            repository: resolvedAuthRepo,
            initialSession: initialSession,
          ),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ProductsProvider>(
          create: (_) => ProductsProvider(
            repository: resolvedProductRepo,
            authToken: initialSession?.token,
            userId: initialSession?.userId,
          ),
          update: (_, auth, previous) {
            final provider = previous ??
                ProductsProvider(repository: resolvedProductRepo);
            provider.updateAuth(authToken: auth.token, userId: auth.userId);
            return provider;
          },
        ),
        ChangeNotifierProvider<CartProvider>(
          create: (_) => CartProvider(),
        ),
        ChangeNotifierProxyProvider<AuthProvider, OrdersProvider>(
          create: (_) => OrdersProvider(
            repository: resolvedOrderRepo,
            authToken: initialSession?.token,
          ),
          update: (_, auth, previous) {
            final provider =
                previous ?? OrdersProvider(repository: resolvedOrderRepo);
            provider.updateAuth(authToken: auth.token);
            return provider;
          },
        ),
      ],
      child: Consumer<AuthProvider>(
        builder: (_, auth, _) => MaterialApp(
          title: 'Dokan — Shop App',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF006A4E),
            ),
          ),
          home: auth.isAuth
              ? const ProductsOverviewScreen()
              : _AutoLoginGate(auth: auth),
          routes: {
            AuthScreen.routeName: (_) => const AuthScreen(),
            ProductDetailScreen.routeName: (_) => const ProductDetailScreen(),
            CartScreen.routeName: (_) => const CartScreen(),
            OrdersScreen.routeName: (_) => const OrdersScreen(),
            UserProductsScreen.routeName: (_) => const UserProductsScreen(),
            EditProductScreen.routeName: (_) => const EditProductScreen(),
          },
        ),
      ),
    );
  }
}

class _AutoLoginGate extends StatefulWidget {
  const _AutoLoginGate({required this.auth});

  final AuthProvider auth;

  @override
  State<_AutoLoginGate> createState() => _AutoLoginGateState();
}

class _AutoLoginGateState extends State<_AutoLoginGate> {
  late final Future<bool> _autoLoginFuture = widget.auth.tryAutoLogin();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _autoLoginFuture,
      builder: (_, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return const AuthScreen();
      },
    );
  }
}
