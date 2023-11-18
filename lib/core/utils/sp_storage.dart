import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesStorage {
  final String tokenKey = "token";
  static SharedPreferences? prefs;
  static Future init() async {
    prefs = await SharedPreferences.getInstance();
  }
  SharedPreferencesStorage() {
    init();
  }

  String? getToken() {
    return prefs?.getString(tokenKey);
  }

  void setToken(String token) {
    prefs?.setString(tokenKey, token);
  }

  void removeToken() {
    prefs?.remove(tokenKey);
  }

  void clearStorage() {
    prefs?.clear();
  }
}

final spStorage = SharedPreferencesStorage();
