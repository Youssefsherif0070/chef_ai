// lib/features/auth/widgets/labeled_field.dart

import 'package:flutter/material.dart';
import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';

class LabeledField extends StatelessWidget {
  final String label;
  final Widget field;

  const LabeledField({
    super.key,
    required this.label,
    required this.field,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        field,
      ],
    );
  }
}