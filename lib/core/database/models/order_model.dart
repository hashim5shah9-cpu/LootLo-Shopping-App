import 'package:hive/hive.dart';

part 'order_model.g.dart';

@HiveType(typeId: 1)
class OrderItemModel extends HiveObject {
  @HiveField(0)
  String productId;

  @HiveField(1)
  String name;

  @HiveField(2)
  double price;

  @HiveField(3)
  int quantity;

  @HiveField(4)
  String? variant;

  @HiveField(5)
  String? imageUrl;

  OrderItemModel({
    required this.productId,
    required this.name,
    required this.price,
    required this.quantity,
    this.variant,
    this.imageUrl,
  });

  double get subtotal => price * quantity;
}

@HiveType(typeId: 2)
class OrderModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String userId;

  @HiveField(2)
  List<OrderItemModel> items;

  @HiveField(3)
  double subtotal;

  @HiveField(4)
  double shipping;

  @HiveField(5)
  double deliveryCharge;

  @HiveField(6)
  double total;

  @HiveField(7)
  String paymentMethod;

  @HiveField(8)
  String status;

  @HiveField(9)
  DateTime placedAt;

  @HiveField(10)
  ShippingAddressModel? shippingAddress;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.deliveryCharge,
    required this.total,
    required this.paymentMethod,
    this.status = 'pending',
    DateTime? placedAt,
    this.shippingAddress,
  }) : placedAt = placedAt ?? DateTime.now();
}

@HiveType(typeId: 3)
class ShippingAddressModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String label;

  @HiveField(2)
  String fullName;

  @HiveField(3)
  String phone;

  @HiveField(4)
  String line1;

  @HiveField(5)
  String city;

  @HiveField(6)
  String state;

  @HiveField(7)
  String zip;

  @HiveField(8)
  String country;

  @HiveField(9)
  bool isDefault;

  ShippingAddressModel({
    required this.id,
    required this.label,
    required this.fullName,
    required this.phone,
    required this.line1,
    required this.city,
    required this.state,
    required this.zip,
    this.country = 'United States',
    this.isDefault = false,
  });

  String get summary => '$line1, $city, $state $zip';
}
