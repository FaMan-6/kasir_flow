import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // 🌞 LIGHT THEME
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF005E9F),
      onPrimary: Colors.white,
      primaryContainer: Color(0xFF44A5FF),
      onPrimaryContainer: Colors.white,
      secondary: Color(0xFFBBDEFB),
      onSecondary: Color(0xFF2E5068),
      tertiary: Color(0xFFD797FF),
      onTertiary: Colors.white,
      surface: Color(0xFFF6F6F6),
      onSurface: Color(0xFF2D2F2F),
      surfaceContainerLow: Color(0xFFF0F1F1),
      surfaceContainerLowest: Color(0xFFFFFFFF),
      outline: Color(0xFFACADAD),
      error: Colors.red,
      onError: Colors.white,
    ),

    scaffoldBackgroundColor: const Color(0xFFF6F6F6),

    // 🔤 TEXT THEME (Google Fonts)
    textTheme: GoogleFonts.manropeTextTheme().copyWith(
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.bold,
        color: const Color(0xFF2D2F2F),
      ),
      bodyMedium: GoogleFonts.manrope(color: const Color(0xFF2D2F2F)),
      labelMedium: GoogleFonts.manrope(color: const Color(0xFF5A5C5C)),
    ),

    cardTheme: CardThemeData(
      color: const Color(0xFFFFFFFF),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
        backgroundColor: const Color(0xFF005E9F),
        foregroundColor: Colors.white,
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFDBDDDD),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0x33005E9F), width: 2),
      ),
    ),
  );

  // 🌙 DARK THEME
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: const ColorScheme(
      brightness: Brightness.dark,
      primary: Color(0xFF9ECAFF),
      onPrimary: Colors.black,
      primaryContainer: Color(0xFF2196F3),
      onPrimaryContainer: Colors.white,
      secondary: Color(0xFF2A2A2A),
      onSecondary: Color(0xFFE5E2E1),
      tertiary: Color(0xFFFFB77B),
      onTertiary: Colors.black,
      surface: Color(0xFF131313),
      onSurface: Color(0xFFE5E2E1),
      surfaceContainer: Color(0xFF201F1F),
      surfaceContainerLow: Color(0xFF201F1F),
      surfaceContainerHigh: Color(0xFF2A2A2A),
      surfaceContainerLowest: Color(0xFF0E0E0E),
      outline: Color(0xFF404752),
      error: Colors.red,
      onError: Colors.white,
    ),

    scaffoldBackgroundColor: const Color(0xFF131313),

    // 🔤 TEXT THEME (Google Fonts)
    textTheme: GoogleFonts.manropeTextTheme().copyWith(
      headlineLarge: GoogleFonts.plusJakartaSans(
        fontWeight: FontWeight.bold,
        color: const Color(0xFFE5E2E1),
      ),
      bodyMedium: GoogleFonts.manrope(color: const Color(0xFFE5E2E1)),
      labelMedium: GoogleFonts.manrope(color: const Color(0xFFB0B0B0)),
    ),

    cardTheme: CardThemeData(
      color: const Color(0xFF2A2A2A),
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF0E0E0E),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0x339ECAFF), width: 2),
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        backgroundColor: const Color(0xFF2196F3),
        foregroundColor: Colors.white,
      ),
    ),
  );
}
