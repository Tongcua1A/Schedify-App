import 'package:flutter/material.dart';

class AppTheme {
  // Primary brand color
  static const Color primaryColor = Color(0xFF1E88E5); // Blue
  static const Color secondaryColor = Color(0xFF90CAF9); // Light Blue
  static const Color backgroundColor = Colors.white;
  static const Color textColor = Colors.black87;
  static const Color subTextColor = Colors.black54;

  // App-wide theme
  static ThemeData get lightTheme {
    return ThemeData(
      primaryColor: primaryColor,
      scaffoldBackgroundColor: backgroundColor,
      colorScheme: ColorScheme.fromSwatch().copyWith(
        primary: primaryColor,
        secondary: secondaryColor,
      ),
      textTheme: TextTheme(
        displayLarge: TextStyle(
            fontSize: 42, fontWeight: FontWeight.bold, color: textColor),
        displayMedium: TextStyle(
            fontSize: 36, fontWeight: FontWeight.bold, color: textColor),
        bodyLarge: TextStyle(fontSize: 16, color: subTextColor),
        bodyMedium: TextStyle(fontSize: 18, color: subTextColor),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: primaryColor,
    foregroundColor: Colors.white, // ✅ THIS FIXES IT
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(30),
    ),
    padding: const EdgeInsets.symmetric(
      vertical: 16,
      horizontal: 60,
    ),
    textStyle: const TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
    ),
  ),
),

      
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade100,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        labelStyle: TextStyle(color: textColor),
      ),
    );
  }
}
