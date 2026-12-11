import 'package:flutter/foundation.dart';

import '../models/product.dart';

final List<Product> sampleSeedProducts = [
  Product(
    id: 'p1',
    title: 'Jamdani Tote Bag',
    description: 'Handwoven cotton tote inspired by traditional Jamdani motifs.',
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
    description: 'Loose-leaf orthodox tea harvested from Srimangal gardens.',
    price: 680,
    imageUrl: 'https://picsum.photos/seed/dokan3/400/300',
  ),
  Product(
    id: 'p4',
    title: 'Bamboo Desk Stand',
    description: 'Minimal phone and tablet stand finished with natural oil.',
    price: 890,
    imageUrl: 'https://picsum.photos/seed/dokan4/400/300',
  ),
];

class ProductsProvider extends ChangeNotifier {
  ProductsProvider({List<Product>? initialItems})
      : _items = initialItems ??
            sampleSeedProducts.map((p) => p.copyWith()).toList();

  final List<Product> _items;

  List<Product> get items => List.unmodifiable(_items);

  List<Product> get favoriteItems =>
      _items.where((product) => product.isFavorite).toList();

  Product findById(String id) {
    return _items.firstWhere((product) => product.id == id);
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
