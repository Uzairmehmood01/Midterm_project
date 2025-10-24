import 'package:flutter/material.dart';

class AppTheme {
  static final Color primaryColor = Color(0xFFFFC0CB); // Baby pink
  static final Color accentColor = Colors.black87; // Light black

  static final ThemeData lightTheme = ThemeData(
    primaryColor: primaryColor,
    colorScheme: ColorScheme.light(
      primary: primaryColor,
      secondary: accentColor,
    ),
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: AppBarTheme(
      backgroundColor: primaryColor,
      foregroundColor: accentColor,
    ),
    textTheme: TextTheme(
      titleLarge: TextStyle(color: accentColor),
      bodyMedium: TextStyle(color: accentColor),
    ),
  );
}
