class Voucher {
  final String id;
  final String code;
  final String title;
  final String description;
  final double discountPercent;
  final double? maxDiscount;
  final double? minOrderValue;
  final DateTime expiryDate;
  final bool isActive;

  const Voucher({
    required this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.discountPercent,
    this.maxDiscount,
    this.minOrderValue,
    required this.expiryDate,
    required this.isActive,
  });

  bool get isValid {
    return isActive && DateTime.now().isBefore(expiryDate);
  }

  bool get isExpired => DateTime.now().isAfter(expiryDate);

  double calculateDiscount(double orderTotal) {
    if (!isValid) return 0;
    if (minOrderValue != null && orderTotal < minOrderValue!) return 0;
    final discount = orderTotal * (discountPercent / 100);
    if (maxDiscount != null) return discount > maxDiscount! ? maxDiscount! : discount;
    return discount;
  }

  Voucher copyWith({
    String? id,
    String? code,
    String? title,
    String? description,
    double? discountPercent,
    double? maxDiscount,
    double? minOrderValue,
    DateTime? expiryDate,
    bool? isActive,
  }) {
    return Voucher(
      id: id ?? this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description ?? this.description,
      discountPercent: discountPercent ?? this.discountPercent,
      maxDiscount: maxDiscount ?? this.maxDiscount,
      minOrderValue: minOrderValue ?? this.minOrderValue,
      expiryDate: expiryDate ?? this.expiryDate,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'code': code,
        'title': title,
        'description': description,
        'discountPercent': discountPercent,
        'maxDiscount': maxDiscount,
        'minOrderValue': minOrderValue,
        'expiryDate': expiryDate.toIso8601String(),
        'isActive': isActive,
      };

  factory Voucher.fromJson(Map<String, dynamic> json) => Voucher(
        id: json['id'] as String,
        code: json['code'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        discountPercent: (json['discountPercent'] as num).toDouble(),
        maxDiscount: (json['maxDiscount'] as num?)?.toDouble(),
        minOrderValue: (json['minOrderValue'] as num?)?.toDouble(),
        expiryDate: DateTime.parse(json['expiryDate'] as String),
        isActive: json['isActive'] as bool,
      );
}
