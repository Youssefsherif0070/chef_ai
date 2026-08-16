import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/utils/view_state.dart';
import 'package:chef_ai/core/widgets/shimmer_loading.dart';
import 'package:chef_ai/features/explore/models/country_model.dart';
import 'package:chef_ai/features/explore/provider/explore_provider.dart';
import 'package:chef_ai/features/home/widgets/meal_card.dart';

class CountryRecipesScreen extends StatefulWidget {
  final Country country;

  const CountryRecipesScreen({super.key, required this.country});

  @override
  State<CountryRecipesScreen> createState() => _CountryRecipesScreenState();
}

class _CountryRecipesScreenState extends State<CountryRecipesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ExploreProvider>().loadMealsByCountry(widget.country);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExploreProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(widget.country.flag, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            Text(
              widget.country.name,
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
          ],
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: context.colors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(child: _buildBody(context, provider)),
    );
  }

  Widget _buildBody(BuildContext context, ExploreProvider provider) {
    if (provider.mealsState == ViewState.loading) {
      return const GridSkeleton();
    }

    if (provider.mealsState == ViewState.error) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              color: context.colors.error,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              context.tr('failed_load_recipes'),
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => provider.loadMealsByCountry(widget.country),
              child: Text(context.tr('try_again')),
            ),
          ],
        ),
      );
    }

    if (provider.countryMeals.isEmpty) {
      return Center(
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
              context.tr('no_recipes_found'),
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.65,
      ),
      itemCount: provider.countryMeals.length,
      itemBuilder: (context, index) {
        final meal = provider.countryMeals[index];
        return MealCard(
          meal: meal,
          useFixedWidth: false,
          onTap: () => context.push('${AppRouter.recipeDetails}/${meal.id}'),
        );
      },
    );
  }
}
