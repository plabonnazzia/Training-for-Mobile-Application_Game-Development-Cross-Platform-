import 'package:material_ui/material_ui.dart';

import '../widgets/products_grid.dart';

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
        ],
      ),
      body: ProductsGrid(showFavoritesOnly: _showOnlyFavorites),
    );
  }
}
