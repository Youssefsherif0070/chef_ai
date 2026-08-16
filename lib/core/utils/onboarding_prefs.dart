import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPrefs {
  static const String _keyOnboardingComplete = 'is_onboarding_complete';

  Future<void> setOnboardingComplete() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyOnboardingComplete, true);
  }

  Future<bool> isOnboardingComplete() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyOnboardingComplete) ?? false;
  }
}
