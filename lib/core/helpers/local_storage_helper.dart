import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageHelper {
  LocalStorageHelper._();

  static const String _tokenKey = 'auth_access_token';

  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveToken(String token) {
    return _prefs.setString(_tokenKey, token);
  }

  static String? getToken() => _prefs.getString(_tokenKey);

  static Future<void> clearToken() {
    return _prefs.remove(_tokenKey);
  }

  static Future<void> setString(String key, String value) {
    return _prefs.setString(key, value);
  }

  static String? getString(String key) => _prefs.getString(key);

  static Future<void> setBool(String key, bool value) {
    return _prefs.setBool(key, value);
  }

  static bool? getBool(String key) => _prefs.getBool(key);

  static Future<void> remove(String key) => _prefs.remove(key);
}
