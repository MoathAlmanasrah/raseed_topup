import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData light({required bool arabic}) => _build(
    brightness: Brightness.light,
    arabic: arabic,
    background: AppColors.lightBg,
    surface: AppColors.lightSurface,
    card: AppColors.lightCard,
    muted: AppColors.lightMuted,
    line: AppColors.lightLine,
    primary: AppColors.emerald,
    onPrimary: Colors.white,
    ink: AppColors.ink,
  );

  static ThemeData dark({required bool arabic}) => _build(
    brightness: Brightness.dark,
    arabic: arabic,
    background: AppColors.darkBg,
    surface: AppColors.darkSurface,
    card: AppColors.darkCard,
    muted: AppColors.darkMuted,
    line: AppColors.darkLine,
    primary: AppColors.mint,
    onPrimary: AppColors.ink,
    ink: const Color(0xFFF4F7F5),
  );

  static ThemeData _build({
    required Brightness brightness,
    required bool arabic,
    required Color background,
    required Color surface,
    required Color card,
    required Color muted,
    required Color line,
    required Color primary,
    required Color onPrimary,
    required Color ink,
  }) {
    final display = arabic
        ? GoogleFonts.cairoTextTheme()
        : GoogleFonts.frauncesTextTheme();
    final body = arabic
        ? GoogleFonts.cairoTextTheme()
        : GoogleFonts.outfitTextTheme();
    final textTheme = body.copyWith(
      displayLarge: display.displayLarge?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
        letterSpacing: arabic ? 0 : -1.4,
      ),
      displayMedium: display.displayMedium?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
        letterSpacing: arabic ? 0 : -1.1,
      ),
      displaySmall: display.displaySmall?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
      ),
      headlineLarge: display.headlineLarge?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
        letterSpacing: arabic ? 0 : -0.8,
      ),
      headlineMedium: display.headlineMedium?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: display.headlineSmall?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: body.titleLarge?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: body.titleMedium?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
      ),
      titleSmall: body.titleSmall?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: body.bodyLarge?.copyWith(color: ink, height: 1.4),
      bodyMedium: body.bodyMedium?.copyWith(color: ink, height: 1.4),
      bodySmall: body.bodySmall?.copyWith(color: muted, height: 1.35),
      labelLarge: body.labelLarge?.copyWith(
        color: ink,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    );

    final scheme = ColorScheme(
      brightness: brightness,
      primary: primary,
      onPrimary: onPrimary,
      secondary: AppColors.gold,
      onSecondary: AppColors.ink,
      error: AppColors.danger,
      onError: Colors.white,
      surface: surface,
      onSurface: ink,
    );

    final cairoFamily = GoogleFonts.cairo().fontFamily;
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      fontFamily: arabic ? cairoFamily : GoogleFonts.outfit().fontFamily,
      fontFamilyFallback: cairoFamily == null ? null : [cairoFamily],
      textTheme: textTheme,
      dividerColor: line,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: brightness == Brightness.dark
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        hintStyle: textTheme.bodyMedium?.copyWith(color: muted),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: primary, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.danger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: AppColors.danger, width: 1.4),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: textTheme.bodyMedium?.copyWith(color: background),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }
}
