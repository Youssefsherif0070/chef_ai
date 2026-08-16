import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/localization/app_strings.dart';
import 'package:chef_ai/core/localization/locale_provider.dart';

/// Easy translation extension.
///
/// Usage: `context.tr('welcome_back')`
extension TranslationExtension on BuildContext {
  String tr(String key) {
    // 👇 Try to watch first (rebuilds on language change)
    // Falls back to read if called outside build (e.g., in callbacks)
    try {
      final code = watch<LocaleProvider>().languageCode;
      return AppStrings.get(key, code);
    } catch (_) {
      final code = read<LocaleProvider>().languageCode;
      return AppStrings.get(key, code);
    }
  }

  /// Non-listening version (for use inside callbacks)
  String trNoWatch(String key) {
    final code = read<LocaleProvider>().languageCode;
    return AppStrings.get(key, code);
  }
}
