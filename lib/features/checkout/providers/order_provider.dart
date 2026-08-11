import 'package:flutter/foundation.dart';

import '../../../core/database/app_database.dart';
import '../../../core/database/models/order_model.dart' as db;
import '../models/address.dart';
import '../models/order.dart';

class OrderProvider extends ChangeNotifier {
  final List<Address> _addresses = [];
  final List<Order> _orders = [];
  String? _userId;

  List<Address> get addresses => List.unmodifiable(_addresses);
  List<Order> get orders => List.unmodifiable(_orders);
  Order? get lastOrder => _orders.isEmpty ? null : _orders.first;

  void init(String? userId) {
    _userId = userId;
    _loadFromDatabase();
  }

  void _loadFromDatabase() {
    _addresses.clear();
    _orders.clear();

    if (_userId != null) {
      final dbAddresses = AppDatabase.getAddressesForUser(_userId!);
      _addresses.addAll(dbAddresses.map(_addressFromModel));

      final dbOrders = AppDatabase.getOrdersForUser(_userId!);
      _orders.addAll(dbOrders.map(_orderFromModel));
    } else {
      _addresses.addAll(_loadDefaultAddresses());
    }

    notifyListeners();
  }

  List<Address> _loadDefaultAddresses() => [
        Address(
          id: 'addr_default_1',
          label: 'Home',
          fullName: 'John Doe',
          phone: '+1 555-123-4567',
          line1: '123 Main Street',
          city: 'San Francisco',
          state: 'CA',
          zip: '94102',
          country: 'United States',
          isDefault: true,
        ),
        Address(
          id: 'addr_default_2',
          label: 'Work',
          fullName: 'John Doe',
          phone: '+1 555-987-6543',
          line1: '456 Market Street, Suite 200',
          city: 'San Francisco',
          state: 'CA',
          zip: '94105',
          country: 'United States',
          isDefault: false,
        ),
      ];

  Future<void> saveAddress(Address address) async {
    final isEditing = _addresses.indexWhere((a) => a.id == address.id) != -1;
    final addressId = isEditing
        ? address.id
        : '${_userId ?? "guest"}_${DateTime.now().millisecondsSinceEpoch}';
    final finalAddress = isEditing
        ? address
        : Address(
            id: addressId,
            label: address.label,
            fullName: address.fullName,
            phone: address.phone,
            line1: address.line1,
            city: address.city,
            state: address.state,
            zip: address.zip,
            country: address.country,
            isDefault: address.isDefault,
          );

    final index = _addresses.indexWhere((a) => a.id == finalAddress.id);
    if (index != -1) {
      _addresses[index] = finalAddress;
    } else {
      _addresses.add(finalAddress);
    }

    if (finalAddress.isDefault) {
      for (var i = 0; i < _addresses.length; i++) {
        if (_addresses[i].id != finalAddress.id && _addresses[i].isDefault) {
          _addresses[i] = _addresses[i].copyWith(isDefault: false);
        }
      }
    }

    if (_userId != null) {
      await AppDatabase.saveAddress(_addressToModel(finalAddress));
      for (final a in _addresses) {
        if (a.id != finalAddress.id) {
          await AppDatabase.saveAddress(_addressToModel(a));
        }
      }
    }

    notifyListeners();
  }

  Future<void> removeAddress(String id) async {
    _addresses.removeWhere((a) => a.id == id);
    await AppDatabase.deleteAddress(id);
    notifyListeners();
  }

  Future<void> placeOrder({
    required List<OrderItem> items,
    required double subtotal,
    required double shipping,
    required double deliveryCharge,
    required double total,
    required PaymentMethod paymentMethod,
    required Address address,
  }) async {
    final order = Order(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      items: items,
      subtotal: subtotal,
      shipping: shipping,
      deliveryCharge: deliveryCharge,
      total: total,
      status: OrderStatus.pending,
      paymentMethod: paymentMethod,
      shippingAddress: address,
      placedAt: DateTime.now(),
    );

    _orders.insert(0, order);

    if (_userId != null) {
      await AppDatabase.placeOrder(
        userId: _userId!,
        items: items
            .map((i) => db.OrderItemModel(
                  productId: i.productId,
                  name: i.name,
                  price: i.price,
                  quantity: i.quantity,
                  variant: i.variant,
                  imageUrl: i.imageUrl,
                ))
            .toList(),
        subtotal: subtotal,
        shipping: shipping,
        deliveryCharge: deliveryCharge,
        total: total,
        paymentMethod: paymentMethod.name,
        address: _addressToModel(address),
      );
    }

    notifyListeners();
  }

  Future<void> updateStatus(String orderId, OrderStatus status) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    final order = _orders[index];
      _orders[index] = Order(
        id: order.id,
        items: order.items,
        subtotal: order.subtotal,
        shipping: order.shipping,
        deliveryCharge: order.deliveryCharge,
        total: order.total,
        status: status,
        paymentMethod: order.paymentMethod,
        shippingAddress: order.shippingAddress,
        placedAt: order.placedAt,
      );

    await AppDatabase.updateOrderStatus(orderId, status.name);
    notifyListeners();
  }

  Future<void> cancelOrder(String orderId, String reason) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    final order = _orders[index];
    _orders[index] = order.copyWith(
      status: OrderStatus.canceled,
      cancellationReason: reason,
    );
    await AppDatabase.updateOrderStatus(orderId, OrderStatus.canceled.name);
    notifyListeners();
  }

  Future<void> requestReturn(String orderId, String reason) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    final order = _orders[index];
    _orders[index] = order.copyWith(
      status: OrderStatus.returned,
      returnReason: reason,
    );
    await AppDatabase.updateOrderStatus(orderId, OrderStatus.returned.name);
    notifyListeners();
  }

  Future<void> processRefund(String orderId, double amount) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    final order = _orders[index];
    _orders[index] = order.copyWith(
      status: OrderStatus.refunded,
      refundAmount: amount,
      refundStatus: 'completed',
    );
    await AppDatabase.updateOrderStatus(orderId, OrderStatus.refunded.name);
    notifyListeners();
  }

  Future<void> updateOrderStatus(String orderId, OrderStatus status) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    final order = _orders[index];
    _orders[index] = order.copyWith(status: status);
    await AppDatabase.updateOrderStatus(orderId, status.name);
    notifyListeners();
  }

  Address _addressFromModel(db.ShippingAddressModel model) => Address(
        id: model.id,
        label: model.label,
        fullName: model.fullName,
        phone: model.phone,
        line1: model.line1,
        city: model.city,
        state: model.state,
        zip: model.zip,
        country: model.country,
        isDefault: model.isDefault,
      );

  db.ShippingAddressModel _addressToModel(Address address) =>
      db.ShippingAddressModel(
        id: address.id,
        label: address.label,
        fullName: address.fullName,
        phone: address.phone,
        line1: address.line1,
        city: address.city,
        state: address.state,
        zip: address.zip,
        country: address.country,
        isDefault: address.isDefault,
      );

  Order _orderFromModel(db.OrderModel model) => Order(
        id: model.id,
        items: model.items
            .map((i) => OrderItem(
                  productId: i.productId,
                  name: i.name,
                  imageUrl: i.imageUrl ?? '',
                  price: i.price,
                  quantity: i.quantity,
                  variant: i.variant,
                ))
            .toList(),
        subtotal: model.subtotal,
        shipping: model.shipping,
        deliveryCharge: model.deliveryCharge,
        total: model.total,
        status: OrderStatus.values.byName(model.status),
        paymentMethod: PaymentMethod.values.byName(model.paymentMethod),
        shippingAddress: model.shippingAddress != null
            ? _addressFromModel(model.shippingAddress!)
            : _loadDefaultAddresses().first,
        placedAt: model.placedAt,
      );
}
