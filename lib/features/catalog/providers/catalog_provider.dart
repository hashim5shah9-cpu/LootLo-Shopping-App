import 'package:flutter/foundation.dart';

import '../models/product.dart';

enum SortOption { newest, priceLowToHigh, priceHighToLow, rating, popularity }

extension SortOptionX on SortOption {
  String get label => switch (this) {
        SortOption.newest => 'Newest First',
        SortOption.priceLowToHigh => 'Price: Low to High',
        SortOption.priceHighToLow => 'Price: High to Low',
        SortOption.rating => 'Top Rated',
        SortOption.popularity => 'Most Popular',
      };
}

class CatalogProvider extends ChangeNotifier {
  CatalogProvider({required this.allProducts});

  final List<Product> allProducts;

  String _query = '';
  String? _category;
  double _maxPrice = double.infinity;
  double _minRating = 0;
  bool _inStockOnly = false;
  SortOption _sort = SortOption.popularity;

  String get query => _query;
  String? get category => _category;
  bool get inStockOnly => _inStockOnly;
  SortOption get sort => _sort;
  double get maxPrice => _maxPrice;
  double get minRating => _minRating;
  bool get hasActiveFilters =>
      _query.isNotEmpty ||
      _category != null ||
      _maxPrice != double.infinity ||
      _minRating > 0 ||
      _inStockOnly;

  void setQuery(String value) {
    _query = value.trim();
    notifyListeners();
  }

  void setCategory(String? value) {
    _category = value;
    notifyListeners();
  }

  void setMaxPrice(double value) {
    _maxPrice = value;
    notifyListeners();
  }

  void setMinRating(double value) {
    _minRating = value;
    notifyListeners();
  }

  void setInStockOnly(bool value) {
    _inStockOnly = value;
    notifyListeners();
  }

  void setSort(SortOption value) {
    _sort = value;
    notifyListeners();
  }

  void clearFilters() {
    _query = '';
    _category = null;
    _maxPrice = double.infinity;
    _minRating = 0;
    _inStockOnly = false;
    _sort = SortOption.popularity;
    notifyListeners();
  }

  List<Product> get filtered {
    var result = List<Product>.from(allProducts);

    if (_query.isNotEmpty) {
      final q = _query.toLowerCase();
      result = result
          .where((p) =>
              p.name.toLowerCase().contains(q) ||
              p.brand.toLowerCase().contains(q) ||
              p.category.toLowerCase().contains(q))
          .toList();
    }
    if (_category != null) {
      result = result
          .where((p) => p.category.toLowerCase() == _category!.toLowerCase())
          .toList();
    }
    if (_maxPrice != double.infinity) {
      result = result.where((p) => p.price <= _maxPrice).toList();
    }
    if (_minRating > 0) {
      result = result.where((p) => p.rating >= _minRating).toList();
    }
    if (_inStockOnly) {
      result = result.where((p) => p.isInStock).toList();
    }

    switch (_sort) {
      case SortOption.newest:
        break;
      case SortOption.priceLowToHigh:
        result.sort((a, b) => a.price.compareTo(b.price));
      case SortOption.priceHighToLow:
        result.sort((a, b) => b.price.compareTo(a.price));
      case SortOption.rating:
        result.sort((a, b) => b.rating.compareTo(a.rating));
      case SortOption.popularity:
        result.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    }
    return result;
  }

  double get maxAvailablePrice =>
      allProducts.fold(0.0, (max, p) => p.price > max ? p.price : max);
}
