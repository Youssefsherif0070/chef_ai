import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';

import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/theme/app_context.dart';

class AiMessageContent extends StatelessWidget {
  final String content;

  const AiMessageContent({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    return MarkdownBody(
      data: content,
      selectable: true,
      styleSheet: MarkdownStyleSheet(
        // H1 (## Recipe Name)
        h1: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: context.colors.textPrimary,
          height: 1.4,
        ),
        h1Padding: const EdgeInsets.only(bottom: 12, top: 4),

        // H2
        h2: TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.bold,
          color: AppColors.foodAccent,
          height: 1.4,
        ),
        h2Padding: const EdgeInsets.only(bottom: 10, top: 8),

        // H3 (### Ingredients, ### Instructions)
        h3: TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.w700,
          color: AppColors.aiAccent,
          height: 1.4,
        ),
        h3Padding: const EdgeInsets.only(bottom: 8, top: 14),

        // Body text
        p: TextStyle(
          fontSize: 14,
          color: context.colors.textPrimary,
          height: 1.7,
        ),
        pPadding: const EdgeInsets.only(bottom: 8),

        // Bold text (**Prep Time:**)
        strong: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: AppColors.foodAccent,
          height: 1.6,
        ),

        // Italic
        em: TextStyle(
          fontSize: 14,
          fontStyle: FontStyle.italic,
          color: context.colors.textSecondary,
        ),

        // Lists (- ingredient 1)
        listBullet: TextStyle(
          fontSize: 14,
          color: AppColors.aiAccent,
          fontWeight: FontWeight.bold,
        ),
        listIndent: 20,
        listBulletPadding: const EdgeInsets.only(right: 8, left: 4),

        // Numbered lists (1. Step one)
        orderedListAlign: WrapAlignment.start,

        // Code blocks
        code: TextStyle(
          fontSize: 13,
          color: AppColors.aiAccent,
          backgroundColor: AppColors.aiAccent.withValues(alpha: 0.1),
          fontFamily: 'monospace',
        ),

        // Blockquotes
        blockquote: TextStyle(
          fontSize: 14,
          color: context.colors.textSecondary,
          fontStyle: FontStyle.italic,
        ),
        blockquoteDecoration: BoxDecoration(
          color: AppColors.foodAccent.withValues(alpha: 0.08),
          border: Border(
            left: BorderSide(
              color: AppColors.foodAccent,
              width: 4,
            ),
          ),
        ),
        blockquotePadding: const EdgeInsets.all(12),

        // Spacing
        blockSpacing: 12,

        // Horizontal rule
        horizontalRuleDecoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: context.colors.border,
              width: 1,
            ),
          ),
        ),
      ),
    );
  }
}