import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../screens/product_detail_screen.dart';
import '../utils/currency_formatter.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.product,
  });

  final Product product;

  @override
  Widget build(BuildContext context) {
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
              title: Text(product.title),
              subtitle: Text(CurrencyFormatter.formatBdt(product.price)),
            ),
            child: Image.network(
              product.imageUrl,
              fit: BoxFit.cover,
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
    );
  }
}
