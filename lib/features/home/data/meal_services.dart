import 'package:chef_ai/core/network/api_client.dart';
import 'package:chef_ai/core/network/api_constants.dart';

import 'package:chef_ai/features/home/models/meal_model.dart';

class MealService {
  final ApiClient _apiClient;

  MealService({ApiClient? apiClient}) : _apiClient = apiClient ?? ApiClient();

  /// Fetches a single random meal.
  Future<Meal> getRandomMeal() async {
    final data = await _apiClient.get(ApiConstants.randomMeal);
    final mealsJson = data['meals'] as List<dynamic>?;

    if (mealsJson == null || mealsJson.isEmpty) {
      throw Exception('No meals found');
    }

    return Meal.fromJson(mealsJson.first as Map<String, dynamic>);
  }

  /// Fetches multiple random meals (used for trending section).
  Future<List<Meal>> getRandomMeals({int count = 6}) async {
    final List<Meal> meals = [];

    // TheMealDB doesn't have a "get many random meals" endpoint,
    // so we call random.php multiple times in parallel.
    final futures = List.generate(count, (_) => getRandomMeal());
    final results = await Future.wait(futures);

    meals.addAll(results);
    return meals;
  }

  /// Fetches meals belonging to a specific category.
  Future<List<Meal>> getMealsByCategory(String category) async {
    final url = ApiConstants.mealsByCategory(category);
    final data = await _apiClient.get(url);

    final mealsJson = data['meals'] as List<dynamic>?;

    if (mealsJson == null) return [];

    return mealsJson
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Fetches meals from a specific country/area.
  Future<List<Meal>> getMealsByArea(String area) async {
    final url = ApiConstants.mealsByArea(area);
    final data = await _apiClient.get(url);

    final mealsJson = data['meals'] as List<dynamic>?;

    if (mealsJson == null) return [];

    return mealsJson
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  /// Fetches full details for a specific meal.
  Future<Meal> getMealById(String id) async {
    final url = ApiConstants.mealById(id);
    final data = await _apiClient.get(url);

    final mealsJson = data['meals'] as List<dynamic>?;

    if (mealsJson == null || mealsJson.isEmpty) {
      throw Exception('Meal not found');
    }

    return Meal.fromJson(mealsJson.first as Map<String, dynamic>);
  }

  /// Searches meals by name.
  Future<List<Meal>> searchMeals(String query) async {
    if (query.trim().isEmpty) return [];

    final url = ApiConstants.searchMeal(query);
    final data = await _apiClient.get(url);

    final mealsJson = data['meals'] as List<dynamic>?;

    if (mealsJson == null) return [];

    return mealsJson
        .map((json) => Meal.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
