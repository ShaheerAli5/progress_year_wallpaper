import 'package:shared_preferences/shared_preferences.dart';

class SettingsService {
  static const String dotShapeKey = 'dotShape';
  static const String themeKey = 'theme';

  static Future<void> saveDotShape(String shape) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(dotShapeKey, shape);
  }

  static Future<String> getDotShape() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(dotShapeKey) ?? 'circle';
  }

  static Future<void> saveTheme(String theme) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(themeKey, theme);
  }

  static Future<String> getTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(themeKey) ?? 'dark';
  }
}
