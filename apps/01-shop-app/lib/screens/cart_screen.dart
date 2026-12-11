import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../providers/orders_provider.dart';
import '../utils/currency_formatter.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const String routeName = '/cart';

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final items = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Your Cart')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Column(
            children: [
              Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Text(
                        'Total',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                      ),
                      const Spacer(),
                      Chip(
                        label: Text(CurrencyFormatter.formatBdt(cart.totalAmount)),
                      ),
                      const SizedBox(width: 8),
                      FilledButton(
                        onPressed: items.isEmpty
                            ? null
                            : () {
                                context.read<OrdersProvider>().addOrder(
                                      items,
                                      cart.totalAmount,
                                    );
                                cart.clear();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Order placed!'),
                                  ),
                                );
                              },
                        child: const Text('Order Now'),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: items.isEmpty
                    ? const Center(
                        child: Text('Your cart is empty. Add items from Shop.'),
                      )
                    : ListView.builder(
                        itemCount: items.length,
                        itemBuilder: (_, index) =>
                            CartItemTile(item: items[index]),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
