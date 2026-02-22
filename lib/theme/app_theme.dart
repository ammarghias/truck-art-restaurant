import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Pakistani Truck Art inspired colors - lighter palette with white base
  static const Color primaryRed = Color(0xFFE63946);
  static const Color accentBlue = Color(0xFF457B9D);
  static const Color accentYellow = Color(0xFFF4A261);
  static const Color accentGreen = Color(0xFF2A9D8F);
  static const Color deepRed = Color(0xFFD62828);
  static const Color lightCream = Color(0xFFFFFBF5);
  static const Color darkText = Color(0xFF1D3557);
  static const Color lightGray = Color(0xFFF8F9FA);
  
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: Colors.white,
    primaryColor: primaryRed,
    colorScheme: ColorScheme.light(
      primary: primaryRed,
      secondary: accentBlue,
      surface: Colors.white,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: darkText,
    ),
    textTheme: TextTheme(
      displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 72,
        fontWeight: FontWeight.w700,
        color: darkText,
        letterSpacing: -1.5,
      ),
      displayMedium: GoogleFonts.playfairDisplay(
        fontSize: 56,
        fontWeight: FontWeight.w600,
        color: darkText,
        letterSpacing: -0.5,
      ),
      displaySmall: GoogleFonts.playfairDisplay(
        fontSize: 42,
        fontWeight: FontWeight.w600,
        color: darkText,
      ),
      headlineLarge: GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: darkText,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.w500,
        color: darkText,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        color: darkText,
        height: 1.8,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: darkText,
        height: 1.6,
      ),
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
        color: darkText,
      ),
    ),
  );
}
