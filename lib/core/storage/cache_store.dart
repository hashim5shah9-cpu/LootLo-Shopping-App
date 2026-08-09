import 'package:hive/hive.dart';

class CacheStore {
  CacheStore._();

  static const _boxName = 'app_cache';

  static Box<dynamic>? _box;

  static Future<void> init() async {
    if (_box != null) return;
    _box = await Hive.openBox<dynamic>(_boxName);
  }

  static Future<void> put(String key, dynamic value) async {
    await _box?.put(key, value);
  }

  static dynamic get(String key) => _box?.get(key);

  static Future<void> remove(String key) async {
    await _box?.delete(key);
  }

  static Future<void> clear() async {
    await _box?.clear();
  }
}
