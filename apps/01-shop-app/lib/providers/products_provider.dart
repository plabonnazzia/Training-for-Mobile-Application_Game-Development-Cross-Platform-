import 'package:flutter/foundation.dart';

import '../models/product.dart';
import '../repositories/product_repository.dart';

class ProductsProvider extends ChangeNotifier {
  ProductsProvider({
    ProductRepository? repository,
    this.authToken,
    this.userId,
    List<Product>? initialItems,
  })  : _repository = repository ?? MockProductRepository(),
        _items = initialItems ?? MockProductRepository().fetchSyncInitial();

  final ProductRepository _repository;
  String? authToken;
  String? userId;
  List<Product> _items;
  bool _isLoading = false;

  void updateAuth({String? authToken, String? userId}) {
    final changed = this.authToken != authToken || this.userId != userId;
    this.authToken = authToken;
    this.userId = userId;
    if (changed && authToken == null) {
      _items = _repository is MockProductRepository
          ? _repository.fetchSyncInitial()
          : <Product>[];
    }
  }

  List<Product> get items => List.unmodifiable(_items);

  List<Product> get favoriteItems =>
      _items.where((product) => product.isFavorite).toList();

  bool get isLoading => _isLoading;

  Product findById(String id) {
    return _items.firstWhere((product) => product.id == id);
  }

  Future<void> fetchAndSetProducts({bool filterByUser = false}) async {
    _isLoading = true;
    notifyListeners();
    try {
      _items = await _repository.fetchProducts(
        authToken: authToken,
        filterByUser: filterByUser,
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addProduct(Product product) async {
    final created = await _repository.createProduct(
      product,
      authToken: authToken,
    );
    _items.add(created);
    notifyListeners();
  }

  Future<void> updateProduct(String id, Product updated) async {
    final idx = _items.indexWhere((p) => p.id == id);
    if (idx == -1) return;
    final saved = await _repository.updateProduct(
      updated.copyWith(id: id, isFavorite: _items[idx].isFavorite),
      authToken: authToken,
    );
    _items[idx] = saved;
    notifyListeners();
  }

  Future<void> deleteProduct(String id) async {
    final idx = _items.indexWhere((p) => p.id == id);
    if (idx == -1) return;
    final existing = _items[idx];
    _items.removeAt(idx);
    notifyListeners();
    try {
      await _repository.deleteProduct(id, authToken: authToken);
    } catch (_) {
      _items.insert(idx, existing);
      notifyListeners();
      rethrow;
    }
  }

  Future<void> toggleFavoriteStatus(String id) async {
    final product = findById(id);
    final previous = product.isFavorite;
    product.setFavoriteLocal(!previous);
    notifyListeners();
    try {
      await _repository.toggleFavorite(
        id,
        !previous,
        authToken: authToken,
      );
    } catch (_) {
      product.setFavoriteLocal(previous);
      notifyListeners();
      rethrow;
    }
  }

  void toggleFavoriteLocal(String id) {
    final product = findById(id);
    product.setFavoriteLocal(!product.isFavorite);
    notifyListeners();
  }

  void addProductLocal(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void updateProductLocal(String id, Product updated) {
    final idx = _items.indexWhere((p) => p.id == id);
    if (idx == -1) return;
    _items[idx] = updated.copyWith(isFavorite: _items[idx].isFavorite);
    notifyListeners();
  }

  void deleteProductLocal(String id) {
    _items.removeWhere((p) => p.id == id);
    notifyListeners();
  }
}

extension on MockProductRepository {
  List<Product> fetchSyncInitial() => [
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
          description: 'Glazed ceramic mug crafted for evening cha sessions.',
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
}
