import 'package:flutter/foundation.dart';

import '../../checkout/models/order.dart';
import '../../catalog/models/product.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.quantity,
    this.selectedVariant = '',
  });

  final Product product;
  final int quantity;
  final String selectedVariant;

  double get subtotal => product.price * quantity;

  CartItem copyWith({int? quantity, String? selectedVariant}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
        selectedVariant: selectedVariant ?? this.selectedVariant,
      );
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0, (sum, item) => sum + item.subtotal);

  double get shipping => subtotal >= 50 || subtotal == 0 ? 0 : 4.99;

  double get tax => subtotal * 0.07;

  double get total => subtotal + shipping + tax;

  CartItem? itemFor(Product product, String variant) {
    for (final item in _items) {
      if (item.product.id == product.id && item.selectedVariant == variant) {
        return item;
      }
    }
    return null;
  }

  void add(Product product, {int quantity = 1, String variant = ''}) {
    final existing = itemFor(product, variant);
    if (existing != null) {
      final index = _items.indexOf(existing);
      _items[index] = existing.copyWith(quantity: existing.quantity + quantity);
    } else {
      _items.add(CartItem(
        product: product,
        quantity: quantity,
        selectedVariant: variant,
      ));
    }
    notifyListeners();
  }

  void updateQuantity(String productId, String variant, int quantity) {
    final index = _items.indexWhere(
      (item) => item.product.id == productId && item.selectedVariant == variant,
    );
    if (index == -1) return;
    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index] = _items[index].copyWith(quantity: quantity);
    }
    notifyListeners();
  }

  void remove(String productId, String variant) {
    _items.removeWhere(
      (item) => item.product.id == productId && item.selectedVariant == variant,
    );
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  List<OrderItem> toOrderItems() => _items
      .map((item) => OrderItem(
            productId: item.product.id,
            name: item.product.name,
            imageUrl: item.product.images.first,
            price: item.product.price,
            quantity: item.quantity,
            variant: item.selectedVariant.isEmpty ? null : item.selectedVariant,
          ))
      .toList();
}
