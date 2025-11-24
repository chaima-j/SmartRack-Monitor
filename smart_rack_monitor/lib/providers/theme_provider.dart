import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  static const String _themeKey = 'app_theme';

  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadTheme();
  }

  // تحميل الوضع من الذاكرة
  Future<void> _loadTheme() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedTheme = prefs.getString(_themeKey);

      if (savedTheme != null) {
        _themeMode = ThemeMode.values.firstWhere(
          (e) => e.toString() == savedTheme,
          orElse: () => ThemeMode.system,
        );
        notifyListeners();
      }
    } catch (e) {
      // في حالة الخطأ، نستخدم الوضع الافتراضي
      _themeMode = ThemeMode.system;
    }
  }

  // تغيير الوضع
  Future<void> toggleTheme(bool isDark) async {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();

    // حفظ الإعدادات
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, _themeMode.toString());
    } catch (e) {
      print('Error saving theme: $e');
    }
  }

  // تعيين الوضع حسب النظام
  Future<void> setSystemTheme() async {
    _themeMode = ThemeMode.system;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_themeKey, _themeMode.toString());
    } catch (e) {
      print('Error saving theme: $e');
    }
  }

  // الحصول على القيمة الحالية للوضع الداكن
  bool get isDarkMode {
    if (_themeMode == ThemeMode.system) {
      final platformBrightness =
          WidgetsBinding.instance.window.platformBrightness;
      return platformBrightness == Brightness.dark;
    }
    return _themeMode == ThemeMode.dark;
  }
}
