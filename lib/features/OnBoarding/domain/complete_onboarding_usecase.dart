import 'package:movies/features/OnBoarding/domain/onboarding_repository.dart';

class CompleteOnBoardingUseCase {
  final OnBoardingRepository repository;

  CompleteOnBoardingUseCase(this.repository);

  Future<void> call() async {
    return repository.setOnBoardingCompleted();
  }
}
