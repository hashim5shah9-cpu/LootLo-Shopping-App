class PromoCode {
  const PromoCode({
    required this.code,
    required this.description,
    required this.discountPercent,
    required this.minAmount,
    required this.maxDiscount,
    required this.expiryDate,
    this.isActive = true,
  });

  final String code;
  final String description;
  final int discountPercent;
  final double minAmount;
  final double maxDiscount;
  final DateTime expiryDate;
  final bool isActive;

  bool get isValid {
    if (!isActive) return false;
    if (DateTime.now().isAfter(expiryDate)) return false;
    return true;
  }

  double calculateDiscount(double subtotal) {
    if (!isValid || subtotal < minAmount) return 0;
    final discount = subtotal * (discountPercent / 100);
    return discount > maxDiscount ? maxDiscount : discount;
  }
}
