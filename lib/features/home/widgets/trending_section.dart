import 'package:flutter/material.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/home/widgets/meal_card.dart';

class TrendingSection extends StatelessWidget {
  final String title;
  final List<Meal> meals;
  final VoidCallback? onSeeAll;
  final void Function(Meal meal)? onMealTap;

  const TrendingSection({
    super.key,
    required this.title,
    required this.meals,
    this.onSeeAll,
    this.onMealTap,
  });

  @override
  Widget build(BuildContext context) {
    if (meals.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(context),
        const SizedBox(height: 14),
        _buildMealsList(),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: AppTextStyles.headingMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          GestureDetector(
            onTap: onSeeAll,
            child: Row(
              children: [
                Text(
                  context.tr('see_all'),
                  style: AppTextStyles.labelBold.copyWith(
                    color: context.colors.foodAccent,
                  ),
                ),
                const SizedBox(width: 2),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 16,
                  color: context.colors.foodAccent,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMealsList() {
    return SizedBox(
      height: 260,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: meals.length,
        itemBuilder: (context, index) {
          final meal = meals[index];
          return MealCard(
            meal: meal,
            onTap: () => onMealTap?.call(meal),
          );
        },
      ),
    );
  }
}
