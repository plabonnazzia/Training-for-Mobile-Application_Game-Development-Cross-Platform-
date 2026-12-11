import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/product.dart';
import '../providers/cart_provider.dart';
import '../providers/products_provider.dart';
import '../screens/product_detail_screen.dart';
import '../utils/currency_formatter.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key});

  @override
  Widget build(BuildContext context) {
    final product = Provider.of<Product>(context, listen: false);
    final productsProvider = context.read<ProductsProvider>();
    final cartProvider = context.read<CartProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Material(
        color: colorScheme.surfaceContainerHighest,
        child: InkWell(
          onTap: () {
            Navigator.of(context).pushNamed(
              ProductDetailScreen.routeName,
              arguments: product.id,
            );
          },
          child: GridTile(
            footer: GridTileBar(
              backgroundColor: Colors.black87,
              leading: Consumer<Product>(
                builder: (_, item, _) => Semantics(
                  label: item.isFavorite
                      ? 'Remove ${item.title} from favorites'
                      : 'Add ${item.title} to favorites',
                  button: true,
                  child: IconButton(
                    constraints:
                        const BoxConstraints(minWidth: 48, minHeight: 48),
                    tooltip: item.isFavorite
                        ? 'Remove favorite'
                        : 'Mark favorite',
                    icon: Icon(
                      item.isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: item.isFavorite ? Colors.redAccent : Colors.white,
                    ),
                    onPressed: () async {
                      final messenger = ScaffoldMessenger.of(context);
                      try {
                        await productsProvider.toggleFavoriteStatus(item.id);
                      } catch (_) {
                        messenger
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text('Could not update favorite.'),
                            ),
                          );
                      }
                    },
                  ),
                ),
              ),
              title: Text(product.title),
              subtitle: Text(CurrencyFormatter.formatBdt(product.price)),
              trailing: Semantics(
                label: 'Add ${product.title} to cart',
                button: true,
                child: IconButton(
                  constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
                  tooltip: 'Add to cart',
                  icon: const Icon(
                    Icons.add_shopping_cart,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    cartProvider.addItem(
                      productId: product.id,
                      title: product.title,
                      price: product.price,
                    );
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text('Added ${product.title} to cart'),
                          duration: const Duration(seconds: 2),
                          action: SnackBarAction(
                            label: 'UNDO',
                            onPressed: () {
                              cartProvider.removeSingleItem(product.id);
                            },
                          ),
                        ),
                      );
                  },
                ),
              ),
            ),
            child: Hero(
              tag: product.id,
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                frameBuilder: (_, child, frame, wasSynchronouslyLoaded) {
                  if (wasSynchronouslyLoaded) return child;
                  return AnimatedOpacity(
                    opacity: frame == null ? 0.3 : 1.0,
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOut,
                    child: child,
                  );
                },
                errorBuilder: (_, _, _) => Container(
                  color: colorScheme.secondaryContainer,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    size: 40,
                    color: colorScheme.onSecondaryContainer,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
