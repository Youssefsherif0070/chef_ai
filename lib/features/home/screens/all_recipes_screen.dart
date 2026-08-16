import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/home/widgets/meal_card.dart';

class AllRecipesScreen extends StatelessWidget {
  final String title;
  final List<Meal> meals;

  const AllRecipesScreen({
    super.key,
    required this.title,
    required this.meals,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: AppTextStyles.headingMedium.copyWith(
            color: context.colors.textPrimary,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: context.colors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: meals.isEmpty
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.no_food_rounded,
                      color: context.colors.textSecondary,
                      size: 64,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No recipes found',
                      style: AppTextStyles.headingMedium.copyWith(
                        color: context.colors.textPrimary,
                      ),
                    ),
                  ],
                ),
              )
            : GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.65,
                ),
                itemCount: meals.length,
                itemBuilder: (context, index) {
                  final meal = meals[index];
                  return MealCard(
                    meal: meal,
                    useFixedWidth: false,
                    onTap: () =>
                        context.push('${AppRouter.recipeDetails}/${meal.id}'),
                  );
                },
              ),
      ),
    );
  }
}
