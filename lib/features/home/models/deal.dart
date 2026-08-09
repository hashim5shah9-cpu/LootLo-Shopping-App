class Deal {
  const Deal({
    required this.id,
    required this.productId,
    required this.title,
    required this.description,
    required this.discountPercent,
    required this.startDate,
    required this.endDate,
    required this.isActive,
  });

  final String id;
  final String productId;
  final String title;
  final String description;
  final int discountPercent;
  final DateTime startDate;
  final DateTime endDate;
  final bool isActive;

  bool get isPast => !isActive && DateTime.now().isAfter(endDate);
  bool get isUpcoming => !isActive && DateTime.now().isBefore(startDate);

  Deal copyWith({
    String? id,
    String? productId,
    String? title,
    String? description,
    int? discountPercent,
    DateTime? startDate,
    DateTime? endDate,
    bool? isActive,
  }) =>
      Deal(
        id: id ?? this.id,
        productId: productId ?? this.productId,
        title: title ?? this.title,
        description: description ?? this.description,
        discountPercent: discountPercent ?? this.discountPercent,
        startDate: startDate ?? this.startDate,
        endDate: endDate ?? this.endDate,
        isActive: isActive ?? this.isActive,
      );
}
