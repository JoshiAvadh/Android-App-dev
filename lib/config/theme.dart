//theme.dart

import 'package:flutter/material.dart';

class AppTheme {

  static const Color primaryBlue = Color(0xFF005587); // Deep, professional medical blue
  static const Color secondaryBlue = Color(0xFF2196F3); // Brighter accent blue
  static const Color accentGreen = Color(0xFF4CAF50); // Healthcare/wellness green
  static const Color neutralGray = Color(0xFF607D8B); // Professional neutral gray
  static const Color textDark = Color(0xFF333333); // Deep charcoal for readability

  // Functional colors
  static const Color backgroundColor = Color(0xFFF5F7FA); // Clean, soft background
  static const Color surfaceColor = Colors.white;
  static const Color successGreen = Color(0xFF2E7D32);
  static const Color warningOrange = Color(0xFFF57C00);
  static const Color errorRed = Color(0xFFD32F2F);

  static MaterialColor createMaterialColor(Color color) {
    List<double> strengths = <double>[.05, .1, .2, .3, .4, .5, .6, .7, .8, .9];
    Map<int, Color> swatch = {};
    final int r = color.red, g = color.green, b = color.blue;

    for (final double strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }

  static ThemeData get theme => ThemeData(
    // Base theme settings
    primarySwatch: createMaterialColor(primaryBlue),
    scaffoldBackgroundColor: backgroundColor,

    // AppBar theme
    appBarTheme: AppBarTheme(
      backgroundColor: surfaceColor,
      foregroundColor: primaryBlue,
      elevation: 1,
      centerTitle: true,
      iconTheme: IconThemeData(color: primaryBlue),
      titleTextStyle: TextStyle(
        color: textDark,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    ),

    // Button themes
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8), // More professional, less rounded
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 14,
        ),
        elevation: 2,
      ),
    ),

    // Text themes
    textTheme: TextTheme(
      headlineLarge: TextStyle(
        color: textDark,
        fontWeight: FontWeight.bold,
        fontSize: 28,
        letterSpacing: 0.5,
      ),
      headlineMedium: TextStyle(
        color: primaryBlue,
        fontWeight: FontWeight.w600,
        fontSize: 24,
        letterSpacing: 0.5,
      ),
      titleLarge: TextStyle(
        color: textDark,
        fontWeight: FontWeight.w600,
        fontSize: 20,
        letterSpacing: 0.5,
      ),
      bodyLarge: TextStyle(
        color: textDark,
        fontSize: 16,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        color: textDark,
        fontSize: 14,
        height: 1.5,
      ),
    ),

    // Card theme
    cardTheme: CardTheme(
      color: surfaceColor,
      elevation: 3,
      shadowColor: neutralGray.withOpacity(0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: neutralGray.withOpacity(0.1),
          width: 1,
        ),
      ),
    ),

    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: primaryBlue.withOpacity(0.05),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: neutralGray.withOpacity(0.2), width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: neutralGray.withOpacity(0.2), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: primaryBlue, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: errorRed, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      hintStyle: TextStyle(
        color: textDark.withOpacity(0.5),
      ),
    ),

    // Floating Action Button theme
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: primaryBlue,
      foregroundColor: Colors.white,
      elevation: 4,
    ),

    // Bottom Navigation Bar theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: surfaceColor,
      selectedItemColor: primaryBlue,
      unselectedItemColor: neutralGray,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),
  );
}