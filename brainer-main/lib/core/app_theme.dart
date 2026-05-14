import 'package:flutter/material.dart';
import 'settings_service.dart';

class AppTheme {
  static final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(false);

  static Future<void> loadTheme() async {
    bool dark = await SettingsService.getDarkMode();
    isDarkMode.value = dark;
  }

  static Future<void> toggleTheme(bool value) async {
    isDarkMode.value = value;
    await SettingsService.saveDarkMode(value);
  }
}
