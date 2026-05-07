import 'package:flutter/material.dart';

class SafeRentColors extends ThemeExtension<SafeRentColors> {
  final Color rose100;
  final Color rose200;
  final Color rose300;
  final Color rose400;
  final Color rose500;
  final Color rose600;
  final Color rose700;
  final Color rose800;
  final Color rose900;
  final Color rose950;
  final Color darkMaroon;

  final Color primary;
  final Color primaryLight;
  final Color surface;
  final Color surfaceLight;
  final Color textMuted;
  final Color divider;
  final Color cardBg;
  final Color success;
  final Color error;

  const SafeRentColors({
    required this.rose100,
    required this.rose200,
    required this.rose300,
    required this.rose400,
    required this.rose500,
    required this.rose600,
    required this.rose700,
    required this.rose800,
    required this.rose900,
    required this.rose950,
    required this.darkMaroon,
    required this.primary,
    required this.primaryLight,
    required this.surface,
    required this.surfaceLight,
    required this.textMuted,
    required this.divider,
    required this.cardBg,
    required this.success,
    required this.error,
  });

  factory SafeRentColors.light() {
    return const SafeRentColors(
      rose100: Color(0xFFFDF3F3),
      rose200: Color(0xFFFCE4E4),
      rose300: Color(0xFFFACECE),
      rose400: Color(0xFFF5ACAC),
      rose500: Color(0xFFED7C7C),
      rose600: Color(0xFFE15252),
      rose700: Color(0xFFCD3535),
      rose800: Color(0xFFAC2929),
      rose900: Color(0xFF8E2626),
      rose950: Color(0xFF772525),
      darkMaroon: Color(0xFF400F0F),

      primary: Color(0xFF400F0F),
      primaryLight: Color(0xFFFACECE),
      surface: Color(0xFFFDF3F3),
      surfaceLight: Color(0xFFFFFFFF),
      textMuted: Color(0xFF8E2626),
      divider: Color(0xFFFCE4E4),
      cardBg: Color(0xFFFDF3F3),
      success: Color(0xFF2E7D32),
      error: Color(0xFFCD3535),
    );
  }

  @override
  ThemeExtension<SafeRentColors> copyWith({
    Color? rose100,
    Color? rose200,
    Color? rose300,
    Color? rose400,
    Color? rose500,
    Color? rose600,
    Color? rose700,
    Color? rose800,
    Color? rose900,
    Color? rose950,
    Color? darkMaroon,
    Color? primary,
    Color? primaryLight,
    Color? surface,
    Color? surfaceLight,
    Color? textMuted,
    Color? divider,
    Color? cardBg,
    Color? success,
    Color? error,
  }) {
    return SafeRentColors(
      rose100: rose100 ?? this.rose100,
      rose200: rose200 ?? this.rose200,
      rose300: rose300 ?? this.rose300,
      rose400: rose400 ?? this.rose400,
      rose500: rose500 ?? this.rose500,
      rose600: rose600 ?? this.rose600,
      rose700: rose700 ?? this.rose700,
      rose800: rose800 ?? this.rose800,
      rose900: rose900 ?? this.rose900,
      rose950: rose950 ?? this.rose950,
      darkMaroon: darkMaroon ?? this.darkMaroon,
      primary: primary ?? this.primary,
      primaryLight: primaryLight ?? this.primaryLight,
      surface: surface ?? this.surface,
      surfaceLight: surfaceLight ?? this.surfaceLight,
      textMuted: textMuted ?? this.textMuted,
      divider: divider ?? this.divider,
      cardBg: cardBg ?? this.cardBg,
      success: success ?? this.success,
      error: error ?? this.error,
    );
  }

  @override
  ThemeExtension<SafeRentColors> lerp(
    covariant ThemeExtension<SafeRentColors>? other,
    double t,
  ) {
    if (other is! SafeRentColors) return this;
    return SafeRentColors(
      rose100: Color.lerp(rose100, other.rose100, t)!,
      rose200: Color.lerp(rose200, other.rose200, t)!,
      rose300: Color.lerp(rose300, other.rose300, t)!,
      rose400: Color.lerp(rose400, other.rose400, t)!,
      rose500: Color.lerp(rose500, other.rose500, t)!,
      rose600: Color.lerp(rose600, other.rose600, t)!,
      rose700: Color.lerp(rose700, other.rose700, t)!,
      rose800: Color.lerp(rose800, other.rose800, t)!,
      rose900: Color.lerp(rose900, other.rose900, t)!,
      rose950: Color.lerp(rose950, other.rose950, t)!,
      darkMaroon: Color.lerp(darkMaroon, other.darkMaroon, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceLight: Color.lerp(surfaceLight, other.surfaceLight, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
    );
  }
}
