import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/app_strings.dart';
import 'package:chef_ai/core/localization/locale_provider.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/utils/onboarding_prefs.dart';
import 'package:chef_ai/features/onboarding/data/onboarding_data.dart';
import 'package:chef_ai/features/onboarding/widgets/indicator.dart';
import 'package:chef_ai/features/onboarding/widgets/onboarding_page.dart';
import 'package:chef_ai/features/onboarding/widgets/primary_button.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  int get _totalPages => OnboardingData.items.length;
  bool get _isLastPage => _currentPage == _totalPages - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
  }

  Future<void> _onNextPressed() async {
    if (_isLastPage) {
      await OnboardingPrefs().setOnboardingComplete();
      if (!mounted) return;
      context.go(AppRouter.login);
    } else {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _goToAuth() async {
    await OnboardingPrefs().setOnboardingComplete();
    if (!mounted) return;
    context.go(AppRouter.login);
  }

  @override
  Widget build(BuildContext context) {
    final languageCode = context.watch<LocaleProvider>().languageCode;
    final direction =
        languageCode == 'ar' ? TextDirection.rtl : TextDirection.ltr;

    return Scaffold(
      body: Directionality(
        textDirection: direction,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.background,
                AppColors.surface,
                AppColors.background,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                _buildTopBar(languageCode),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _totalPages,
                    onPageChanged: _onPageChanged,
                    itemBuilder: (context, index) {
                      return OnboardingPage(
                        item: OnboardingData.items[index],
                        languageCode: languageCode,
                      );
                    },
                  ),
                ),
                _buildBottomSection(languageCode),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(String languageCode) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            AppStrings.get('app_name', languageCode),
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.foodAccent,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextButton(
            onPressed: _goToAuth,
            child: Text(
              AppStrings.get('skip', languageCode),
              style: AppTextStyles.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomSection(String languageCode) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Column(
        children: [
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _totalPages,
                (index) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: PageIndicator(isActive: _currentPage == index),
                ),
              ),
            ),
          ),
          const SizedBox(height: 32),
          PrimaryButton(
            text: _isLastPage
                ? AppStrings.get('get_started', languageCode)
                : AppStrings.get('next', languageCode),
            onPressed: _onNextPressed,
          ),
          TextButton(
            onPressed: _goToAuth,
            child: Text(
              AppStrings.get('continue_as_guest', languageCode),
              style: AppTextStyles.bodyMedium.copyWith(
                decoration: TextDecoration.underline,
                color: AppColors.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
