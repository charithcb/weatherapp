import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFEFEFF4),
    colorScheme: const ColorScheme.light(
      primary: Color(0xFF007AFF),     // iOS blue
      secondary: Color(0xFF5AC8FA),   // iOS teal
    ),
    fontFamily: "SF Pro Display",
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.black,
      centerTitle: true,
    ),
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF000000),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF0A84FF),     // iOS light blue
      secondary: Color(0xFF64D2FF),
    ),
    fontFamily: "SF Pro Display",
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
}
