import 'package:shared_preferences/shared_preferences.dart';

class SessionStore {
  SessionStore._();

  static const _kToken = 'auth_token';
  static const _kUser = 'user_json';
  static const _kDarkMode = 'dark_mode';

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static String? get authToken => _prefs.getString(_kToken);

  static String? get userJson => _prefs.getString(_kUser);

  static bool get isDarkMode => _prefs.getBool(_kDarkMode) ?? false;

  static Future<void> saveSession({required String token, String? userJson}) async {
    await _prefs.setString(_kToken, token);
    if (userJson != null) {
      await _prefs.setString(_kUser, userJson);
    }
  }

  static Future<void> setDarkMode(bool value) => _prefs.setBool(_kDarkMode, value);

  static Future<void> clearSession() async {
    await _prefs.remove(_kToken);
    await _prefs.remove(_kUser);
  }
}
