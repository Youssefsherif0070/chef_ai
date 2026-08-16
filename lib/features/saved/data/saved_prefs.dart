import 'dart:convert';

import 'package:chef_ai/features/saved/models/saved_ai_recipes.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:chef_ai/features/home/models/meal_model.dart';

class SavedPrefs {
  static const String _mealsKey = 'saved_recipes';
  static const String _aiRecipesKey = 'saved_ai_recipes';

  // ============================================
  // MEALS (from TheMealDB)
  // ============================================

  Future<List<Meal>> getSavedMeals() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_mealsKey) ?? [];
    return list
        .map((s) => Meal.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveMeal(Meal meal) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_mealsKey) ?? [];
    final json = _mealToJson(meal);
    if (!list.any((s) {
      final m = jsonDecode(s) as Map<String, dynamic>;
      return m['idMeal'] == meal.id;
    })) {
      list.add(jsonEncode(json));
      await prefs.setStringList(_mealsKey, list);
    }
  }

  Future<void> removeMeal(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_mealsKey) ?? [];
    list.removeWhere((s) {
      final m = jsonDecode(s) as Map<String, dynamic>;
      return m['idMeal'] == mealId;
    });
    await prefs.setStringList(_mealsKey, list);
  }

  Future<bool> isSaved(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_mealsKey) ?? [];
    return list.any((s) {
      final m = jsonDecode(s) as Map<String, dynamic>;
      return m['idMeal'] == mealId;
    });
  }

  Map<String, dynamic> _mealToJson(Meal meal) {
    return {
      'idMeal': meal.id,
      'strMeal': meal.name,
      'strMealThumb': meal.image,
      'strCategory': meal.category,
      'strArea': meal.area,
      'strInstructions': meal.instructions,
      'strYoutube': meal.youtubeUrl,
    };
  }

  // ============================================
  // AI RECIPES (from Groq)
  // ============================================

  Future<List<SavedAiRecipe>> getSavedAiRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_aiRecipesKey) ?? [];
    final recipes = list
        .map((s) =>
            SavedAiRecipe.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();

    // Sort by newest first
    recipes.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    return recipes;
  }

  Future<void> saveAiRecipe(SavedAiRecipe recipe) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_aiRecipesKey) ?? [];
    list.add(jsonEncode(recipe.toJson()));
    await prefs.setStringList(_aiRecipesKey, list);
  }

  Future<void> removeAiRecipe(String recipeId) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_aiRecipesKey) ?? [];
    list.removeWhere((s) {
      final r = jsonDecode(s) as Map<String, dynamic>;
      return r['id'] == recipeId;
    });
    await prefs.setStringList(_aiRecipesKey, list);
  }
}