import 'package:cached_network_image/cached_network_image.dart';
import 'package:chef_ai/features/home/data/meal_services.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/utils/snack_bar.dart';
import 'package:chef_ai/core/utils/view_state.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/saved/provider/saved_provider.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final String mealId;

  const RecipeDetailsScreen({super.key, required this.mealId});

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  final MealService _mealService = MealService();
  Meal? _meal;
  ViewState _state = ViewState.initial;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadMeal();
  }

  Future<void> _loadMeal() async {
    setState(() => _state = ViewState.loading);
    try {
      final meal = await _mealService.getMealById(widget.mealId);
      if (!mounted) return;
      setState(() {
        _meal = meal;
        _state = ViewState.success;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _errorMessage = e.toString();
        _state = ViewState.error;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: _buildBody());
  }

  Widget _buildBody() {
    if (_state == ViewState.loading) {
      return Center(
        child: CircularProgressIndicator(color: context.colors.aiAccent),
      );
    }

    if (_state == ViewState.error || _meal == null) {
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
              context.tr('failed_load_recipe'),
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _errorMessage ?? context.tr('unknown_error'),
              style: AppTextStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadMeal,
              child: Text(context.tr('try_again')),
            ),
          ],
        ),
      );
    }

    return CustomScrollView(
      slivers: [
        _buildAppBar(),
        SliverToBoxAdapter(child: _buildContent()),
      ],
    );
  }

  Widget _buildAppBar() {
    final meal = _meal!;
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: context.colors.background,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: _buildCircleButton(
          icon: Icons.arrow_back_rounded,
          onTap: () => context.pop(),
        ),
      ),
      actions: [
        Consumer<SavedProvider>(
          builder: (context, savedProvider, _) {
            final isSaved = savedProvider.isSaved(meal.id);
            return Padding(
              padding: const EdgeInsets.all(8),
              child: _buildCircleButton(
                icon: isSaved
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                iconColor: isSaved ? context.colors.foodAccent : Colors.white,
                onTap: () async {
                  await savedProvider.toggleSaved(meal);
                  if (!context.mounted) return;
                  AppSnackbar.success(
                    context,
                    isSaved
                        ? context.tr('recipe_removed')
                        : context.tr('recipe_saved'),
                  );
                },
              ),
            );
          },
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: meal.image,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  Container(color: context.colors.elevatedSurface),
              errorWidget: (_, __, ___) =>
                  Container(color: context.colors.elevatedSurface),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    context.colors.background.withValues(alpha: 0.9),
                    context.colors.background,
                  ],
                  stops: const [0.5, 0.9, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.6),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
        ),
        child: Icon(icon, color: iconColor, size: 22),
      ),
    );
  }

  Widget _buildContent() {
    final meal = _meal!;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (meal.area != null)
                _buildTag(meal.area!, context.colors.foodAccent),
              if (meal.area != null && meal.category != null)
                const SizedBox(width: 8),
              if (meal.category != null)
                _buildTag(meal.category!, context.colors.aiAccent),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            meal.name,
            style: AppTextStyles.displayMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          _buildInfoRow(context),
          const SizedBox(height: 28),
          if (meal.ingredients.isNotEmpty) ...[
            Text(
              context.tr('ingredients'),
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            _buildIngredients(meal.ingredients),
            const SizedBox(height: 28),
          ],
          if (meal.instructionSteps.isNotEmpty) ...[
            Text(
              context.tr('instructions'),
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            _buildSteps(meal.instructionSteps),
          ],
        ],
      ),
    );
  }

  Widget _buildTag(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.5)),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildInfoItem(
            Icons.access_time_rounded,
            '30 min',
            context.tr('prep'),
          ),
          _buildDivider(),
          _buildInfoItem(
            Icons.local_fire_department_rounded,
            '25 min',
            context.tr('cook'),
          ),
          _buildDivider(),
          _buildInfoItem(
            Icons.people_alt_rounded,
            '4',
            context.tr('servings'),
          ),
          _buildDivider(),
          _buildInfoItem(
            Icons.bar_chart_rounded,
            'Medium',
            context.tr('level'),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: context.colors.foodAccent, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: AppTextStyles.labelBold.copyWith(
            fontSize: 13,
            color: context.colors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: AppTextStyles.caption.copyWith(
            color: context.colors.textSecondary,
          ),
        ),
      ],
    );
  }

  Widget _buildDivider() {
    return Container(width: 1, height: 32, color: context.colors.border);
  }

  Widget _buildIngredients(List<MealIngredient> ingredients) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.colors.border),
      ),
      child: Column(
        children: ingredients.map((ing) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: context.colors.foodAccent,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    ing.name,
                    style: AppTextStyles.bodyMedium.copyWith(
                      color: context.colors.textPrimary,
                    ),
                  ),
                ),
                Text(
                  ing.measure,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: context.colors.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSteps(List<String> steps) {
    return Column(
      children: steps.asMap().entries.map((entry) {
        final index = entry.key;
        final step = entry.value;
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: context.colors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.colors.border),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: context.colors.foodAccent,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  step,
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: context.colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
