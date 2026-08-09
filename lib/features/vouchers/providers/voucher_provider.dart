import 'package:flutter/foundation.dart';

import '../../vouchers/models/voucher.dart';

class VoucherProvider extends ChangeNotifier {
  final List<Voucher> _vouchers = _mockVouchers();
  final List<String> _appliedCodes = [];

  List<Voucher> get vouchers => List.unmodifiable(_vouchers);
  List<String> get appliedCodes => List.unmodifiable(_appliedCodes);

  bool get hasAppliedVouchers => _appliedCodes.isNotEmpty;

  Voucher? appliedVoucherFor(String code) {
    try {
      return _vouchers.firstWhere((v) => v.code == code && _appliedCodes.contains(code));
    } catch (_) {
      return null;
    }
  }

  Voucher? applyVoucher(String code) {
    final trimmed = code.trim().toUpperCase();
    Voucher? voucher;
    for (final v in _vouchers) {
      if (v.code == trimmed) {
        voucher = v;
        break;
      }
    }

    if (voucher == null) return null;
    if (!voucher.isValid) return null;
    if (_appliedCodes.contains(trimmed)) return voucher;

    _appliedCodes.add(trimmed);
    notifyListeners();
    return voucher;
  }

  void removeVoucher(String code) {
    final trimmed = code.trim().toUpperCase();
    _appliedCodes.remove(trimmed);
    notifyListeners();
  }

  void clearApplied() {
    _appliedCodes.clear();
    notifyListeners();
  }

  List<Voucher> getApplicableVouchers(double orderTotal) {
    return _vouchers.where((v) {
      if (!v.isValid) return false;
      if (v.minOrderValue == null) return true;
      return orderTotal >= v.minOrderValue!;
    }).toList();
  }

  static List<Voucher> _mockVouchers() => [
        Voucher(
          id: 'v1',
          code: 'WELCOME10',
          title: 'Welcome Offer',
          description: '10% off on your order. Min spend \$50.',
          discountPercent: 10,
          maxDiscount: 20,
          minOrderValue: 50,
          expiryDate: DateTime(2026, 12, 31),
          isActive: true,
        ),
        Voucher(
          id: 'v2',
          code: 'FLAT50',
          title: 'Mega Discount',
          description: '50% off on orders above \$200. Max discount \$100.',
          discountPercent: 50,
          maxDiscount: 100,
          minOrderValue: 200,
          expiryDate: DateTime(2026, 11, 30),
          isActive: true,
        ),
        Voucher(
          id: 'v3',
          code: 'FREESHIP',
          title: 'Free Shipping',
          description: 'Free standard shipping on orders above \$30.',
          discountPercent: 100,
          minOrderValue: 30,
          expiryDate: DateTime(2026, 10, 31),
          isActive: true,
        ),
        Voucher(
          id: 'v4',
          code: 'LOOTLO20',
          title: 'LootLo Special',
          description: '20% off storewide. Max discount \$40.',
          discountPercent: 20,
          maxDiscount: 40,
          minOrderValue: 80,
          expiryDate: DateTime(2026, 12, 15),
          isActive: true,
        ),
      ];
}
