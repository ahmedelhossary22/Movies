import 'package:movies/features/OnBoarding/domain/onboarding_item.dart';

abstract class OnBoardingRepository {
  Future<List<OnBoardingItem>> getOnBoardingItem();

  Future<void> setOnBoardingCompleted();

  Future<bool> isOnBoardingCompleted();
}
