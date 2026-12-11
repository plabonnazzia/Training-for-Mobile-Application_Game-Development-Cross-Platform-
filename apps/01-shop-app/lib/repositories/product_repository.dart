import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/http_exception.dart';
import '../models/product.dart';

abstract class ProductRepository {
  Future<List<Product>> fetchProducts({
    String? authToken,
    bool filterByUser = false,
  });

  Future<Product> createProduct(Product product, {String? authToken});

  Future<Product> updateProduct(Product product, {String? authToken});

  Future<void> deleteProduct(String id, {String? authToken});

  Future<void> toggleFavorite(
    String id,
    bool isFavorite, {
    String? authToken,
  });
}

class MockProductRepository implements ProductRepository {
  MockProductRepository({List<Product>? initialItems})
      : _items = initialItems ??
            [
              Product(
                id: 'p1',
                title: 'Jamdani Tote Bag',
                description:
                    'Handwoven cotton tote inspired by traditional Jamdani motifs.',
                price: 1250,
                imageUrl: 'https://picsum.photos/seed/dokan1/400/300',
              ),
              Product(
                id: 'p2',
                title: 'Terracotta Tea Mug',
                description:
                    'Glazed ceramic mug crafted for evening cha sessions.',
                price: 450,
                imageUrl: 'https://picsum.photos/seed/dokan2/400/300',
              ),
              Product(
                id: 'p3',
                title: 'Sylhet Green Tea Box',
                description:
                    'Loose-leaf orthodox tea harvested from Srimangal gardens.',
                price: 680,
                imageUrl: 'https://picsum.photos/seed/dokan3/400/300',
              ),
              Product(
                id: 'p4',
                title: 'Bamboo Desk Stand',
                description:
                    'Minimal phone and tablet stand finished with natural oil.',
                price: 890,
                imageUrl: 'https://picsum.photos/seed/dokan4/400/300',
              ),
            ];

  final List<Product> _items;
  final Map<String, Set<String>> _favoritesByUser = <String, Set<String>>{};

  @override
  Future<List<Product>> fetchProducts({
    String? authToken,
    bool filterByUser = false,
  }) async {
    final userId = _resolveMockUser(authToken);
    final favs = _favoritesByUser[userId] ?? const <String>{};
    final filtered = filterByUser
        ? _items.where((p) => p.ownerId == userId)
        : _items;
    return filtered
        .map((p) => p.copyWith(isFavorite: favs.contains(p.id)))
        .toList();
  }

  String _resolveMockUser(String? authToken) {
    if (authToken == null ||
        authToken.isEmpty ||
        authToken == 'demo-token-dokan') {
      return 'demo-user';
    }
    return authToken;
  }

  @override
  Future<Product> createProduct(Product product, {String? authToken}) async {
    final created = product.copyWith(
      id: product.id.isEmpty
          ? 'p-${DateTime.now().microsecondsSinceEpoch}'
          : product.id,
      ownerId: _resolveMockUser(authToken),
    );
    _items.add(created);
    return created.copyWith();
  }

  @override
  Future<Product> updateProduct(Product product, {String? authToken}) async {
    final idx = _items.indexWhere((p) => p.id == product.id);
    if (idx == -1) {
      throw const AppHttpException('Product not found.', statusCode: 404);
    }
    _items[idx] = product.copyWith();
    return _items[idx].copyWith();
  }

  @override
  Future<void> deleteProduct(String id, {String? authToken}) async {
    final before = _items.length;
    _items.removeWhere((p) => p.id == id);
    if (_items.length == before) {
      throw const AppHttpException('Product not found.', statusCode: 404);
    }
  }

  @override
  Future<void> toggleFavorite(
    String id,
    bool isFavorite, {
    String? authToken,
  }) async {
    final userId = _resolveMockUser(authToken);
    final favs = _favoritesByUser.putIfAbsent(userId, () => <String>{});
    if (isFavorite) {
      favs.add(id);
    } else {
      favs.remove(id);
    }
  }
}

class HttpProductRepository implements ProductRepository {
  HttpProductRepository({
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
  Future<List<Product>> fetchProducts({
    String? authToken,
    bool filterByUser = false,
  }) async {
    final uri = Uri.parse('$baseUrl/products').replace(
      queryParameters: filterByUser ? {'filterByUser': 'true'} : null,
    );
    final res = await _client.get(uri, headers: _headers(authToken));
    if (res.statusCode != 200) {
      throw AppHttpException(
        'Could not load products',
        statusCode: res.statusCode,
      );
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    return list
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<Product> createProduct(Product product, {String? authToken}) async {
    final uri = Uri.parse('$baseUrl/products');
    final res = await _client.post(
      uri,
      headers: _headers(authToken),
      body: jsonEncode({
        'title': product.title,
        'description': product.description,
        'price': product.price,
        'imageUrl': product.imageUrl,
      }),
    );
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw AppHttpException(
        'Could not create product',
        statusCode: res.statusCode,
      );
    }
    return Product.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  @override
  Future<Product> updateProduct(Product product, {String? authToken}) async {
    final uri = Uri.parse('$baseUrl/products/${product.id}');
    final res = await _client.patch(
      uri,
      headers: _headers(authToken),
      body: jsonEncode({
        'title': product.title,
        'description': product.description,
        'price': product.price,
        'imageUrl': product.imageUrl,
      }),
    );
    if (res.statusCode != 200) {
      throw AppHttpException(
        'Could not update product',
        statusCode: res.statusCode,
      );
    }
    return Product.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  @override
  Future<void> deleteProduct(String id, {String? authToken}) async {
    final uri = Uri.parse('$baseUrl/products/$id');
    final res = await _client.delete(uri, headers: _headers(authToken));
    if (res.statusCode != 204 && res.statusCode != 200) {
      throw AppHttpException(
        'Could not delete product',
        statusCode: res.statusCode,
      );
    }
  }

  @override
  Future<void> toggleFavorite(
    String id,
    bool isFavorite, {
    String? authToken,
  }) async {
    final uri = Uri.parse('$baseUrl/products/$id');
    final res = await _client.patch(
      uri,
      headers: _headers(authToken),
      body: jsonEncode({'isFavorite': isFavorite}),
    );
    if (res.statusCode != 200) {
      throw AppHttpException(
        'Could not update favorite status',
        statusCode: res.statusCode,
      );
    }
  }
}
