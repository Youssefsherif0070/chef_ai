import 'package:chef_ai/features/home/data/meal_services.dart';
import 'package:flutter/material.dart';

import 'package:chef_ai/core/utils/view_state.dart';
import 'package:chef_ai/features/home/data/category_service.dart';
import 'package:chef_ai/features/home/models/category_model.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';

class HomeProvider extends ChangeNotifier {
  final MealService _mealService;
  final CategoryService _categoryService;

  HomeProvider({
    MealService? mealService,
    CategoryService? categoryService,
  })  : _mealService = mealService ?? MealService(),
        _categoryService = categoryService ?? CategoryService();

  // ---- STATE ----
  ViewState _state = ViewState.initial;
  ViewState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Meal? _featuredMeal;
  Meal? get featuredMeal => _featuredMeal;

  List<Meal> _trendingMeals = [];
  List<Meal> get trendingMeals => _trendingMeals;

  List<Meal> _topRatedMeals = [];
  List<Meal> get topRatedMeals => _topRatedMeals;

  List<Category> _categories = [];
  List<Category> get categories => _categories;

  String? _selectedCategoryId;
  String? get selectedCategoryId => _selectedCategoryId;

  // 🆕 Category-filtered meals
  List<Meal> _categoryMeals = [];
  List<Meal> get categoryMeals => _categoryMeals;

  bool _isLoadingCategory = false;
  bool get isLoadingCategory => _isLoadingCategory;

  // ---- HELPERS ----
  bool get isLoading => _state == ViewState.loading;
  bool get hasError => _state == ViewState.error;
  bool get hasData => _state == ViewState.success;

  // ---- ACTIONS ----
  Future<void> loadHomeData() async {
    _setState(ViewState.loading);

    try {
      final results = await Future.wait([
        _mealService.getRandomMeal(),
        _mealService.getRandomMeals(count: 10),
        _mealService.getRandomMeals(count: 10),
        _categoryService.getAllCategories(),
      ]);

      _featuredMeal = results[0] as Meal;
      _trendingMeals = results[1] as List<Meal>;
      _topRatedMeals = results[2] as List<Meal>;
      _categories = results[3] as List<Category>;

      // Select first category by default and load its meals
      if (_categories.isNotEmpty) {
        _selectedCategoryId = _categories.first.id;
        // Load first category meals in background (don't await)
        _loadCategoryMeals(_categories.first.name);
      }

      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  Future<void> refresh() async {
    await loadHomeData();
  }

  /// 🆕 Called when user taps a category chip
  Future<void> selectCategory(Category category) async {
    _selectedCategoryId = category.id;
    notifyListeners();

    // Load meals for the selected category
    await _loadCategoryMeals(category.name);
  }

  Future<void> _loadCategoryMeals(String categoryName) async {
    _isLoadingCategory = true;
    _categoryMeals = [];
    notifyListeners();

    try {
      final meals = await _mealService.getMealsByCategory(categoryName);
      // Limit to first 10 for the horizontal list
      _categoryMeals = meals.take(10).toList();
    } catch (e) {
      _categoryMeals = [];
    }

    _isLoadingCategory = false;
    notifyListeners();
  }

  void _setState(ViewState newState) {
    _state = newState;
    notifyListeners();
  }
}