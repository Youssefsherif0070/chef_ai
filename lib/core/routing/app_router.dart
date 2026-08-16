import 'package:chef_ai/features/auth/screens/log_in_screen.dart';
import 'package:chef_ai/features/explore/models/country_model.dart';
import 'package:chef_ai/features/explore/screens/country_recipe_screen.dart';
import 'package:chef_ai/features/recipe_details/screens/recipe_deatiles_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:chef_ai/core/widgets/main_navigation_screen.dart';
import 'package:chef_ai/features/auth/screens/sign_up_screen.dart';
import 'package:chef_ai/features/home/models/meal_model.dart';
import 'package:chef_ai/features/home/screens/all_recipes_screen.dart';
import 'package:chef_ai/features/onboarding/screens/onboarding_screen.dart';
import 'package:chef_ai/features/splash/screens/splash_screen.dart';

class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signUp = '/signup';
  static const String main = '/main';
  static const String recipeDetails = '/recipe';
  static const String countryRecipes = '/country';
  static const String allRecipes = '/all-recipes';

  static const String home = main;

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: signUp,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: main,
        builder: (context, state) => const MainNavigationScreen(),
      ),
      GoRoute(
        path: '$recipeDetails/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return RecipeDetailsScreen(mealId: id);
        },
      ),
      GoRoute(
        path: countryRecipes,
        builder: (context, state) {
          final country = state.extra as Country;
          return CountryRecipesScreen(country: country);
        },
      ),
      // 👇 NEW: All Recipes route
      GoRoute(
        path: allRecipes,
        builder: (context, state) {
          final data = state.extra as Map<String, dynamic>;
          final mealsList = (data['meals'] as List).cast<Meal>(); // ✅

          return AllRecipesScreen(
            title: data['title'] as String,
            meals: mealsList,
          );
        },
      ),
    ],
  );
}
