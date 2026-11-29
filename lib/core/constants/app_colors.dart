import 'package:flutter/material.dart';

/// ChefAI design tokens — "warm cookbook" identity.
///
/// Direction: editorial cooking apps use cream paper surfaces, a paprika
/// action color, an olive success color and a warm honey accent instead of
/// cold blue-grays and cyan. See docs/DESIGN_SYSTEM.md for the research.
class AppColors {
  AppColors._();

  // ============================================
  // DARK THEME — warm charcoal
  // ============================================
  static const Color background = Color(0xFF171210);
  static const Color surface = Color(0xFF211A16);
  static const Color elevatedSurface = Color(0xFF2C231D);
  static const Color border = Color(0xFF3D322B);
  static const Color textPrimary = Color(0xFFF6EFE7);
  static const Color textSecondary = Color(0xFFB9AA9B);
  static const Color textDisabled = Color(0xFF6B5D50);

  // ============================================
  // LIGHT THEME — cream paper
  // ============================================
  static const Color lightBackground = Color(0xFFFBF5EC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightElevatedSurface = Color(0xFFF4EBDD);
  static const Color lightBorder = Color(0xFFE8DCC9);
  static const Color lightTextPrimary = Color(0xFF211812);
  static const Color lightTextSecondary = Color(0xFF6E5F50);
  static const Color lightTextDisabled = Color(0xFFC9BCA8);

  // ============================================
  // ACCENTS
  // ============================================
  /// Paprika — primary action color (buttons, active states, bookmarks).
  static const Color foodAccent = Color(0xFFE8633A);

  /// Deeper paprika for emphasis on the cream light theme.
  static const Color foodAccentDeep = Color(0xFFC2410C);

  /// Honey — AI accent. Replaces the old cyan, which fought the palette.
  static const Color aiAccent = Color(0xFFF2A93B);

  /// Deeper honey for AI accents on the cream light theme.
  static const Color aiAccentDeep = Color(0xFFB45309);

  /// Saffron — secondary warm highlight (badges, ratings).
  static const Color warmAccent = Color(0xFFF0C04E);

  /// Olive — success / fresh / saved states.
  static const Color success = Color(0xFF84A93D);

  /// Deeper olive for the light theme.
  static const Color successDeep = Color(0xFF5F7A1F);

  static const Color error = Color(0xFFE5484D);
}
