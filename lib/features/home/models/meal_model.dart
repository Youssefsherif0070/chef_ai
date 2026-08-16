class Meal {
  final String id;
  final String name;
  final String image;
  final String? category;
  final String? area;
  final String? instructions;
  final String? youtubeUrl;
  final List<MealIngredient> ingredients;

  const Meal({
    required this.id,
    required this.name,
    required this.image,
    this.category,
    this.area,
    this.instructions,
    this.youtubeUrl,
    this.ingredients = const [],
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      category: json['strCategory'],
      area: json['strArea'],
      instructions: json['strInstructions'],
      youtubeUrl: json['strYoutube'],
      ingredients: _parseIngredients(json),
    );
  }

  static List<MealIngredient> _parseIngredients(Map<String, dynamic> json) {
    final List<MealIngredient> result = [];
    for (int i = 1; i <= 20; i++) {
      final name = json['strIngredient$i']?.toString().trim();
      final measure = json['strMeasure$i']?.toString().trim();
      if (name != null && name.isNotEmpty) {
        result.add(MealIngredient(
          name: name,
          measure: measure ?? '',
        ));
      }
    }
    return result;
  }

  List<String> get instructionSteps {
    if (instructions == null) return [];
    return instructions!
        .split(RegExp(r'\r?\n|\.\s+'))
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty && s.length > 10)
        .toList();
  }

  @override
  String toString() => 'Meal(id: $id, name: $name)';
}

class MealIngredient {
  final String name;
  final String measure;

  const MealIngredient({
    required this.name,
    required this.measure,
  });
}
