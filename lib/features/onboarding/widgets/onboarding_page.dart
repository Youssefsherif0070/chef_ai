import 'package:flutter/material.dart';
import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/app_strings.dart';
import 'package:chef_ai/features/onboarding/models/onboarding_item.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingItem item;
  final String languageCode;

  const OnboardingPage({
    super.key,
    required this.item,
    required this.languageCode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(flex: 2),

          Image.asset(
            item.image,
            width: 200,
            height: 200,
          ),

          const Spacer(flex: 1),

          Text(
            AppStrings.get(item.titleKey, languageCode),
            style: AppTextStyles.headingLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),

          Text(
            AppStrings.get(item.subtitleKey, languageCode),
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),

          const Spacer(flex: 3),
        ],
      ),
    );
  }
}