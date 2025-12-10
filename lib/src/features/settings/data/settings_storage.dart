import 'package:shared_preferences/shared_preferences.dart';

class SettingsStorage {
  static const String themeModeKey = "theme_mode";
  static const String unitKey = "unit";

  // Theme: "light" / "dark" / "system"
  static Future<void> saveTheme(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(themeModeKey, value);
  }

  static Future<String> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(themeModeKey) ?? "system";
  }

  // Unit: "metric" / "imperial"
  static Future<void> saveUnit(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(unitKey, value);
  }

  static Future<String> loadUnit() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(unitKey) ?? "metric";
  }
}
