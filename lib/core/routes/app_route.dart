import 'package:flutter/material.dart';
import 'package:movies/core/routes/page_routes_name.dart';
import 'package:movies/features/OnBoarding/data/onboarding_local_data_source.dart';
import 'package:movies/features/OnBoarding/data/onboarding_repo_impl.dart';
import 'package:movies/features/OnBoarding/domain/complete_onboarding_usecase.dart';
import 'package:movies/features/OnBoarding/domain/get_onboarding_items_usecase.dart';
import 'package:movies/features/OnBoarding/presentation/on_boarding_view.dart';
import 'package:movies/features/OnBoarding/presentation/onboarding_viewmodel.dart';
import 'package:movies/features/Splash/splash_view.dart';

class AppRoute {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRoutesName.splashRoute:
        return MaterialPageRoute(builder: (context) => const SplashView());
      case PageRoutesName.onBoardingRoute:
        final dataSource = onBoardingLocalDataSourceImpl();
        final repository = onboardingRepoImpl(dataSource);
        final getItemsUseCase = GetOnBoardingItemsUseCase(repository);
        final completeUseCase = CompleteOnBoardingUseCase(repository);
        final viewModel = OnboardingViewModel(
          getItems: getItemsUseCase,
          completeOnBoarding: completeUseCase,
        );
        return MaterialPageRoute(
          builder: (context) => OnBoardingView(viewmodel: viewModel),
        );
      default:
        return MaterialPageRoute(builder: (context) => const SplashView());
    }
  }
}
