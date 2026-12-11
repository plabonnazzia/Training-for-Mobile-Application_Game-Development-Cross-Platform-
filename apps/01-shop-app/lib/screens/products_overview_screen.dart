import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/generated/app_localizations.dart';
import '../providers/cart_provider.dart';
import '../providers/products_provider.dart';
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
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    Future.microtask(_refreshProducts);
  }

  Future<void> _refreshProducts() async {
    if (!mounted) return;
    final provider = context.read<ProductsProvider>();
    setState(() {
      _isLoading = provider.items.isEmpty;
      _errorMessage = null;
    });
    try {
      await provider.fetchAndSetProducts();
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = error.toString();
      });
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final productsCount = context.watch<ProductsProvider>().items.length;
    Widget body;
    if (_isLoading && productsCount == 0) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_errorMessage != null && productsCount == 0) {
      body = Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Could not load products: $_errorMessage'),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: _refreshProducts,
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    } else {
      body = RefreshIndicator(
        onRefresh: _refreshProducts,
        child: ProductsGrid(showFavoritesOnly: _showOnlyFavorites),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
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
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: FilterOption.favorites,
                  child: Text(l10n.onlyFavorites),
                ),
                PopupMenuItem(
                  value: FilterOption.all,
                  child: Text(l10n.showAll),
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
      body: body,
    );
  }
}
