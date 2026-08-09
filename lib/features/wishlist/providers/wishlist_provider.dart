import 'package:flutter/foundation.dart';

import '../../catalog/models/product.dart';

class WishlistProvider extends ChangeNotifier {
  final List<String> _productIds = [];

  List<Product> items(List<Product> allProducts) =>
      allProducts.where((p) => _productIds.contains(p.id)).toList();

  bool contains(String productId) => _productIds.contains(productId);

  int get count => _productIds.length;

  void toggle(Product product) {
    if (_productIds.contains(product.id)) {
      _productIds.remove(product.id);
    } else {
      _productIds.add(product.id);
    }
    notifyListeners();
  }

  void remove(String productId) {
    _productIds.remove(productId);
    notifyListeners();
  }
}
