import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:chef_ai/core/constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  /// Picks the body text theme for the active locale: Inter for Latin,
  /// Cairo for Arabic so bilingual UI stays consistent.
  static TextTheme _bodyTextTheme(Brightness brightness, Locale locale) {
    final base = brightness == Brightness.dark
        ? ThemeData.dark().textTheme
        : ThemeData.light().textTheme;
    final themed = locale.languageCode == 'ar'
        ? GoogleFonts.cairoTextTheme(base)
        : GoogleFonts.interTextTheme(base);
    return themed.apply(
      bodyColor: brightness == Brightness.dark
          ? AppColors.textPrimary
          : AppColors.lightTextPrimary,
      displayColor: brightness == Brightness.dark
          ? AppColors.textPrimary
          : AppColors.lightTextPrimary,
      fontFamilyFallback: const [
        'Apple Color Emoji',
        'Noto Color Emoji',
        'Segoe UI Emoji',
      ],
    );
  }

  static TextStyle _buttonTextStyle(Locale locale) {
    return locale.languageCode == 'ar'
        ? GoogleFonts.cairo(fontSize: 16, fontWeight: FontWeight.w600)
        : GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600);
  }

  // ============================================
  // DARK THEME
  // ============================================
  static ThemeData darkTheme(Locale locale) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.foodAccent,
        secondary: AppColors.aiAccent,
        surface: AppColors.surface,
        error: AppColors.error,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.textPrimary,
        onError: Colors.white,
      ),
      textTheme: _bodyTextTheme(Brightness.dark, locale),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        foregroundColor: AppColors.textPrimary,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      inputDecorationTheme: _inputDecoration(
        fill: AppColors.surface,
        border: AppColors.border,
        focus: AppColors.aiAccent,
      ),
      elevatedButtonTheme: _elevatedButton(locale),
      outlinedButtonTheme: _outlinedButton(
        text: AppColors.textPrimary,
        border: AppColors.border,
        locale: locale,
      ),
      textButtonTheme: _textButton(),
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
    );
  }

  // ============================================
  // LIGHT THEME
  // ============================================
  static ThemeData lightTheme(Locale locale) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      colorScheme: const ColorScheme.light(
        primary: AppColors.foodAccentDeep,
        secondary: AppColors.aiAccentDeep,
        surface: AppColors.lightSurface,
        error: AppColors.error,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: AppColors.lightTextPrimary,
        onError: Colors.white,
      ),
      textTheme: _bodyTextTheme(Brightness.light, locale),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        foregroundColor: AppColors.lightTextPrimary,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.dark,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.lightSurface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      inputDecorationTheme: _inputDecoration(
        fill: AppColors.lightSurface,
        border: AppColors.lightBorder,
        focus: AppColors.aiAccentDeep,
      ),
      elevatedButtonTheme: _elevatedButton(locale, light: true),
      outlinedButtonTheme: _outlinedButton(
        text: AppColors.lightTextPrimary,
        border: AppColors.lightBorder,
        locale: locale,
      ),
      textButtonTheme: _textButton(),
      dividerTheme: const DividerThemeData(
        color: AppColors.lightBorder,
        thickness: 1,
        space: 1,
      ),
      iconTheme: const IconThemeData(color: AppColors.lightTextPrimary),
    );
  }

  // ============================================
  // SHARED HELPERS
  // ============================================
  static InputDecorationTheme _inputDecoration({
    required Color fill,
    required Color border,
    required Color focus,
  }) {
    return InputDecorationTheme(
      filled: true,
      fillColor: fill,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: focus, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.error),
      ),
    );
  }

  static ElevatedButtonThemeData _elevatedButton(
    Locale locale, {
    bool light = false,
  }) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor:
            light ? AppColors.foodAccentDeep : AppColors.foodAccent,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 54),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: _buttonTextStyle(locale),
      ),
    );
  }

  static OutlinedButtonThemeData _outlinedButton({
    required Color text,
    required Color border,
    required Locale locale,
  }) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: text,
        minimumSize: const Size(double.infinity, 54),
        side: BorderSide(color: border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        textStyle: _buttonTextStyle(locale),
      ),
    );
  }

  static TextButtonThemeData _textButton() {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.foodAccent,
        textStyle: GoogleFonts.inter(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
