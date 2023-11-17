import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesStorage {

  final String tokenKey = "token";
  Future<String?> getToken() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    return preferences.getString(tokenKey);
  }

  Future<void> setToken(String token) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString(tokenKey, token);
  }

  Future<void> removeToken() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.remove(tokenKey);
  }

  Future<void> clearStorage() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.clear();
  }
}

final spStorage = SharedPreferencesStorage();