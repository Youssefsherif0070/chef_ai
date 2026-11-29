import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/features/home/data/meal_services.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';

/// Full-screen recipe search, wired to TheMealDB search endpoint.
///
/// Opened from the home search bar:
/// `showSearch(context: context, delegate: MealSearchDelegate(hint: ...))`.
class MealSearchDelegate extends SearchDelegate<void> {
  MealSearchDelegate({required this.hint, MealService? mealService})
      : _mealService = mealService ?? MealService();

  final String hint;
  final MealService _mealService;

  @override
  String? get searchFieldLabel => hint;

  @override
  List<Widget> buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          icon: const Icon(Icons.clear_rounded),
          onPressed: () => query = '',
        ),
    ];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back_rounded),
      onPressed: () => close(context, null),
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildSearchResults(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildSearchResults(context);

  Widget _buildSearchResults(BuildContext context) {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return const SizedBox.shrink();

    return FutureBuilder<List<Meal>>(
      future: _mealService.searchMeals(trimmed),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: context.colors.aiAccent),
          );
        }

        final meals = snapshot.data ?? const <Meal>[];

        if (snapshot.hasError || meals.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                context.tr('try_different_search'),
                style: AppTextStyles.bodyMedium.copyWith(
                  color: context.colors.textSecondary,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.all(20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 0.8,
          ),
          itemCount: meals.length,
          itemBuilder: (context, index) => _MealSearchTile(meal: meals[index]),
        );
      },
    );
  }
}

class _MealSearchTile extends StatelessWidget {
  const _MealSearchTile({required this.meal});

  final Meal meal;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.push('${AppRouter.recipeDetails}/${meal.id}');
      },
      child: Container(
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.colors.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: CachedNetworkImage(
                imageUrl: meal.image,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (ctx, url) =>
                    Container(color: ctx.colors.elevatedSurface),
                errorWidget: (ctx, url, error) => Container(
                  color: ctx.colors.elevatedSurface,
                  child: Icon(
                    Icons.image_not_supported_outlined,
                    color: ctx.colors.textSecondary,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Text(
                meal.name,
                style: AppTextStyles.bodyMediumBold.copyWith(
                  color: context.colors.textPrimary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
