import 'package:flutter/material.dart';

abstract final class MusifyyColors {
  static const background = Color(0xFF0E0E0E);
  static const surface = Color(0xFF1C1B1B);
  static const surfaceHigh = Color(0xFF2A2A2A);
  static const primary = Color(0xFF9D00FF);
  static const primarySoft = Color(0xFFDFB7FF);
  static const cyan = Color(0xFF00EEFC);
  static const magenta = Color(0xFFC400A2);
  static const text = Color(0xFFE5E2E1);
  static const textMuted = Color(0xFFD1C1D9);
}

ThemeData buildMusifyyTheme(Brightness brightness) {
  final dark = brightness == Brightness.dark;
  final scheme = ColorScheme.fromSeed(
    seedColor: MusifyyColors.primary,
    brightness: brightness,
    primary: dark ? MusifyyColors.primarySoft : MusifyyColors.primary,
    secondary: dark ? MusifyyColors.cyan : const Color(0xFF00686F),
    tertiary: dark ? const Color(0xFFFFADE1) : MusifyyColors.magenta,
    surface: dark ? MusifyyColors.surface : const Color(0xFFF8F5FA),
  );
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: dark
        ? MusifyyColors.background
        : const Color(0xFFF7F3F8),
    fontFamily: 'Inter',
  );
  return base.copyWith(
    textTheme: base.textTheme.copyWith(
      headlineLarge: base.textTheme.headlineLarge?.copyWith(
        fontWeight: FontWeight.w800,
        letterSpacing: -1.1,
      ),
      headlineMedium: base.textTheme.headlineMedium?.copyWith(
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
      ),
      titleLarge: base.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
      ),
      labelLarge: base.textTheme.labelLarge?.copyWith(
        fontWeight: FontWeight.w700,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: dark ? Colors.white.withValues(alpha: 0.055) : Colors.white,
      contentPadding: const EdgeInsets.all(16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: scheme.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: scheme.secondary, width: 1.4),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: scheme.error),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      shape: const StadiumBorder(),
      side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.7)),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 72,
      elevation: 0,
      backgroundColor: dark ? const Color(0xF21A1919) : const Color(0xF2FFFFFF),
      indicatorColor: scheme.primary.withValues(alpha: 0.18),
      labelTextStyle: WidgetStatePropertyAll(
        base.textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    ),
  );
}
