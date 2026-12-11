import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/products_provider.dart';
import 'product_item.dart';

class ProductsGrid extends StatelessWidget {
  const ProductsGrid({
    super.key,
    this.showFavoritesOnly = false,
  });

  final bool showFavoritesOnly;

  @override
  Widget build(BuildContext context) {
    final productsData = context.watch<ProductsProvider>();
    final products =
        showFavoritesOnly ? productsData.favoriteItems : productsData.items;

    if (products.isEmpty) {
      return Center(
        child: Text(
          showFavoritesOnly
              ? 'No favorite products yet.'
              : 'No products found.',
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 960
            ? 4
            : constraints.maxWidth >= 600
                ? 3
                : 2;
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            childAspectRatio: 3 / 2.4,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) => ChangeNotifierProvider<Product>.value(
            value: products[index],
            child: const ProductItem(),
          ),
        );
      },
    );
  }
}
