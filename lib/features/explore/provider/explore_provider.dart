import 'package:chef_ai/features/explore/models/country_model.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:flutter/material.dart';

import 'package:chef_ai/core/utils/view_state.dart';
import 'package:chef_ai/features/explore/data/country_service.dart';

class ExploreProvider extends ChangeNotifier {
  final CountryService _countryService;

  ExploreProvider({CountryService? countryService})
      : _countryService = countryService ?? CountryService();

  // ---- STATE ----
  ViewState _state = ViewState.initial;
  ViewState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  List<Country> _countries = [];
  List<Country> get countries => _countries;

  List<Country> _filteredCountries = [];
  List<Country> get filteredCountries => _filteredCountries;

  String _searchQuery = '';
  String get searchQuery => _searchQuery;

  // Country meals state
  ViewState _mealsState = ViewState.initial;
  ViewState get mealsState => _mealsState;

  List<Meal> _countryMeals = [];
  List<Meal> get countryMeals => _countryMeals;

  Country? _selectedCountry;
  Country? get selectedCountry => _selectedCountry;

  // ---- HELPERS ----
  bool get isLoading => _state == ViewState.loading;
  bool get hasError => _state == ViewState.error;
  bool get hasData => _state == ViewState.success;

  bool get isLoadingMeals => _mealsState == ViewState.loading;

  // ---- ACTIONS ----

  Future<void> loadCountries() async {
    _setState(ViewState.loading);

    try {
      _countries = await _countryService.getAllCountries();
      _filteredCountries = _countries;
      _setState(ViewState.success);
    } catch (e) {
      _errorMessage = e.toString();
      _setState(ViewState.error);
    }
  }

  Future<void> loadMealsByCountry(Country country) async {
    _selectedCountry = country;
    _mealsState = ViewState.loading;
    notifyListeners();

    try {
      _countryMeals = await _countryService.getMealsByCountry(country.name);
      _mealsState = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString();
      _mealsState = ViewState.error;
    }

    notifyListeners();
  }

  void searchCountries(String query) {
    _searchQuery = query;

    if (query.isEmpty) {
      _filteredCountries = _countries;
    } else {
      _filteredCountries = _countries
          .where((c) => c.name.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    _filteredCountries = _countries;
    notifyListeners();
  }

  void _setState(ViewState newState) {
    _state = newState;
    notifyListeners();
  }
}
