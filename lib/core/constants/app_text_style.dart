import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// App text styles.
///
/// Display sizes use DM Serif Display for the editorial cookbook wordmark
/// feel; body and headings use Inter. Arabic glyphs fall back to Cairo.
class AppTextStyles {
  AppTextStyles._();

  /// Arabic fallback for styles whose base family has no Arabic glyphs.
  static const List<String> _arabicFallback = ['Cairo'];

  // Display — DM Serif Display ships a single 400 weight, so these stay
  // at 400 (a synthesized fake bold reads as slop and smears the serifs).
  static TextStyle displayLarge = GoogleFonts.dmSerifDisplay(
    fontSize: 32,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.25,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  static TextStyle displayMedium = GoogleFonts.dmSerifDisplay(
    fontSize: 28,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.28,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  // Headings
  static TextStyle headingLarge = GoogleFonts.inter(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  static TextStyle headingMedium = GoogleFonts.inter(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  ).copyWith(fontFamilyFallback: _arabicFallback);
  static TextStyle headingBold = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  ).copyWith(fontFamilyFallback: _arabicFallback);
  static TextStyle headingSmall = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.3,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  // Body
  static TextStyle bodyLarge = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.5,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  static TextStyle bodyMedium = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.normal,
    color: AppColors.textPrimary,
    height: 1.5,
  ).copyWith(fontFamilyFallback: _arabicFallback);
  static TextStyle bodyMediumBold = GoogleFonts.inter(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    height: 1.5,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  static TextStyle bodySmall = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
    height: 1.5,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  // Label
  static TextStyle labelBold = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  static TextStyle labelRegular = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  ).copyWith(fontFamilyFallback: _arabicFallback);

  // Caption
  static TextStyle caption = GoogleFonts.inter(
    fontSize: 11,
    fontWeight: FontWeight.normal,
    color: AppColors.textSecondary,
  ).copyWith(fontFamilyFallback: _arabicFallback);
}
