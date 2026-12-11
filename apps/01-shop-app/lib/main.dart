import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'config/app_config.dart';
import 'providers/cart_provider.dart';
import 'providers/orders_provider.dart';
import 'providers/products_provider.dart';
import 'repositories/order_repository.dart';
import 'repositories/product_repository.dart';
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
    this.productRepository,
    this.orderRepository,
  });

  final ProductRepository? productRepository;
  final OrderRepository? orderRepository;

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
    final resolvedProductRepo = _resolveProductRepository();
    final resolvedOrderRepo = _resolveOrderRepository();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<ProductsProvider>(
          create: (_) => ProductsProvider(repository: resolvedProductRepo),
        ),
        ChangeNotifierProvider<CartProvider>(
          create: (_) => CartProvider(),
        ),
        ChangeNotifierProvider<OrdersProvider>(
          create: (_) => OrdersProvider(repository: resolvedOrderRepo),
        ),
      ],
      child: MaterialApp(
        title: 'Dokan — Shop App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF006A4E)),
        ),
        home: const ProductsOverviewScreen(),
        routes: {
          ProductDetailScreen.routeName: (_) => const ProductDetailScreen(),
          CartScreen.routeName: (_) => const CartScreen(),
          OrdersScreen.routeName: (_) => const OrdersScreen(),
          UserProductsScreen.routeName: (_) => const UserProductsScreen(),
          EditProductScreen.routeName: (_) => const EditProductScreen(),
        },
      ),
    );
  }
}
