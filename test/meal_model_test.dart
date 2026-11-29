import 'package:flutter_test/flutter_test.dart';

import 'package:chef_ai/features/home/models/meal_model.dart';

void main() {
  group('Meal.fromJson', () {
    test('reads the fields the app displays', () {
      final meal = Meal.fromJson({
        'idMeal': '52772',
        'strMeal': 'Teriyaki Chicken Casserole',
        'strMealThumb':
            'https://www.themealdb.com/images/media/meals/wvpsxx1468256321.jpg',
        'strCategory': 'Chicken',
        'strArea': 'Japanese',
        'strInstructions':
            'Preheat oven to 350 degrees. Mix the sauce ingredients together.',
        'strIngredient1': 'soy sauce',
        'strMeasure1': '3/4 cup',
        'strIngredient2': 'water',
        'strMeasure2': '1/2 cup',
        'strIngredient3': '   ',
      });

      expect(meal.id, '52772');
      expect(meal.name, 'Teriyaki Chicken Casserole');
      expect(meal.category, 'Chicken');
      expect(meal.area, 'Japanese');
      expect(meal.ingredients.length, 2);
      expect(meal.ingredients.first.name, 'soy sauce');
      expect(meal.ingredients.first.measure, '3/4 cup');
      expect(meal.instructionSteps, isNotEmpty);
    });

    test('leaves optional fields empty when the API sends nothing', () {
      final meal = Meal.fromJson({
        'idMeal': '1',
        'strMeal': 'Water',
        'strMealThumb': '',
      });

      expect(meal.category, isNull);
      expect(meal.area, isNull);
      expect(meal.ingredients, isEmpty);
      expect(meal.instructionSteps, isEmpty);
    });
  });
}
