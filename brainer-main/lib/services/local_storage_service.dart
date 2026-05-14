import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static late SharedPreferences _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveUser(String password) async {
    await _prefs.setBool('isLoggedIn', true);
  }

  static bool isUserLoggedIn() {
    return _prefs.getBool('isLoggedIn') ?? false;
  }

  static Future<void> logout() async {
    await _prefs.setBool('isLoggedIn', false);
  }
}
