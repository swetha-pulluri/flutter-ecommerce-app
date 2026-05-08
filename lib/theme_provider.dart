import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    loadTheme();
  }

  // 🌙 TOGGLE THEME
  void toggleTheme(bool value) {
    _isDarkMode = value;

    saveTheme();

    notifyListeners();
  }

  // 💾 SAVE THEME
  Future<void> saveTheme() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("dark_mode", _isDarkMode);
  }

  // 📂 LOAD THEME
  Future<void> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();

    _isDarkMode = prefs.getBool("dark_mode") ?? false;

    notifyListeners();
  }
}
