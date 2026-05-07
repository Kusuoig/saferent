import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'saferent_colors.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final colors = SafeRentColors.light();
    const seedColor = Color(0xFF400F0F);

    final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme();
    final displayFont = GoogleFonts.playfairDisplay();

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: seedColor,
        primary: colors.primary,
        surface: colors.surface,
        error: colors.error,
      ),
      extensions: [colors],
      scaffoldBackgroundColor: colors.surface,
      textTheme: baseTextTheme.copyWith(
        displayLarge: displayFont.copyWith(color: colors.primary),
        displayMedium: displayFont.copyWith(color: colors.primary),
        displaySmall: displayFont.copyWith(color: colors.primary),
        headlineLarge: displayFont.copyWith(color: colors.primary),
        headlineMedium: displayFont.copyWith(color: colors.primary),
        headlineSmall: displayFont.copyWith(color: colors.primary),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: colors.primary),
        titleTextStyle: displayFont.copyWith(
          color: colors.primary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(color: colors.primary),
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colors.rose300),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: colors.error),
        ),
        floatingLabelStyle: TextStyle(color: colors.darkMaroon),
        filled: true,
        fillColor: colors.surfaceLight,
      ),
      cardTheme: CardThemeData(
        color: colors.rose100,
        elevation: 2,
        shadowColor: colors.primary.withValues(alpha: 0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
