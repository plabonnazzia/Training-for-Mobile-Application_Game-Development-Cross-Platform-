import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/products_provider.dart';
import '../widgets/app_drawer.dart';
import '../widgets/user_product_item.dart';
import 'edit_product_screen.dart';

class UserProductsScreen extends StatelessWidget {
  const UserProductsScreen({super.key});

  static const String routeName = '/user-products';

  @override
  Widget build(BuildContext context) {
    final productsData = context.watch<ProductsProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Products'),
        actions: [
          Semantics(
            label: 'Add new product',
            button: true,
            child: IconButton(
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
              tooltip: 'Add product',
              icon: const Icon(Icons.add),
              onPressed: () {
                Navigator.of(context).pushNamed(EditProductScreen.routeName);
              },
            ),
          ),
        ],
      ),
      drawer: const AppDrawer(),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: productsData.items.isEmpty
              ? const Center(child: Text('No products created yet.'))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: productsData.items.length,
                  itemBuilder: (_, index) {
                    final product = productsData.items[index];
                    return UserProductItem(
                      product: product,
                      onDelete: (item) async {
                        productsData.deleteProductLocal(item.id);
                      },
                    );
                  },
                ),
        ),
      ),
    );
  }
}
