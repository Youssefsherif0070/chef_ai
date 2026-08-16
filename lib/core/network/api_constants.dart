class ApiConstants {
  ApiConstants._();

  // Base URL
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  static const String randomMeal = '$baseUrl/random.php';
  static const String categories = '$baseUrl/categories.php';
  static const String areas = '$baseUrl/list.php?a=list';

  // Endpoints that need parameters
  static String mealsByCategory(String category) =>
      '$baseUrl/filter.php?c=$category';

  static String mealsByArea(String area) =>
      '$baseUrl/filter.php?a=$area';

  static String mealById(String id) =>
      '$baseUrl/lookup.php?i=$id';

  static String searchMeal(String query) =>
      '$baseUrl/search.php?s=$query';

  // Timeout durations
  static const Duration connectTimeout = Duration(seconds: 15);
  static const Duration receiveTimeout = Duration(seconds: 15);
}