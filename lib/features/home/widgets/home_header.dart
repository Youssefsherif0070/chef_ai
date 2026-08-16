import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/locale_provider.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/theme/app_context.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  String _getGreetingKey() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'good_morning';
    if (hour < 17) return 'good_afternoon';
    return 'good_evening';
  }

  @override
  Widget build(BuildContext context) {
    context.watch<LocaleProvider>();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${context.tr(_getGreetingKey())} 👋',
                  style: AppTextStyles.bodySmall.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  context.tr('whats_cooking'),
                  style: AppTextStyles.headingMedium.copyWith(
                    color: context.colors.textPrimary,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Row(
            children: [
              _buildIconButton(context, Icons.notifications_none_rounded),
              const SizedBox(width: 12),
              _buildAvatar(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.foodAccent.withValues(alpha: 0.15),
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.foodAccent, width: 2),
      ),
      child: const Icon(
        Icons.person_rounded,
        color: AppColors.foodAccent,
        size: 25,
      ),
    );
  }

  Widget _buildIconButton(BuildContext context, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: context.colors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: context.colors.border),
      ),
      child: Icon(icon, color: context.colors.textPrimary, size: 22),
    );
  }
}
