import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/order.dart';
import '../repositories/order_repository.dart';

class OrdersProvider extends ChangeNotifier {
  OrdersProvider({
    OrderRepository? repository,
    this.authToken,
    List<OrderItem>? initialOrders,
  })  : _repository = repository ?? MockOrderRepository(),
        _orders = initialOrders ?? <OrderItem>[];

  final OrderRepository _repository;
  String? authToken;
  List<OrderItem> _orders;

  void updateAuth({String? authToken}) {
    final changed = this.authToken != authToken;
    this.authToken = authToken;
    if (changed && authToken == null) {
      _orders = <OrderItem>[];
    }
  }

  List<OrderItem> get orders => List.unmodifiable(_orders);

  Future<void> fetchAndSetOrders() async {
    _orders = await _repository.fetchOrders(authToken: authToken);
    notifyListeners();
  }

  Future<void> addOrder(List<CartItem> cartProducts, double total) async {
    if (cartProducts.isEmpty) return;
    final created = await _repository.createOrder(
      products: cartProducts,
      amount: total,
      authToken: authToken,
    );
    _orders.insert(0, created);
    notifyListeners();
  }
}
