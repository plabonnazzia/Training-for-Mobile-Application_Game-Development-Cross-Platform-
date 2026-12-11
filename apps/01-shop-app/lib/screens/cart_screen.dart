import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../l10n/generated/app_localizations.dart';
import '../providers/cart_provider.dart';
import '../providers/orders_provider.dart';
import '../utils/currency_formatter.dart';
import '../widgets/cart_item_tile.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const String routeName = '/cart';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cart = context.watch<CartProvider>();
    final items = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(title: Text(l10n.yourCart)),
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
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const Spacer(),
                      Chip(
                        label: Text(
                          CurrencyFormatter.formatBdt(cart.totalAmount),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _OrderNowButton(cart: cart),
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

class _OrderNowButton extends StatefulWidget {
  const _OrderNowButton({required this.cart});

  final CartProvider cart;

  @override
  State<_OrderNowButton> createState() => _OrderNowButtonState();
}

class _OrderNowButtonState extends State<_OrderNowButton> {
  bool _isPlacing = false;

  Future<void> _placeOrder() async {
    setState(() => _isPlacing = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await context.read<OrdersProvider>().addOrder(
            widget.cart.items.values.toList(),
            widget.cart.totalAmount,
          );
      widget.cart.clear();
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(content: Text('Order placed!')));
    } catch (error) {
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('Order failed: $error')),
        );
    } finally {
      if (mounted) {
        setState(() => _isPlacing = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final disabled = widget.cart.items.isEmpty || _isPlacing;
    return FilledButton(
      onPressed: disabled ? null : _placeOrder,
      child: _isPlacing
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(l10n.orderNow),
    );
  }
}
