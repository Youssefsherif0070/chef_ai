import 'package:flutter_test/flutter_test.dart';

import 'package:chef_ai/core/localization/app_strings.dart';

void main() {
  test('every key the UI uses has an Arabic value', () {
    const keys = [
      'app_name', 'app_tagline', 'next', 'skip', 'get_started',
      'continue_as_guest', 'try_again', 'see_all', 'logout', 'save_recipe',
      'view_recipe', 'generate_recipe', 'welcome_back', 'login_subtitle',
      'create_account', 'signup_subtitle', 'email', 'password', 'full_name',
      'confirm_password', 'forgot_password', 'login', 'no_account',
      'sign_up', 'have_account', 'enter_name', 'enter_valid_email',
      'enter_password', 'passwords_dont_match', 'demo_auth_note',
      'ingredients', 'instructions', 'saved_recipes', 'ai_generated',
      'no_saved_yet', 'recipe_saved', 'recipe_removed', 'something_wrong',
      'unknown_error', 'no_internet',
    ];

    for (final key in keys) {
      expect(AppStrings.get(key, 'en'), isNot(key),
          reason: 'missing English value for $key');
      expect(AppStrings.get(key, 'ar'), isNot(key),
          reason: 'missing Arabic value for $key');
    }
  });
}
