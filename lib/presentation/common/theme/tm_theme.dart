import "package:flutter/material.dart";

ThemeData getThemeData() => TMTheme.themeData;

class TMTheme {
  static ThemeData get themeData => ThemeData(
    brightness: Brightness.light,
    primaryColor: primaryLight,
    useMaterial3: false,
    scaffoldBackgroundColor: white,
    scrollbarTheme: const ScrollbarThemeData(
      crossAxisMargin: 4,
      radius: Radius.circular(4),
    ),
  );

  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color itemColor = Color(0xFFEEEEEE);
  static const Color primaryDark = Color(0xFF3C3C3C);
  static const Color primaryLight = Color(0xFFF9F9F9);
  static const Color forestGreen = Color(0xFF1C7430);
  static const Color backgroundColor = Color(0xFF2B3035);
}
