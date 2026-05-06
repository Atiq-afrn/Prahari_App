import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Auth specific
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyUserId = 'userId';
  static const String _keyAadhaar = 'aadhaar';

  static bool get isLoggedIn => _prefs?.getBool(_keyIsLoggedIn) ?? false;
  
  static Future<void> setLoggedIn(bool value) async {
    await _prefs?.setBool(_keyIsLoggedIn, value);
  }

  static String? get userId => _prefs?.getString(_keyUserId);
  
  static Future<void> setUserId(String value) async {
    await _prefs?.setString(_keyUserId, value);
  }
  
  static String? get aadhaar => _prefs?.getString(_keyAadhaar);
  
  static Future<void> setAadhaar(String value) async {
    await _prefs?.setString(_keyAadhaar, value);
  }

  static Future<void> clearAll() async {
    await _prefs?.clear();
  }
}
