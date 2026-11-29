import 'package:flutter/material.dart';

import 'package:chef_ai/core/constants/app_colors.dart';

/// Extension on BuildContext for theme-aware colors.
///
/// Usage: `context.colors.background`
extension AppContextExtension on BuildContext {
  AppContextColors get colors => AppContextColors(this);
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}

class AppContextColors {
  final BuildContext _context;
  AppContextColors(this._context);

  bool get _isDark => Theme.of(_context).brightness == Brightness.dark;

  // Backgrounds
  Color get background =>
      _isDark ? AppColors.background : AppColors.lightBackground;

  Color get surface => _isDark ? AppColors.surface : AppColors.lightSurface;

  Color get elevatedSurface =>
      _isDark ? AppColors.elevatedSurface : AppColors.lightElevatedSurface;

  Color get border => _isDark ? AppColors.border : AppColors.lightBorder;

  // Text
  Color get textPrimary =>
      _isDark ? AppColors.textPrimary : AppColors.lightTextPrimary;

  Color get textSecondary =>
      _isDark ? AppColors.textSecondary : AppColors.lightTextSecondary;

  Color get textDisabled =>
      _isDark ? AppColors.textDisabled : AppColors.lightTextDisabled;

  // Accents — paprika and honey read differently on charcoal vs cream,
  // so each theme gets its own tuned value.
  Color get foodAccent =>
      _isDark ? AppColors.foodAccent : AppColors.foodAccentDeep;
  Color get aiAccent => _isDark ? AppColors.aiAccent : AppColors.aiAccentDeep;
  Color get success => _isDark ? AppColors.success : AppColors.successDeep;
  Color get warmAccent => AppColors.warmAccent;
  Color get error => AppColors.error;
}
