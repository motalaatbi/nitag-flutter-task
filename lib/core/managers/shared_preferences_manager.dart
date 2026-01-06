import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';

class SharedPreferencesManager {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences get instance {
    if (_prefs == null) {
      throw Exception(
          'SharedPreferencesManager not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // Auth methods
  static Future<bool> setUserId(String userId) async {
    return instance.setString(AppConstants.keyUserId, userId);
  }

  static String? getUserId() {
    return instance.getString(AppConstants.keyUserId);
  }

  static Future<bool> setEmail(String email) async {
    return instance.setString(AppConstants.keyEmail, email);
  }

  static String? getEmail() {
    return instance.getString(AppConstants.keyEmail);
  }

  static Future<bool> setIsLoggedIn(bool isLoggedIn) async {
    return instance.setBool(AppConstants.keyIsLoggedIn, isLoggedIn);
  }

  static bool getIsLoggedIn() {
    return instance.getBool(AppConstants.keyIsLoggedIn) ?? false;
  }

  static Future<bool> removeUserId() async {
    return instance.remove(AppConstants.keyUserId);
  }

  static Future<bool> removeEmail() async {
    return instance.remove(AppConstants.keyEmail);
  }

  static Future<bool> clearAuthData() async {
    await removeUserId();
    await removeEmail();
    return setIsLoggedIn(false);
  }
}

