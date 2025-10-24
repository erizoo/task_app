import 'package:flutter/material.dart';

/// Provider for managing theme mode state.
///
/// Allows users to toggle between light and dark themes.
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;

  /// Returns the current theme mode.
  ThemeMode get themeMode => _themeMode;

  /// Returns true if dark mode is active.
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  /// Sets the theme mode to the given value.
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  /// Toggles between light and dark theme modes.
  void toggleTheme() {
    if (_themeMode == ThemeMode.light) {
      _themeMode = ThemeMode.dark;
    } else if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.light;
    } else {
      _themeMode = ThemeMode.light;
    }
    notifyListeners();
  }
}

