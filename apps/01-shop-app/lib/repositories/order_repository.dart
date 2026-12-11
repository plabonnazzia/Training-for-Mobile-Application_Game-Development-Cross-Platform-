import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/cart_item.dart';
import '../models/http_exception.dart';
import '../models/order.dart';

abstract class OrderRepository {
  Future<List<OrderItem>> fetchOrders({String? authToken});

  Future<OrderItem> createOrder({
    required List<CartItem> products,
    required double amount,
    String? authToken,
  });
}

class MockOrderRepository implements OrderRepository {
  final List<OrderItem> _orders = <OrderItem>[];

  @override
  Future<List<OrderItem>> fetchOrders({String? authToken}) async {
    final userId = authToken ?? 'demo-user';
    return _orders.where((o) => o.userId == userId).toList();
  }

  @override
  Future<OrderItem> createOrder({
    required List<CartItem> products,
    required double amount,
    String? authToken,
  }) async {
    final created = OrderItem(
      id: 'ord-${DateTime.now().microsecondsSinceEpoch}',
      amount: amount,
      products: List<CartItem>.from(products),
      dateTime: DateTime.now().toUtc(),
      userId: authToken ?? 'demo-user',
    );
    _orders.insert(0, created);
    return created;
  }
}

class HttpOrderRepository implements OrderRepository {
  HttpOrderRepository({
    required this.baseUrl,
    http.Client? client,
  }) : _client = client ?? http.Client();

  final String baseUrl;
  final http.Client _client;

  Map<String, String> _headers(String? authToken) => {
        'Content-Type': 'application/json',
        if (authToken != null && authToken.isNotEmpty)
          'Authorization': 'Bearer $authToken',
      };

  @override
  Future<List<OrderItem>> fetchOrders({String? authToken}) async {
    final uri = Uri.parse('$baseUrl/orders');
    final res = await _client.get(uri, headers: _headers(authToken));
    if (res.statusCode != 200) {
      throw AppHttpException(
        'Could not load orders',
        statusCode: res.statusCode,
      );
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    return list
        .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<OrderItem> createOrder({
    required List<CartItem> products,
    required double amount,
    String? authToken,
  }) async {
    final uri = Uri.parse('$baseUrl/orders');
    final res = await _client.post(
      uri,
      headers: _headers(authToken),
      body: jsonEncode({
        'amount': amount,
        'products': products.map((p) => p.toJson()).toList(),
      }),
    );
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw AppHttpException(
        'Could not place order',
        statusCode: res.statusCode,
      );
    }
    return OrderItem.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }
}
