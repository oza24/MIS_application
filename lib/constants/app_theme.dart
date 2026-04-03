import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF5C6BC0);
  static const Color primaryDark = Color(0xFF3F51B5);
  static const Color accentGold = Color(0xFFFFD700);
  static const Color accentAmber = Color(0xFFFFAB00);
  static const Color deepPurple = Color(0xFF7C4DFF);
  static const Color surfaceDark = Color(0xFF1A1A2E);
  static const Color surfaceCard = Color(0xFF16213E);
  static const Color surfaceLight = Color(0xFF0F3460);
  static const Color successGreen = Color(0xFF00E676);
  static const Color warningYellow = Color(0xFFFFD600);
  static const Color dangerRed = Color(0xFFFF5252);
  static const Color bronzeColor = Color(0xFFCD7F32);
  static const Color silverColor = Color(0xFFC0C0C0);
  static const Color goldColor = Color(0xFFFFD700);
  static const Color diamondColor = Color(0xFFB9F2FF);
  static const Color platinumColor = Color(0xFFE5E4E2);

  static final List<Color> primaryGradient = [
    const Color(0xFF667eea),
    const Color(0xFF764ba2),
  ];

  static final List<Color> goldGradient = [
    const Color(0xFFF7971E),
    const Color(0xFFFFD200),
  ];

  static final List<Color> purpleGradient = [
    const Color(0xFF7F00FF),
    const Color(0xFFE100FF),
  ];

  static final List<Color> greenGradient = [
    const Color(0xFF11998e),
    const Color(0xFF38ef7d),
  ];

  static final List<Color> redGradient = [
    const Color(0xFFf5576c),
    const Color(0xFFff6b6b),
  ];

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.dark(
        primary: primaryColor,
        secondary: accentGold,
        surface: surfaceDark,
        onSurface: Colors.white,
        error: dangerRed,
      ),
      scaffoldBackgroundColor: surfaceDark,
      textTheme: GoogleFonts.outfitTextTheme(
        ThemeData.dark().textTheme,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.outfit(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.outfit(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primaryColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surfaceCard,
        selectedItemColor: accentGold,
        unselectedItemColor: Colors.white54,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      drawerTheme: DrawerThemeData(
        backgroundColor: surfaceDark,
      ),
    );
  }
}
