import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/order.dart';

class OrdersProvider extends ChangeNotifier {
  final List<OrderItem> _orders = <OrderItem>[];

  List<OrderItem> get orders => List.unmodifiable(_orders);

  void addOrder(List<CartItem> cartProducts, double total) {
    if (cartProducts.isEmpty) return;
    _orders.insert(
      0,
      OrderItem(
        id: 'ord-${DateTime.now().microsecondsSinceEpoch}',
        amount: total,
        products: List<CartItem>.from(cartProducts),
        dateTime: DateTime.now().toUtc(),
      ),
    );
    notifyListeners();
  }
}
