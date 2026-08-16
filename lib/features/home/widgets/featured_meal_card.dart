import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/routing/app_router.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/utils/snack_bar.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/saved/provider/saved_provider.dart';

class FeaturedMealCard extends StatelessWidget {
  final Meal meal;

  const FeaturedMealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: () => context.push('${AppRouter.recipeDetails}/${meal.id}'),
        child: Container(
          height: 240,
          width: double.infinity,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: context.colors.surface,
          ),
          child: Stack(
            children: [
              _buildBackgroundImage(context),
              _buildGradientOverlay(),
              _buildFeaturedBadge(context),
              _buildBookmarkButton(context),
              _buildBottomContent(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackgroundImage(BuildContext context) {
    return Positioned.fill(
      child: CachedNetworkImage(
        imageUrl: meal.image,
        fit: BoxFit.cover,
        placeholder: (ctx, url) => Container(
          color: context.colors.elevatedSurface,
          child: Center(
            child: CircularProgressIndicator(
              color: context.colors.aiAccent,
              strokeWidth: 2,
            ),
          ),
        ),
        errorWidget: (ctx, url, error) => Container(
          color: context.colors.elevatedSurface,
          child: Icon(
            Icons.image_not_supported_outlined,
            color: context.colors.textSecondary,
            size: 40,
          ),
        ),
      ),
    );
  }

  Widget _buildGradientOverlay() {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withValues(alpha: 0.3),
              Colors.black.withValues(alpha: 0.85),
            ],
            stops: const [0.4, 0.7, 1.0],
          ),
        ),
      ),
    );
  }

  Widget _buildFeaturedBadge(BuildContext context) {
    return Positioned(
      top: 16,
      left: 16,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.foodAccent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          context.tr('featured'),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  Widget _buildBookmarkButton(BuildContext context) {
    return Positioned(
      top: 16,
      right: 16,
      child: Consumer<SavedProvider>(
        builder: (ctx, saved, _) {
          final isSaved = saved.isSaved(meal.id);
          return GestureDetector(
            onTap: () async {
              await saved.toggleSaved(meal);
              if (!context.mounted) return;
              AppSnackbar.success(
                context,
                isSaved
                    ? context.tr('recipe_removed')
                    : context.tr('recipe_saved'),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isSaved
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                color: isSaved ? AppColors.foodAccent : Colors.white,
                size: 18,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomContent() {
    return Positioned(
      left: 16,
      right: 16,
      bottom: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            meal.name,
            style: AppTextStyles.headingMedium.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 10),
          _buildInfoRow(),
        ],
      ),
    );
  }

  Widget _buildInfoRow() {
    return Row(
      children: [
        if (meal.area != null) ...[
          _buildInfoChip(
            icon: Icons.location_on_outlined,
            label: meal.area!,
          ),
          const SizedBox(width: 10),
        ],
        _buildInfoChip(
          icon: Icons.star_rounded,
          label: '4.8',
          iconColor: AppColors.warmAccent,
        ),
        const SizedBox(width: 10),
        _buildInfoChip(
          icon: Icons.access_time_rounded,
          label: '30 min',
        ),
      ],
    );
  }

  Widget _buildInfoChip({
    required IconData icon,
    required String label,
    Color? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: iconColor ?? Colors.white),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
