import 'package:flutter/foundation.dart';

import '../../checkout/models/order.dart';
import '../../catalog/models/product.dart';
import '../models/promo_code.dart';

class CartItem {
  const CartItem({
    required this.product,
    required this.quantity,
    this.selectedVariant = '',
    this.isFreeGift = false,
  });

  final Product product;
  final int quantity;
  final String selectedVariant;
  final bool isFreeGift;

  double get subtotal => isFreeGift ? 0 : product.price * quantity;

  CartItem copyWith({int? quantity, String? selectedVariant, bool? isFreeGift}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
        selectedVariant: selectedVariant ?? this.selectedVariant,
        isFreeGift: isFreeGift ?? this.isFreeGift,
      );
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  PromoCode? _appliedPromo;

  List<CartItem> get items => List.unmodifiable(_items);

  bool get isEmpty => _items.isEmpty;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get subtotal => _items.fold(0, (sum, item) => sum + item.subtotal);

  bool get hasFreeDelivery =>
      _items.any((item) => item.product.isFreeDelivery && !item.isFreeGift);

  bool get _allItemsFreeDelivery =>
      _items.isNotEmpty &&
      _items.every((item) => item.product.isFreeDelivery || item.isFreeGift);

  double get shipping => (subtotal >= 500 || subtotal == 0 || hasFreeDelivery) ? 0 : 200;

  double get deliveryCharge => (subtotal >= 500 || subtotal == 0 || hasFreeDelivery) ? 0 : 200;

  double get tax => 0;

  double get promoDiscount => _appliedPromo?.calculateDiscount(subtotal) ?? 0;

  double get b2g1Discount {
    final b2g1Items = _items
        .where((item) => item.product.isB2G1 && !item.isFreeGift)
        .toList();
    if (b2g1Items.length < 2) return 0;
    final sorted = List<CartItem>.from(b2g1Items)
      ..sort((a, b) => a.product.price.compareTo(b.product.price));
    return sorted.first.product.price;
  }

  double get total {
    final discounted = subtotal + deliveryCharge - promoDiscount - b2g1Discount;
    return discounted > 0 ? discounted : 0;
  }

  String? get appliedPromoCode => _appliedPromo?.code;

  bool get hasPromo => _appliedPromo != null;

  int get b2g1EligibleCount => _items
      .where((item) => item.product.isB2G1 && !item.isFreeGift)
      .fold(0, (sum, item) => sum + item.quantity);

  bool get canClaimB2G1Free => b2g1EligibleCount >= 2;

  CartItem? itemFor(Product product, String variant) {
    for (final item in _items) {
      if (item.product.id == product.id && item.selectedVariant == variant) {
        return item;
      }
    }
    return null;
  }

  void add(Product product, {int quantity = 1, String variant = '', bool isFreeGift = false}) {
    final existing = itemFor(product, variant);
    if (existing != null) {
      final index = _items.indexOf(existing);
      _items[index] = existing.copyWith(quantity: existing.quantity + quantity);
    } else {
      _items.add(CartItem(
        product: product,
        quantity: quantity,
        selectedVariant: variant,
        isFreeGift: isFreeGift,
      ));
    }
    _autoApplyB2G1();
    notifyListeners();
  }

  void addB2G1FreeProduct() {
    final b2g1Items = _items
        .where((item) => item.product.isB2G1 && !item.isFreeGift)
        .toList();
    if (b2g1Items.length < 2) return;

    final sorted = List<CartItem>.from(b2g1Items)
      ..sort((a, b) => a.product.price.compareTo(b.product.price));
    final freeProduct = sorted.first.product;

    final existingFree = _items.where(
      (item) => item.product.id == freeProduct.id && item.isFreeGift,
    );
    if (existingFree.isNotEmpty) return;

    _items.add(CartItem(
      product: freeProduct,
      quantity: 1,
      selectedVariant: 'B2G1 FREE',
      isFreeGift: true,
    ));
    notifyListeners();
  }

  void _autoApplyB2G1() {
    _items.removeWhere((item) => item.isFreeGift);

    final b2g1Items = _items
        .where((item) => item.product.isB2G1 && !item.isFreeGift)
        .toList();
    if (b2g1Items.length >= 2) {
      final sorted = List<CartItem>.from(b2g1Items)
        ..sort((a, b) => a.product.price.compareTo(b.product.price));
      final freeProduct = sorted.first.product;
      _items.add(CartItem(
        product: freeProduct,
        quantity: 1,
        selectedVariant: 'B2G1 FREE',
        isFreeGift: true,
      ));
    }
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
    _autoApplyB2G1();
    notifyListeners();
  }

  void remove(String productId, String variant) {
    _items.removeWhere(
      (item) => item.product.id == productId && item.selectedVariant == variant,
    );
    _autoApplyB2G1();
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  List<OrderItem> toOrderItems() => _items
      .where((item) => !item.isFreeGift)
      .map((item) => OrderItem(
            productId: item.product.id,
            name: item.product.name,
            imageUrl: item.product.images.first,
            price: item.product.price,
            quantity: item.quantity,
            variant: item.selectedVariant.isEmpty ? null : item.selectedVariant,
          ))
      .toList();

  bool applyPromoCode(PromoCode code) {
    if (!code.isValid) return false;
    if (subtotal < code.minAmount) return false;
    _appliedPromo = code;
    notifyListeners();
    return true;
  }

  void removePromoCode() {
    _appliedPromo = null;
    notifyListeners();
  }
}
