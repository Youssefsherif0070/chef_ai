import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/core/utils/snack_bar.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/saved/provider/saved_provider.dart';

class MealCard extends StatelessWidget {
  final Meal meal;
  final VoidCallback? onTap;
  final bool useFixedWidth;

  const MealCard({
    super.key,
    required this.meal,
    this.onTap,
    this.useFixedWidth = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: useFixedWidth ? 180 : null,
        margin: useFixedWidth ? const EdgeInsets.only(right: 16) : null,
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: context.colors.border, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildImage(context),
            Flexible(child: _buildContent(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(20),
        topRight: Radius.circular(20),
      ),
      child: AspectRatio(
        aspectRatio: 1.2,
        child: Stack(
          children: [
            Positioned.fill(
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
            ),
            Positioned(
              top: 8,
              right: 8,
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
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isSaved
                            ? Icons.bookmark_rounded
                            : Icons.bookmark_border,
                        color:
                            isSaved ? context.colors.foodAccent : Colors.white,
                        size: 16,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            meal.name,
            style: AppTextStyles.labelBold.copyWith(
              fontSize: 13,
              color: context.colors.textPrimary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          if (meal.area != null)
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  size: 12,
                  color: context.colors.textSecondary,
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    meal.area!,
                    style: AppTextStyles.caption.copyWith(
                      color: context.colors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.star_rounded,
                size: 14,
                color: context.colors.warmAccent,
              ),
              const SizedBox(width: 2),
              Text(
                '4.8',
                style: AppTextStyles.caption.copyWith(
                  color: context.colors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                Icons.access_time_rounded,
                size: 12,
                color: context.colors.textSecondary,
              ),
              const SizedBox(width: 2),
              Text(
                '25 min',
                style: AppTextStyles.caption.copyWith(
                  color: context.colors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
