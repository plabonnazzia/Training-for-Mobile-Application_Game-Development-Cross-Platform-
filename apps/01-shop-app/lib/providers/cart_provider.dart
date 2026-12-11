import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = <String, CartItem>{};

  Map<String, CartItem> get items => Map.unmodifiable(_items);

  int get itemCount => _items.length;

  int get totalQuantity =>
      _items.values.fold<int>(0, (sum, item) => sum + item.quantity);

  double get totalAmount => _items.values.fold<double>(
        0.0,
        (sum, item) => sum + item.price * item.quantity,
      );

  void addItem({
    required String productId,
    required String title,
    required double price,
  }) {
    if (_items.containsKey(productId)) {
      final existing = _items[productId]!;
      _items[productId] = existing.copyWith(quantity: existing.quantity + 1);
    } else {
      _items[productId] = CartItem(
        id: 'c-$productId-${DateTime.now().microsecondsSinceEpoch}',
        productId: productId,
        title: title,
        quantity: 1,
        price: price,
      );
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void removeSingleItem(String productId) {
    if (!_items.containsKey(productId)) return;
    final current = _items[productId]!;
    if (current.quantity > 1) {
      _items[productId] = current.copyWith(quantity: current.quantity - 1);
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
