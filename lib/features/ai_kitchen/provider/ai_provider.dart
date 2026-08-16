import 'package:chef_ai/features/ai_kitchen/data/groq_service.dart';
import 'package:flutter/material.dart';

import 'package:chef_ai/features/ai_kitchen/models/chat_message.dart';

/// AI Kitchen has 2 modes
enum AiMode {
  ingredients, // User adds ingredients → generates recipe
  chat, // Free conversation with context
}

class AiKitchenProvider extends ChangeNotifier {
  final GroqService _service;

  AiKitchenProvider({GroqService? service})
      : _service = service ?? GroqService();

  // ============================================
  // MODE
  // ============================================
  AiMode _mode = AiMode.chat;
  AiMode get mode => _mode;

  void setMode(AiMode newMode) {
    if (_mode == newMode) return;
    _mode = newMode;
    notifyListeners();
  }

  // ============================================
  // MESSAGES
  // ============================================
  final List<ChatMessage> _messages = [];
  List<ChatMessage> get messages => List.unmodifiable(_messages);

  // ============================================
  // INGREDIENTS
  // ============================================
  final List<String> _ingredients = [];
  List<String> get ingredients => List.unmodifiable(_ingredients);

  void addIngredient(String ingredient) {
    final clean = ingredient.trim();
    if (clean.isEmpty) return;
    if (_ingredients.contains(clean.toLowerCase())) return;
    _ingredients.add(clean.toLowerCase());
    notifyListeners();
  }

  void removeIngredient(String ingredient) {
    _ingredients.remove(ingredient);
    notifyListeners();
  }

  void clearIngredients() {
    _ingredients.clear();
    notifyListeners();
  }

  // ============================================
  // STATE
  // ============================================
  bool _isGenerating = false;
  bool get isGenerating => _isGenerating;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // ============================================
  // ACTIONS
  // ============================================

  /// Generate recipe from added ingredients (ingredients mode)
  Future<void> generateRecipeFromIngredients({String language = 'en'}) async {
    if (_ingredients.isEmpty) return;

    final userText = language == 'ar'
        ? 'اعملي وصفة بـ: ${_ingredients.join("، ")}'
        : 'Generate a recipe with: ${_ingredients.join(", ")}';

    await _executeMessage(
      userText: userText,
      language: language,
      action: () => _service.generateRecipe(
        _ingredients.join(', '),
        language: language,
      ),
      clearIngredientsAfter: true,
    );
  }

  /// Send free-form chat message (chat mode) with full history
  Future<void> sendChatMessage(String message, {String language = 'en'}) async {
    final clean = message.trim();
    if (clean.isEmpty) return;

    await _executeMessage(
      userText: clean,
      language: language,
      action: () {
        // Build conversation history from all previous messages
        final history = _buildConversationHistory(clean);
        return _service.sendChatMessage(history, language: language);
      },
      clearIngredientsAfter: false,
    );
  }

  /// Build conversation history for context
  List<Map<String, String>> _buildConversationHistory(String newMessage) {
    final history = <Map<String, String>>[];

    // Add all previous messages (skip loading ones)
    for (final msg in _messages) {
      if (msg.isLoading) continue;
      history.add({
        'role': msg.sender == MessageSender.user ? 'user' : 'model',
        'text': msg.text,
      });
    }

    // Add the new user message
    history.add({
      'role': 'user',
      'text': newMessage,
    });

    return history;
  }

  /// Shared logic for both modes
  Future<void> _executeMessage({
    required String userText,
    required String language,
    required Future<String> Function() action,
    required bool clearIngredientsAfter,
  }) async {
    // Add user message
    _messages.add(ChatMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: userText,
      sender: MessageSender.user,
      timestamp: DateTime.now(),
    ));

    // Add loading indicator
    final loadingId = '${DateTime.now().millisecondsSinceEpoch}_loading';
    _messages.add(ChatMessage(
      id: loadingId,
      text: '',
      sender: MessageSender.ai,
      timestamp: DateTime.now(),
      isLoading: true,
    ));

    _isGenerating = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await action();

      _messages.removeWhere((m) => m.id == loadingId);
      _messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: response,
        sender: MessageSender.ai,
        timestamp: DateTime.now(),
        userQuery: userText,
      ));

      if (clearIngredientsAfter) _ingredients.clear();
    } catch (e) {
      _messages.removeWhere((m) => m.id == loadingId);
      _errorMessage = e.toString();

      String errorMsg = language == 'ar'
          ? 'معلش، مقدرتش أرد. حاول تاني.'
          : 'Sorry, I couldn\'t respond. Please try again.';

      if (e.toString().contains('busy') ||
          e.toString().contains('503') ||
          e.toString().contains('UNAVAILABLE')) {
        errorMsg = language == 'ar'
            ? '🤖 الـ AI مشغول دلوقتي، جرب تاني كمان شوية.'
            : '🤖 AI is very busy right now. Please try again in a moment.';
      }

      _messages.add(ChatMessage(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: errorMsg,
        sender: MessageSender.ai,
        timestamp: DateTime.now(),
      ));
    }

    _isGenerating = false;
    notifyListeners();
  }

  void clearChat() {
    _messages.clear();
    _ingredients.clear();
    notifyListeners();
  }
}
