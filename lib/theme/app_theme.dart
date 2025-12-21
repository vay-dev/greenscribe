import 'package:flutter/material.dart';

class AppTheme {
  // Teal primary color
  static const tealPrimary = Color(0xFF009688); // Material Teal 500
  static const tealAccent = Color(0xFF80CBC4); // Lighter teal

  // Light theme
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: tealPrimary,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: tealPrimary,
      foregroundColor: Colors.white,
    ),
    colorScheme: ColorScheme.light(
      primary: tealPrimary,
      secondary: tealAccent,
      surface: Colors.white,
      onPrimary: Colors.white,
      onSurface: Colors.black87,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black54),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: tealPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );

  // Dark theme
  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: tealPrimary,
    scaffoldBackgroundColor: const Color(0xFF121212),
    appBarTheme: const AppBarTheme(
      backgroundColor: tealPrimary,
      foregroundColor: Colors.white,
    ),
    colorScheme: ColorScheme.dark(
      primary: tealPrimary,
      secondary: tealAccent,
      surface: const Color(0xFF1E1E1E),
      onPrimary: Colors.white,
      onSurface: Colors.white70,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white70),
      bodyMedium: TextStyle(color: Colors.white54),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: tealPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
