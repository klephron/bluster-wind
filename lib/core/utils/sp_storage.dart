import 'package:bluster_mobile/core/utils/token_type.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesStorage {
  static SharedPreferences? prefs;
  static Future init() async {
    prefs = await SharedPreferences.getInstance();
  }
  SharedPreferencesStorage();

  String? getToken(TokenType tokenType) {
    return prefs?.getString(tokenType.name);
  }

  void setToken(String token, TokenType tokenType) {
    prefs?.setString(tokenType.name, token);
  }

  void removeToken(TokenType tokenType) {
    prefs?.remove(tokenType.name);
  }

  void clearStorage() {
    prefs?.clear();
  }
}

final spStorage = SharedPreferencesStorage();
