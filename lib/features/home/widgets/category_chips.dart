import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/features/home/models/category_model.dart';

class CategoryChips extends StatelessWidget {
  final List<Category> categories;
  final String? selectedCategoryId;
  final void Function(Category category)? onCategoryTap;

  const CategoryChips({
    super.key,
    required this.categories,
    this.selectedCategoryId,
    this.onCategoryTap,
  });

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 42,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category.id == selectedCategoryId;
          return _CategoryChip(
            category: category,
            isSelected: isSelected,
            onTap: () => onCategoryTap?.call(category),
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final Category category;
  final bool isSelected;
  final VoidCallback onTap;

  const _CategoryChip({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color:
              isSelected ? context.colors.foodAccent : context.colors.surface,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color:
                isSelected ? context.colors.foodAccent : context.colors.border,
          ),
        ),
        child: Row(
          children: [
            ClipOval(
              child: CachedNetworkImage(
                imageUrl: category.image,
                width: 24,
                height: 24,
                fit: BoxFit.cover,
                placeholder: (_, __) =>
                    Container(color: context.colors.elevatedSurface),
                errorWidget: (_, __, ___) => Icon(
                  Icons.restaurant,
                  size: 16,
                  color: context.colors.textSecondary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              category.name,
              style: AppTextStyles.labelBold.copyWith(
                color: isSelected ? Colors.white : context.colors.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
