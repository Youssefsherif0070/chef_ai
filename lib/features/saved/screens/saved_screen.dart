import 'package:chef_ai/features/saved/models/saved_ai_recipes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/utils/snack_bar.dart';
import 'package:chef_ai/core/widgets/shimmer_loading.dart';
import 'package:chef_ai/features/ai_kitchen/widgets/ai_message_content.dart';
import 'package:chef_ai/features/home/widgets/meal_card.dart';
import 'package:chef_ai/features/saved/provider/saved_provider.dart';

class SavedScreen extends StatefulWidget {
  const SavedScreen({super.key});

  @override
  State<SavedScreen> createState() => _SavedScreenState();
}

class _SavedScreenState extends State<SavedScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SavedProvider>().loadSaved();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<SavedProvider>();

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context),
            _buildTabBar(context, provider),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildMealsTab(context, provider),
                  _buildAiRecipesTab(context, provider),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        children: [
          Text(
            context.tr('saved_recipes'),
            style: AppTextStyles.displayMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar(BuildContext context, SavedProvider provider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.border),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: AppColors.foodAccent,
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorPadding: const EdgeInsets.all(4),
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: context.colors.textSecondary,
        labelStyle: AppTextStyles.labelBold,
        tabs: [
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.bookmark_rounded, size: 16),
                const SizedBox(width: 6),
                Text(
                    '${context.tr('explored')} (${provider.savedMeals.length})'),
              ],
            ),
          ),
          Tab(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.auto_awesome_rounded, size: 16),
                const SizedBox(width: 6),
                Text(
                    '${context.tr('ai_generated')} (${provider.aiRecipesCount})'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================
  // MEALS TAB
  // ============================================
  Widget _buildMealsTab(BuildContext context, SavedProvider provider) {
    if (provider.isLoading) return const GridSkeleton();

    if (provider.savedMeals.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.bookmark_border_rounded,
        title: context.tr('no_saved_yet'),
        subtitle: context.tr('save_favorites_hint'),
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
      itemCount: provider.savedMeals.length,
      itemBuilder: (context, index) {
        final meal = provider.savedMeals[index];
        return MealCard(
          meal: meal,
          useFixedWidth: false,
          onTap: () => context.push('${AppRouter.recipeDetails}/${meal.id}'),
        );
      },
    );
  }

  // ============================================
  // AI RECIPES TAB
  // ============================================
  Widget _buildAiRecipesTab(BuildContext context, SavedProvider provider) {
    if (provider.isLoading) return const GridSkeleton();

    if (provider.savedAiRecipes.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.auto_awesome_rounded,
        title: context.tr('no_ai_recipes_yet'),
        subtitle: context.tr('ai_recipes_hint'),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      itemCount: provider.savedAiRecipes.length,
      itemBuilder: (context, index) {
        final recipe = provider.savedAiRecipes[index];
        return _buildAiRecipeCard(context, recipe, provider);
      },
    );
  }

  Widget _buildAiRecipeCard(
    BuildContext context,
    SavedAiRecipe recipe,
    SavedProvider provider,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.aiAccent.withValues(alpha: 0.3),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header: AI badge + delete
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.aiAccent.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.aiAccent.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        color: AppColors.aiAccent,
                        size: 12,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'AI',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.aiAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () async {
                    await provider.removeAiRecipe(recipe.id);
                    if (!context.mounted) return;
                    AppSnackbar.success(
                      context,
                      context.tr('recipe_removed'),
                    );
                  },
                  child: Icon(
                    Icons.delete_outline_rounded,
                    color: context.colors.textSecondary,
                    size: 20,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Title
            Text(
              recipe.title,
              style: AppTextStyles.headingMedium.copyWith(
                color: context.colors.textPrimary,
                fontSize: 16,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),

            // Preview
            Text(
              recipe.preview,
              style: AppTextStyles.bodySmall.copyWith(
                color: context.colors.textSecondary,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 12),

            // Expand button
            GestureDetector(
              onTap: () => _showFullRecipe(context, recipe),
              child: Row(
                children: [
                  Text(
                    context.tr('view_recipe'),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.aiAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: AppColors.aiAccent,
                    size: 14,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Show full AI recipe in a bottom sheet
  void _showFullRecipe(BuildContext context, SavedAiRecipe recipe) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return DraggableScrollableSheet(
          initialChildSize: 0.85,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (_, scrollController) {
            return Column(
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: sheetContext.colors.border,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: scrollController,
                    padding: const EdgeInsets.all(20),
                    child: AiMessageContent(content: recipe.content),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // ============================================
  // EMPTY STATE
  // ============================================
  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: context.colors.surface,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: context.colors.textSecondary,
              size: 56,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: AppTextStyles.headingMedium.copyWith(
              color: context.colors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              subtitle,
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.colors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
