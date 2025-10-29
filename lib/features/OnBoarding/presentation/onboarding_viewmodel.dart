import 'package:movies/features/OnBoarding/domain/complete_onboarding_usecase.dart';
import 'package:movies/features/OnBoarding/domain/get_onboarding_items_usecase.dart';
import 'package:movies/features/OnBoarding/domain/onboarding_item.dart';

class OnboardingViewModel {
  final GetOnBoardingItemsUseCase getItems;
  final CompleteOnBoardingUseCase completeOnBoarding;

  OnboardingViewModel({
    required this.getItems,
    required this.completeOnBoarding,
  });

  Future<List<OnBoardingItem>> loadItems() async {
    return await getItems();
  }

  Future<void> finish() async {
    await completeOnBoarding();
  }
}
