// lib/features/onboarding/widgets/page_indicator.dart

import 'package:flutter/material.dart';
import 'package:chef_ai/core/constants/app_colors.dart';

class PageIndicator extends StatelessWidget {
  final bool isActive;

  const PageIndicator({
    super.key,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? AppColors.aiAccent : AppColors.border,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}