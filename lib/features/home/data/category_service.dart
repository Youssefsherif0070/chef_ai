
import 'package:chef_ai/core/network/api_client.dart';
import 'package:chef_ai/core/network/api_constants.dart';
import 'package:chef_ai/features/home/models/category_model.dart';

class CategoryService {
  final ApiClient _apiClient;

  CategoryService({ApiClient? apiClient})
      : _apiClient = apiClient ?? ApiClient();

  Future<List<Category>> getAllCategories() async {
    final data = await _apiClient.get(ApiConstants.categories);
    final categoriesJson = data['categories'] as List<dynamic>?;

    if (categoriesJson == null) return [];

    return categoriesJson
        .map((json) => Category.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}