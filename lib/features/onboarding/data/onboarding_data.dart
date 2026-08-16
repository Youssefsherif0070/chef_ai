
import 'package:chef_ai/features/onboarding/models/onboarding_item.dart';

class OnboardingData {
  OnboardingData._();

  static const List<OnboardingItem> items = [
    OnboardingItem(
      image: 'assets/icons/global_discover.png',
      titleKey: 'onboarding_1_title',
      subtitleKey: 'onboarding_1_subtitle',
    ),
    OnboardingItem(
      image: 'assets/icons/ai_generate.png',
      titleKey: 'onboarding_2_title',
      subtitleKey: 'onboarding_2_subtitle',
    ),
    OnboardingItem(
      image: 'assets/icons/saved_items.png',
      titleKey: 'onboarding_3_title',
      subtitleKey: 'onboarding_3_subtitle',
    ),
  ];
}