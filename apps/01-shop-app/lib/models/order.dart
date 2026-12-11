import 'cart_item.dart';

class OrderItem {
  const OrderItem({
    required this.id,
    required this.amount,
    required this.products,
    required this.dateTime,
    this.userId = 'demo-user',
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    final rawProducts = json['products'] as List<dynamic>? ?? const [];
    return OrderItem(
      id: json['id'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      products: rawProducts
          .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
          .toList(),
      dateTime: DateTime.tryParse(json['dateTime'] as String? ?? '') ??
          DateTime.now().toUtc(),
      userId: json['userId'] as String? ?? 'demo-user',
    );
  }

  final String id;
  final double amount;
  final List<CartItem> products;
  final DateTime dateTime;
  final String userId;

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'products': products.map((p) => p.toJson()).toList(),
      'dateTime': dateTime.toUtc().toIso8601String(),
      'userId': userId,
    };
  }
}
