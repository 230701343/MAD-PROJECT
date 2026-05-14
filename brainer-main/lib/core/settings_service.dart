import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  // 🔊 SOUND
  static Future<void> saveSound(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('soundOn', value);
  }

  static Future<bool> getSound() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('soundOn') ?? true;
  }

  // 🎉 CONFETTI
  static Future<void> saveConfetti(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('confettiOn', value);
  }

  static Future<bool> getConfetti() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('confettiOn') ?? true;
  }

  // ⏱ QUIZ TIMER
  static Future<void> saveTimer(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('timerOn', value);
  }

  static Future<bool> getTimer() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('timerOn') ?? true;
  }

  // 🌙 DARK MODE
  static Future<void> saveDarkMode(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('darkMode', value);
  }

  static Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('darkMode') ?? false;
  }
}
