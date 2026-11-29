import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/widgets/shimmer_loading.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/home/provider/home_provider.dart';
import 'package:chef_ai/features/home/widgets/category_chips.dart';
import 'package:chef_ai/features/home/widgets/featured_meal_card.dart';
import 'package:chef_ai/features/home/widgets/home_header.dart';
import 'package:chef_ai/features/home/widgets/meal_search_delegate.dart';
import 'package:chef_ai/features/home/widgets/search_bar.dart';
import 'package:chef_ai/features/home/widgets/trending_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<HomeProvider>();
      if (provider.state.name == 'initial') {
        provider.loadHomeData();
      }
    });
  }

  void _navigateToRecipe(String mealId) {
    context.push('${AppRouter.recipeDetails}/$mealId');
  }

  void _navigateToSeeAll(String title, List<Meal> meals) {
    context.push(
      AppRouter.allRecipes,
      extra: {'title': title, 'meals': meals},
    );
  }

  String _getSelectedCategoryName(HomeProvider provider) {
    if (provider.selectedCategoryId == null) return '';
    try {
      final category = provider.categories.firstWhere(
        (c) => c.id == provider.selectedCategoryId,
      );
      return category.name;
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<HomeProvider>();

    return Scaffold(
      body: SafeArea(child: _buildBody(provider)),
    );
  }

  Widget _buildBody(HomeProvider provider) {
    if (provider.isLoading) return const HomeScreenSkeleton();
    if (provider.hasError) return _buildError(provider);
    return _buildContent(provider);
  }

  Widget _buildError(HomeProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline_rounded,
              color: context.colors.error,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              context.tr('something_wrong'),
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              provider.errorMessage ?? context.tr('unknown_error'),
              style: AppTextStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: provider.refresh,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.tr('try_again')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(HomeProvider provider) {
    return RefreshIndicator(
      onRefresh: provider.refresh,
      color: context.colors.aiAccent,
      backgroundColor: context.colors.surface,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            const HomeHeader(),
            const SizedBox(height: 16),
            HomeSearchBar(
              onTap: () => showSearch<void>(
                context: context,
                delegate: MealSearchDelegate(hint: context.tr('search_hint')),
              ),
            ),
            const SizedBox(height: 20),
            CategoryChips(
              categories: provider.categories,
              selectedCategoryId: provider.selectedCategoryId,
              onCategoryTap: provider.selectCategory,
            ),
            const SizedBox(height: 20),
            _buildCategorySection(provider),
            const SizedBox(height: 24),
            if (provider.featuredMeal != null)
              FeaturedMealCard(meal: provider.featuredMeal!),
            const SizedBox(height: 28),
            TrendingSection(
              title: context.tr('trending_now'),
              meals: provider.trendingMeals,
              onSeeAll: () => _navigateToSeeAll(
                context.tr('trending_now'),
                provider.trendingMeals,
              ),
              onMealTap: (meal) => _navigateToRecipe(meal.id),
            ),
            const SizedBox(height: 28),
            TrendingSection(
              title: context.tr('top_rated'),
              meals: provider.topRatedMeals,
              onSeeAll: () => _navigateToSeeAll(
                context.tr('top_rated'),
                provider.topRatedMeals,
              ),
              onMealTap: (meal) => _navigateToRecipe(meal.id),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection(HomeProvider provider) {
    final categoryName = _getSelectedCategoryName(provider);
    if (categoryName.isEmpty) return const SizedBox.shrink();

    if (provider.isLoadingCategory) {
      return SizedBox(
        height: 260,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemCount: 4,
          itemBuilder: (context, index) => const MealCardSkeleton(),
        ),
      );
    }

    if (provider.categoryMeals.isEmpty) return const SizedBox.shrink();

    return TrendingSection(
      title: categoryName,
      meals: provider.categoryMeals,
      onSeeAll: () => _navigateToSeeAll(categoryName, provider.categoryMeals),
      onMealTap: (meal) => _navigateToRecipe(meal.id),
    );
  }
}
