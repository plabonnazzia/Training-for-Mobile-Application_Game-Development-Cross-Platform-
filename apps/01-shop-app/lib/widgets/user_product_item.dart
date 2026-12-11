import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../screens/edit_product_screen.dart';
import '../utils/currency_formatter.dart';

class UserProductItem extends StatelessWidget {
  const UserProductItem({
    super.key,
    required this.product,
    required this.onDelete,
  });

  final Product product;
  final Future<void> Function(Product product) onDelete;

  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete product?'),
        content: Text('Delete "${product.title}" permanently?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      await onDelete(product);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            product.imageUrl,
            width: 48,
            height: 48,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(
              width: 48,
              height: 48,
              color: colorScheme.secondaryContainer,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        ),
        title: Text(product.title),
        subtitle: Text(CurrencyFormatter.formatBdt(product.price)),
        trailing: SizedBox(
          width: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Semantics(
                label: 'Edit ${product.title}',
                button: true,
                child: IconButton(
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  tooltip: 'Edit product',
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () {
                    Navigator.of(context).pushNamed(
                      EditProductScreen.routeName,
                      arguments: product.id,
                    );
                  },
                ),
              ),
              Semantics(
                label: 'Delete ${product.title}',
                button: true,
                child: IconButton(
                  constraints:
                      const BoxConstraints(minWidth: 48, minHeight: 48),
                  tooltip: 'Delete product',
                  icon: Icon(Icons.delete_outline, color: colorScheme.error),
                  onPressed: () => _confirmDelete(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
