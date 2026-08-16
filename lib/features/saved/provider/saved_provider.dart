import 'package:chef_ai/features/saved/models/saved_ai_recipes.dart';
import 'package:flutter/material.dart';

import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/saved/data/saved_prefs.dart';

class SavedProvider extends ChangeNotifier {
  final SavedPrefs _prefs = SavedPrefs();

  // ============================================
  // MEALS STATE
  // ============================================
  List<Meal> _savedMeals = [];
  List<Meal> get savedMeals => _savedMeals;

  final Set<String> _savedIds = {};

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  bool isSaved(String mealId) => _savedIds.contains(mealId);

  // ============================================
  // AI RECIPES STATE
  // ============================================
  List<SavedAiRecipe> _savedAiRecipes = [];
  List<SavedAiRecipe> get savedAiRecipes => _savedAiRecipes;

  int get aiRecipesCount => _savedAiRecipes.length;

  // ============================================
  // LOAD ALL
  // ============================================
  Future<void> loadSaved() async {
    _isLoading = true;
    notifyListeners();

    _savedMeals = await _prefs.getSavedMeals();
    _savedIds.clear();
    _savedIds.addAll(_savedMeals.map((m) => m.id));

    _savedAiRecipes = await _prefs.getSavedAiRecipes();

    _isLoading = false;
    notifyListeners();
  }

  // ============================================
  // MEALS ACTIONS
  // ============================================
  Future<void> toggleSaved(Meal meal) async {
    if (_savedIds.contains(meal.id)) {
      await _prefs.removeMeal(meal.id);
      _savedMeals.removeWhere((m) => m.id == meal.id);
      _savedIds.remove(meal.id);
    } else {
      await _prefs.saveMeal(meal);
      _savedMeals.add(meal);
      _savedIds.add(meal.id);
    }
    notifyListeners();
  }

  // ============================================
  // AI RECIPES ACTIONS
  // ============================================
  Future<void> saveAiRecipe({
    required String content,
    required String userQuery,
    required String language,
  }) async {
    final recipe = SavedAiRecipe.create(
      content: content,
      userQuery: userQuery,
      language: language,
    );

    await _prefs.saveAiRecipe(recipe);
    _savedAiRecipes.insert(0, recipe); // Newest first
    notifyListeners();
  }

  Future<void> removeAiRecipe(String recipeId) async {
    await _prefs.removeAiRecipe(recipeId);
    _savedAiRecipes.removeWhere((r) => r.id == recipeId);
    notifyListeners();
  }
}
