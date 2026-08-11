import 'package:hive_flutter/hive_flutter.dart';

import 'models/user_model.dart';
import 'models/order_model.dart';

class AppDatabase {
  AppDatabase._();

  static const String _usersBox = 'users';
  static const String _ordersBox = 'orders';
  static const String _addressesBox = 'addresses';
  static const String _settingsBox = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();

    Hive.registerAdapter(UserModelAdapter());
    Hive.registerAdapter(OrderItemModelAdapter());
    Hive.registerAdapter(OrderModelAdapter());
    Hive.registerAdapter(ShippingAddressModelAdapter());

    await Hive.openBox<UserModel>(_usersBox);
    await Hive.openBox<OrderModel>(_ordersBox);
    await Hive.openBox<ShippingAddressModel>(_addressesBox);
    await Hive.openBox(_settingsBox);
  }

  // ── User Operations ────────────────────────────────────────────────

  static Box<UserModel> get _users => Hive.box<UserModel>(_usersBox);

  static Future<UserModel?> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final existing = _users.values.where((u) => u.email == email).toList();
    if (existing.isNotEmpty) return null;

    final user = UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      name: name,
      email: email,
      password: password,
    );
    await _users.put(user.id, user);
    return user;
  }

  static Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    try {
      return _users.values.firstWhere(
        (u) => u.email == email && u.password == password,
      );
    } catch (_) {
      return null;
    }
  }

  static UserModel? getUser(String id) => _users.get(id);

  static Future<void> updateUser(UserModel user) async {
    await _users.put(user.id, user);
  }

  static List<UserModel> getAllUsers() => _users.values.toList();

  // ── Order Operations ──────────────────────────────────────────────

  static Box<OrderModel> get _orders => Hive.box<OrderModel>(_ordersBox);

  static Future<OrderModel> placeOrder({
    required String userId,
    required List<OrderItemModel> items,
    required double subtotal,
    required double shipping,
    required double deliveryCharge,
    required double total,
    required String paymentMethod,
    ShippingAddressModel? address,
  }) async {
    final order = OrderModel(
      id: 'ORD-${DateTime.now().millisecondsSinceEpoch}',
      userId: userId,
      items: items,
      subtotal: subtotal,
      shipping: shipping,
      deliveryCharge: deliveryCharge,
      total: total,
      paymentMethod: paymentMethod,
      shippingAddress: address,
    );
    await _orders.put(order.id, order);
    return order;
  }

  static List<OrderModel> getOrdersForUser(String userId) {
    return _orders.values.where((o) => o.userId == userId).toList()
      ..sort((a, b) => b.placedAt.compareTo(a.placedAt));
  }

  static OrderModel? getOrder(String id) => _orders.get(id);

  static Future<void> updateOrderStatus(String orderId, String status) async {
    final order = _orders.get(orderId);
    if (order != null) {
      order.status = status;
      await _orders.put(orderId, order);
    }
  }

  // ── Address Operations ────────────────────────────────────────────

  static Box<ShippingAddressModel> get _addresses =>
      Hive.box<ShippingAddressModel>(_addressesBox);

  static Future<void> saveAddress(ShippingAddressModel address) async {
    await _addresses.put(address.id, address);
  }

  static List<ShippingAddressModel> getAddressesForUser(String userId) {
    return _addresses.values
        .where((a) => a.id.startsWith(userId) || a.id.startsWith('addr_default'))
        .toList()
      ..sort((a, b) {
        if (a.isDefault) return -1;
        if (b.isDefault) return 1;
        return 0;
      });
  }

  static List<ShippingAddressModel> getAllAddresses() {
    return _addresses.values.toList()
      ..sort((a, b) {
        if (a.isDefault) return -1;
        if (b.isDefault) return 1;
        return 0;
      });
  }

  static Future<void> deleteAddress(String id) async {
    await _addresses.delete(id);
  }

  // ── Settings Operations ───────────────────────────────────────────

  static Box get _settings => Hive.box(_settingsBox);

  static Future<void> setDarkMode(bool value) async {
    await _settings.put('darkMode', value);
  }

  static bool getDarkMode() => _settings.get('darkMode', defaultValue: false);

  static Future<void> setCurrentUserId(String? id) async {
    if (id != null) {
      await _settings.put('currentUserId', id);
    } else {
      await _settings.delete('currentUserId');
    }
  }

  static String? getCurrentUserId() => _settings.get('currentUserId');

  // ── Clear Data ────────────────────────────────────────────────────

  static Future<void> clearAll() async {
    await _users.clear();
    await _orders.clear();
    await _addresses.clear();
    await _settings.clear();
  }
}
