import 'package:movies/features/OnBoarding/domain/onboarding_item.dart';
import 'package:movies/features/OnBoarding/domain/onboarding_repository.dart';

class GetOnBoardingItemsUseCase {
  final OnBoardingRepository repository;

  GetOnBoardingItemsUseCase(this.repository);

  Future<List<OnBoardingItem>> call() async {
    return await repository.getOnBoardingItem();
  }
}