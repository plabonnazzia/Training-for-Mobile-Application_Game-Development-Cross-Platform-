import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/cart_badge.dart';
import '../widgets/products_grid.dart';
import 'cart_screen.dart';

enum FilterOption { favorites, all }

class ProductsOverviewScreen extends StatefulWidget {
  const ProductsOverviewScreen({super.key});

  @override
  State<ProductsOverviewScreen> createState() => _ProductsOverviewScreenState();
}

class _ProductsOverviewScreenState extends State<ProductsOverviewScreen> {
  bool _showOnlyFavorites = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dokan'),
        actions: [
          Semantics(
            label: 'Filter products',
            button: true,
            child: PopupMenuButton<FilterOption>(
              tooltip: 'Filter products',
              icon: const Icon(Icons.more_vert),
              onSelected: (selected) {
                setState(() {
                  _showOnlyFavorites = selected == FilterOption.favorites;
                });
              },
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: FilterOption.favorites,
                  child: Text('Only Favorites'),
                ),
                PopupMenuItem(
                  value: FilterOption.all,
                  child: Text('Show All'),
                ),
              ],
            ),
          ),
          Consumer<CartProvider>(
            builder: (_, cart, ch) => CartBadge(
              value: cart.totalQuantity,
              child: ch!,
            ),
            child: Semantics(
              label: 'Open shopping cart',
              button: true,
              child: IconButton(
                constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                tooltip: 'Open cart',
                icon: const Icon(Icons.shopping_cart_outlined),
                onPressed: () {
                  Navigator.of(context).pushNamed(CartScreen.routeName);
                },
              ),
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: ProductsGrid(showFavoritesOnly: _showOnlyFavorites),
    );
  }
}
