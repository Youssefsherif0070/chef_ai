import 'package:chef_ai/core/utils/snack_bar.dart';
import 'package:chef_ai/features/ai_kitchen/widgets/ai_message_content.dart';
import 'package:chef_ai/features/saved/provider/saved_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chef_ai/core/constants/app_colors.dart';
import 'package:chef_ai/core/constants/app_text_style.dart';
import 'package:chef_ai/core/localization/locale_provider.dart';
import 'package:chef_ai/core/localization/translation.dart';
import 'package:chef_ai/core/theme/app_context.dart';
import 'package:chef_ai/features/ai_kitchen/models/chat_message.dart';
import 'package:chef_ai/features/ai_kitchen/provider/ai_provider.dart';

class AiKitchenScreen extends StatefulWidget {
  const AiKitchenScreen({super.key});

  @override
  State<AiKitchenScreen> createState() => _AiKitchenScreenState();
}

class _AiKitchenScreenState extends State<AiKitchenScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<String> _suggestedIngredientsEn = [
    'Chicken, rice, garlic',
    'Eggs, tomato, cheese',
    'Pasta, mushroom, cream',
    'Beef, potato, onion',
  ];

  final List<String> _suggestedIngredientsAr = [
    'فراخ، رز، توم',
    'بيض، طماطم، جبنة',
    'مكرونة، مشروم، كريمة',
    'لحمة، بطاطس، بصل',
  ];

  final List<String> _suggestedChatEn = [
    'How do I boil an egg perfectly?',
    'Give me a high-protein breakfast',
    'Best way to cook rice?',
    'Healthy dinner ideas',
  ];

  final List<String> _suggestedChatAr = [
    'عاوز وجبه بعد التمرين فيها 70 جرام بروتين ع الاقل مش اكتر من 500 سعره حراريه',
    'اقترحلي فطار بروتين عالي',
    'أحسن طريقة أطبخ الرز؟',
    'أفكار عشا صحي',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _handleSend() async {
    final languageCode = context.read<LocaleProvider>().languageCode;
    final provider = context.read<AiKitchenProvider>();
    final text = _controller.text.trim();

    if (provider.mode == AiMode.ingredients) {
      // Ingredients mode: add ingredient OR generate
      if (text.isNotEmpty) {
        provider.addIngredient(text);
        _controller.clear();
      } else if (provider.ingredients.isNotEmpty) {
        await provider.generateRecipeFromIngredients(
          language: languageCode,
        );
        _scrollToBottom();
      }
    } else {
      // Chat mode: send message
      if (text.isEmpty) return;
      _controller.clear();
      await provider.sendChatMessage(text, language: languageCode);
      _scrollToBottom();
    }
  }

  Future<void> _generateFromIngredients() async {
    final languageCode = context.read<LocaleProvider>().languageCode;
    await context
        .read<AiKitchenProvider>()
        .generateRecipeFromIngredients(language: languageCode);
    _scrollToBottom();
  }

  Future<void> _onPromptTap(String prompt) async {
    final provider = context.read<AiKitchenProvider>();
    final languageCode = context.read<LocaleProvider>().languageCode;

    if (provider.mode == AiMode.ingredients) {
      // Add ingredients from prompt
      final parts = prompt.split(RegExp(r'[,،]'));
      for (final ing in parts) {
        provider.addIngredient(ing.trim());
      }
    } else {
      // Send prompt as chat message
      await provider.sendChatMessage(prompt, language: languageCode);
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AiKitchenProvider>();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(context, provider),
            _buildModeSwitcher(context, provider),
            Expanded(
              child: provider.messages.isEmpty
                  ? _buildEmptyState(context, provider)
                  : _buildChatList(provider),
            ),
            if (provider.mode == AiMode.ingredients)
              _buildIngredientsBar(context, provider),
            _buildInputBar(context, provider),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, AiKitchenProvider provider) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.aiAccent.withValues(alpha: 0.15),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.aiAccent.withValues(alpha: 0.3),
                  blurRadius: 12,
                ),
              ],
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: AppColors.aiAccent,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr('ai_kitchen'),
                  style: AppTextStyles.headingMedium.copyWith(
                    color: context.colors.textPrimary,
                  ),
                ),
                Text(
                  context.tr('ai_subtitle'),
                  style: AppTextStyles.caption.copyWith(
                    color: context.colors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          if (provider.messages.isNotEmpty)
            IconButton(
              onPressed: provider.clearChat,
              icon: Icon(
                Icons.refresh_rounded,
                color: context.colors.textSecondary,
              ),
            ),
        ],
      ),
    );
  }

  /// 🆕 Mode switcher — Chat / Ingredients
  Widget _buildModeSwitcher(BuildContext context, AiKitchenProvider provider) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: _modeTab(
              context: context,
              icon: Icons.chat_bubble_outline_rounded,
              label: context.tr('chat_mode'),
              isActive: provider.mode == AiMode.chat,
              onTap: () => provider.setMode(AiMode.chat),
            ),
          ),
          Expanded(
            child: _modeTab(
              context: context,
              icon: Icons.restaurant_menu_rounded,
              label: context.tr('ingredients_mode'),
              isActive: provider.mode == AiMode.ingredients,
              onTap: () => provider.setMode(AiMode.ingredients),
            ),
          ),
        ],
      ),
    );
  }

  Widget _modeTab({
    required BuildContext context,
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppColors.aiAccent : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 16,
              color: isActive ? Colors.white : context.colors.textSecondary,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: AppTextStyles.caption.copyWith(
                color: isActive ? Colors.white : context.colors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, AiKitchenProvider provider) {
    final isArabic = context.read<LocaleProvider>().isArabic;
    final prompts = provider.mode == AiMode.ingredients
        ? (isArabic ? _suggestedIngredientsAr : _suggestedIngredientsEn)
        : (isArabic ? _suggestedChatAr : _suggestedChatEn);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.aiAccent.withValues(alpha: 0.1),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.aiAccent.withValues(alpha: 0.3),
                    blurRadius: 30,
                  ),
                ],
              ),
              child: Icon(
                provider.mode == AiMode.ingredients
                    ? Icons.restaurant_menu_rounded
                    : Icons.chat_bubble_outline_rounded,
                color: AppColors.aiAccent,
                size: 48,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              provider.mode == AiMode.ingredients
                  ? context.tr('whats_in_kitchen')
                  : context.tr('chat_with_chef'),
              style: AppTextStyles.headingLarge.copyWith(
                color: context.colors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              provider.mode == AiMode.ingredients
                  ? context.tr('ai_empty_hint')
                  : context.tr('chat_empty_hint'),
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.colors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 32),
          Text(
            context.tr('try_these'),
            style: AppTextStyles.labelBold.copyWith(
              color: context.colors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: prompts.map((prompt) {
              return GestureDetector(
                onTap: () => _onPromptTap(prompt),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: context.colors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.aiAccent.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Text(
                    prompt,
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.aiAccent,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildChatList(AiKitchenProvider provider) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: provider.messages.length,
      itemBuilder: (context, index) {
        return _buildMessageBubble(context, provider.messages[index]);
      },
    );
  }

  Widget _buildMessageBubble(BuildContext context, ChatMessage message) {
    final isUser = message.sender == MessageSender.user;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) _buildAiAvatar(),
          if (!isUser) const SizedBox(width: 8),
          Flexible(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width * 0.75,
                  ),
                  decoration: BoxDecoration(
                    color: isUser
                        ? context.colors.elevatedSurface
                        : AppColors.aiAccent.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: Radius.circular(isUser ? 16 : 4),
                      bottomRight: Radius.circular(isUser ? 4 : 16),
                    ),
                    border: isUser
                        ? null
                        : Border.all(
                            color: AppColors.aiAccent.withValues(alpha: 0.2),
                          ),
                  ),
                  child: message.isLoading
                      ? _buildLoadingIndicator()
                      : isUser
                          ? SelectableText(
                              message.text,
                              style: AppTextStyles.bodyMedium.copyWith(
                                color: context.colors.textPrimary,
                                height: 1.5,
                              ),
                            )
                          : AiMessageContent(content: message.text),
                ),
                // 🆕 Save button for AI messages with recipes
                if (!isUser && !message.isLoading && _hasRecipe(message.text))
                  _buildSaveButton(context, message),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Check if AI message contains a recipe
  bool _hasRecipe(String text) {
    return text.contains('##') &&
        (text.contains('Ingredients') ||
            text.contains('المكونات') ||
            text.contains('Instructions') ||
            text.contains('طريقة'));
  }

  /// Save button under AI recipe messages
  Widget _buildSaveButton(BuildContext context, ChatMessage message) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 4),
      child: Consumer<SavedProvider>(
        builder: (context, saved, _) {
          return GestureDetector(
            onTap: () async {
              final languageCode = context.read<LocaleProvider>().languageCode;

              await saved.saveAiRecipe(
                content: message.text,
                userQuery: message.userQuery ?? 'AI Recipe',
                language: languageCode,
              );

              if (!context.mounted) return;
              AppSnackbar.success(context, context.tr('recipe_saved'));
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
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
                    Icons.bookmark_add_outlined,
                    color: AppColors.aiAccent,
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    context.tr('save_recipe'),
                    style: AppTextStyles.caption.copyWith(
                      color: AppColors.aiAccent,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAiAvatar() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: AppColors.aiAccent.withValues(alpha: 0.15),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.auto_awesome_rounded,
        color: AppColors.aiAccent,
        size: 16,
      ),
    );
  }

  Widget _buildLoadingIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: _AnimatedDot(delay: index * 200),
        );
      }),
    );
  }

  /// Ingredients bar with Generate button
  Widget _buildIngredientsBar(
      BuildContext context, AiKitchenProvider provider) {
    if (provider.ingredients.isEmpty) return const SizedBox.shrink();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(top: BorderSide(color: context.colors.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: provider.ingredients.map((ing) {
              return Chip(
                label: Text(ing, style: AppTextStyles.bodySmall),
                backgroundColor: AppColors.aiAccent.withValues(alpha: 0.15),
                side: BorderSide(
                  color: AppColors.aiAccent.withValues(alpha: 0.4),
                ),
                deleteIcon: const Icon(
                  Icons.close_rounded,
                  size: 16,
                  color: AppColors.aiAccent,
                ),
                onDeleted: () => provider.removeIngredient(ing),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              );
            }).toList(),
          ),
          const SizedBox(height: 8),
          // 🆕 Generate button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed:
                  provider.isGenerating ? null : _generateFromIngredients,
              icon: const Icon(Icons.auto_awesome_rounded, size: 18),
              label: Text(context.tr('generate_recipe')),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.aiAccent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 44),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputBar(BuildContext context, AiKitchenProvider provider) {
    final canSend =
        !provider.isGenerating && _controller.text.trim().isNotEmpty;

    final hintText = provider.mode == AiMode.ingredients
        ? context.tr('add_ingredient_hint')
        : context.tr('chat_hint');

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
      decoration: BoxDecoration(
        color: context.colors.surface,
        border: Border(top: BorderSide(color: context.colors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              onSubmitted: (_) => _handleSend(),
              onChanged: (_) => setState(() {}),
              style: AppTextStyles.bodyMedium.copyWith(
                color: context.colors.textPrimary,
              ),
              maxLines: null,
              textInputAction: TextInputAction.send,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: AppTextStyles.bodyMedium.copyWith(
                  color: context.colors.textSecondary,
                ),
                filled: true,
                fillColor: context.colors.background,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: canSend ? _handleSend : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: canSend
                      ? [
                          AppColors.aiAccent,
                          AppColors.aiAccent.withValues(alpha: 0.7),
                        ]
                      : [context.colors.border, context.colors.border],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  if (canSend)
                    BoxShadow(
                      color: AppColors.aiAccent.withValues(alpha: 0.5),
                      blurRadius: 12,
                    ),
                ],
              ),
              child: Icon(
                provider.mode == AiMode.ingredients
                    ? Icons.add_rounded
                    : Icons.send_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedDot extends StatefulWidget {
  final int delay;
  const _AnimatedDot({required this.delay});

  @override
  State<_AnimatedDot> createState() => _AnimatedDotState();
}

class _AnimatedDotState extends State<_AnimatedDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: 8,
        height: 8,
        decoration: const BoxDecoration(
          color: AppColors.aiAccent,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
