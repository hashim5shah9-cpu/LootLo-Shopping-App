class ProductVariant {
  const ProductVariant({required this.name, required this.options});

  final String name;
  final List<String> options;

  factory ProductVariant.fromJson(Map<String, dynamic> json) => ProductVariant(
        name: json['name'] as String,
        options: (json['options'] as List).cast<String>(),
      );

  Map<String, dynamic> toJson() => {'name': name, 'options': options};
}

class Review {
  const Review({
    required this.userName,
    required this.rating,
    required this.comment,
    required this.date,
  });

  final String userName;
  final double rating;
  final String comment;
  final DateTime date;

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        userName: json['userName'] as String,
        rating: (json['rating'] as num).toDouble(),
        comment: json['comment'] as String,
        date: DateTime.parse(json['date'] as String),
      );

  Map<String, dynamic> toJson() => {
        'userName': userName,
        'rating': rating,
        'comment': comment,
        'date': date.toIso8601String(),
      };
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.images,
    required this.rating,
    required this.reviewCount,
    required this.reviews,
    this.variants = const [],
    this.isInStock = true,
    this.isFeatured = false,
    this.isTrending = false,
    this.isFlashSale = false,
    this.isAzadiSale = false,
    this.isB2G1 = false,
    this.isFreeDelivery = false,
  });

  final String id;
  final String name;
  final String brand;
  final String category;
  final String description;
  final double price;
  final double? originalPrice;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final List<Review> reviews;
  final List<ProductVariant> variants;
  final bool isInStock;
  final bool isFeatured;
  final bool isTrending;
  final bool isFlashSale;
  final bool isAzadiSale;
  final bool isB2G1;
  final bool isFreeDelivery;

  double get discountPercent =>
      originalPrice == null || originalPrice! <= price
          ? 0
          : ((originalPrice! - price) / originalPrice! * 100).roundToDouble();

  Product copyWith({
    double? price,
    double? originalPrice,
    bool? isInStock,
    double? rating,
    int? reviewCount,
    List<Review>? reviews,
  }) =>
      Product(
        id: id,
        name: name,
        brand: brand,
        category: category,
        description: description,
        price: price ?? this.price,
        originalPrice: originalPrice ?? this.originalPrice,
        images: images,
        rating: rating ?? this.rating,
        reviewCount: reviewCount ?? this.reviewCount,
        reviews: reviews ?? this.reviews,
        variants: variants,
        isInStock: isInStock ?? this.isInStock,
        isFeatured: isFeatured,
        isTrending: isTrending,
        isFlashSale: isFlashSale,
        isAzadiSale: isAzadiSale,
        isB2G1: isB2G1,
        isFreeDelivery: isFreeDelivery,
      );

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] as String,
        name: json['name'] as String,
        brand: json['brand'] as String,
        category: json['category'] as String,
        description: json['description'] as String,
        price: (json['price'] as num).toDouble(),
        originalPrice: (json['originalPrice'] as num?)?.toDouble(),
        images: (json['images'] as List).cast<String>(),
        rating: (json['rating'] as num).toDouble(),
        reviewCount: json['reviewCount'] as int,
        reviews: (json['reviews'] as List)
            .map((e) => Review.fromJson(e as Map<String, dynamic>))
            .toList(),
        variants: (json['variants'] as List?)
                ?.map((e) => ProductVariant.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        isInStock: json['isInStock'] as bool? ?? true,
        isFeatured: json['isFeatured'] as bool? ?? false,
        isTrending: json['isTrending'] as bool? ?? false,
        isFlashSale: json['isFlashSale'] as bool? ?? false,
        isAzadiSale: json['isAzadiSale'] as bool? ?? false,
        isB2G1: json['isB2G1'] as bool? ?? false,
        isFreeDelivery: json['isFreeDelivery'] as bool? ?? false,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'brand': brand,
        'category': category,
        'description': description,
        'price': price,
        'originalPrice': originalPrice,
        'images': images,
        'rating': rating,
        'reviewCount': reviewCount,
        'reviews': reviews.map((r) => r.toJson()).toList(),
        'variants': variants.map((v) => v.toJson()).toList(),
        'isInStock': isInStock,
        'isFeatured': isFeatured,
        'isTrending': isTrending,
        'isFlashSale': isFlashSale,
        'isAzadiSale': isAzadiSale,
        'isB2G1': isB2G1,
        'isFreeDelivery': isFreeDelivery,
      };
}
