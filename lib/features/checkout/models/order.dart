import 'address.dart';

enum OrderStatus { pending, confirmed, shipped, delivered, canceled, returned, refunded }

extension OrderStatusX on OrderStatus {
  String get label => switch (this) {
        OrderStatus.pending => 'Pending',
        OrderStatus.confirmed => 'Confirmed',
        OrderStatus.shipped => 'Shipped',
        OrderStatus.delivered => 'Delivered',
        OrderStatus.canceled => 'Canceled',
        OrderStatus.returned => 'Returned',
        OrderStatus.refunded => 'Refunded',
      };
}

enum PaymentMethod { cod, card, wallet }

extension PaymentMethodX on PaymentMethod {
  String get label => switch (this) {
        PaymentMethod.cod => 'Cash on Delivery',
        PaymentMethod.card => 'Credit / Debit Card',
        PaymentMethod.wallet => 'Mobile Wallet',
      };
}

class OrderItem {
  const OrderItem({
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.price,
    required this.quantity,
    this.variant,
  });

  final String productId;
  final String name;
  final String imageUrl;
  final double price;
  final int quantity;
  final String? variant;

  double get subtotal => price * quantity;

  Map<String, dynamic> toJson() => {
        'productId': productId,
        'name': name,
        'imageUrl': imageUrl,
        'price': price,
        'quantity': quantity,
        'variant': variant,
      };

  factory OrderItem.fromJson(Map<String, dynamic> json) => OrderItem(
        productId: json['productId'] as String,
        name: json['name'] as String,
        imageUrl: json['imageUrl'] as String,
        price: (json['price'] as num).toDouble(),
        quantity: json['quantity'] as int,
        variant: json['variant'] as String?,
      );
}

class Order {
  const Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.shipping,
    required this.deliveryCharge,
    required this.total,
    required this.status,
    required this.paymentMethod,
    required this.shippingAddress,
    required this.placedAt,
    this.cancellationReason,
    this.returnReason,
    this.refundAmount,
    this.refundStatus,
  });

  final String id;
  final List<OrderItem> items;
  final double subtotal;
  final double shipping;
  final double deliveryCharge;
  final double total;
  final OrderStatus status;
  final PaymentMethod paymentMethod;
  final Address shippingAddress;
  final DateTime placedAt;
  final String? cancellationReason;
  final String? returnReason;
  final double? refundAmount;
  final String? refundStatus;

  Order copyWith({
    String? id,
    List<OrderItem>? items,
    double? subtotal,
    double? shipping,
    double? deliveryCharge,
    double? total,
    OrderStatus? status,
    PaymentMethod? paymentMethod,
    Address? shippingAddress,
    DateTime? placedAt,
    String? cancellationReason,
    String? returnReason,
    double? refundAmount,
    String? refundStatus,
  }) {
    return Order(
      id: id ?? this.id,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      shipping: shipping ?? this.shipping,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      total: total ?? this.total,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      shippingAddress: shippingAddress ?? this.shippingAddress,
      placedAt: placedAt ?? this.placedAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
      returnReason: returnReason ?? this.returnReason,
      refundAmount: refundAmount ?? this.refundAmount,
      refundStatus: refundStatus ?? this.refundStatus,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'items': items.map((i) => i.toJson()).toList(),
        'subtotal': subtotal,
        'shipping': shipping,
        'deliveryCharge': deliveryCharge,
        'total': total,
        'status': status.name,
        'paymentMethod': paymentMethod.name,
        'shippingAddress': shippingAddress.toJson(),
        'placedAt': placedAt.toIso8601String(),
        'cancellationReason': cancellationReason,
        'returnReason': returnReason,
        'refundAmount': refundAmount,
        'refundStatus': refundStatus,
      };

  factory Order.fromJson(Map<String, dynamic> json) => Order(
        id: json['id'] as String,
        items: (json['items'] as List)
            .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        subtotal: (json['subtotal'] as num).toDouble(),
        shipping: (json['shipping'] as num).toDouble(),
        deliveryCharge: (json['deliveryCharge'] as num).toDouble(),
        total: (json['total'] as num).toDouble(),
        status: OrderStatus.values.byName(json['status'] as String),
        paymentMethod:
            PaymentMethod.values.byName(json['paymentMethod'] as String),
        shippingAddress:
            Address.fromJson(json['shippingAddress'] as Map<String, dynamic>),
        placedAt: DateTime.parse(json['placedAt'] as String),
        cancellationReason: json['cancellationReason'] as String?,
        returnReason: json['returnReason'] as String?,
        refundAmount: (json['refundAmount'] as num?)?.toDouble(),
        refundStatus: json['refundStatus'] as String?,
      );
}
