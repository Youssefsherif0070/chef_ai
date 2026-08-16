import 'package:chef_ai/core/network/api_client.dart';
import 'package:chef_ai/core/network/api_constants.dart';
import 'package:chef_ai/features/explore/models/country_model.dart';
import 'package:chef_ai/features/home/data/meal_services.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';

class CountryService {
  final ApiClient _apiClient;
  final MealService _mealService;

  CountryService({
    ApiClient? apiClient,
    MealService? mealService,
  })  : _apiClient = apiClient ?? ApiClient(),
        _mealService = mealService ?? MealService();

  static const List<String> _supportedCountries = [
    'American',
    'British',
    'Canadian',
    'Chinese',
    'Croatian',
    'Dutch',
    'Egyptian',
    'French',
    'Greek',
    'Indian',
    'Irish',
    'Italian',
    'Jamaican',
    'Japanese',
    'Kenyan',
    'Malaysian',
    'Mexican',
    'Moroccan',
    'Polish',
    'Portuguese',
    'Russian',
    'Spanish',
    'Thai',
    'Tunisian',
    'Turkish',
    'Vietnamese',
  ];

  Future<List<Country>> getAllCountries() async {
    final data = await _apiClient.get(ApiConstants.areas);
    final areasJson = data['meals'] as List<dynamic>?;

    if (areasJson == null) return [];

    // Filter supported only
    final allAreas = areasJson
        .map((json) => json['strArea'] as String)
        .where((area) => _supportedCountries.contains(area))
        .toList();

    // Fetch meal count for each country in parallel
    final futures = allAreas.map((area) async {
      try {
        final meals = await _mealService.getMealsByArea(area);
        return Country.fromApi(area, mealCount: meals.length);
      } catch (_) {
        return Country.fromApi(area, mealCount: 0);
      }
    }).toList();

    final countries = await Future.wait(futures);

    // Sort by meal count (most meals first)
    countries.sort((a, b) => b.mealCount.compareTo(a.mealCount));

    return countries;
  }

  Future<List<Meal>> getMealsByCountry(String countryName) async {
    return _mealService.getMealsByArea(countryName);
  }
}
