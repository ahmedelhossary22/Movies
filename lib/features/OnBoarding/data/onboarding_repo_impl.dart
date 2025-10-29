import 'package:flutter/animation.dart';
import 'package:movies/features/OnBoarding/data/onboarding_local_data_source.dart';
import 'package:movies/features/OnBoarding/domain/onboarding_item.dart';
import 'package:movies/features/OnBoarding/domain/onboarding_repository.dart';
import 'package:movies/gen/assets.gen.dart';

class onboardingRepoImpl implements OnBoardingRepository {
  final onBoardingLocalDataSourceImpl localDataSource;

  onboardingRepoImpl(this.localDataSource);

  @override
  Future<List<OnBoardingItem>> getOnBoardingItem() async {
    return [
      OnBoardingItem(
        imagePath: Assets.images.moviesPosters.path,
        title: "Find Your Next Favorite Movie Here",
        description:
            "Get access to a huge library of movies to suit all tastes. You will surely like it.",
      ),
      OnBoardingItem(
        imagePath: Assets.images.onBording.path,
        title: "Discover Movies",
        description:
            "Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.",
        gradientColors: [Color(0XFF08425000), Color(0xff084250)],
      ),
      OnBoardingItem(
        imagePath: Assets.images.onBording2.path,
        title: "Explore All Genres",
        description:
            "Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.",

        gradientColors: [Color(0XFF85210E00), Color(0XFF85210E00)],
      ),
      OnBoardingItem(
        imagePath: Assets.images.onBording3.path,
        title: "Create Watchlists",
        description:
            "Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.",
        gradientColors: [Color(0XFF4C247100), Color(0XFF4C247100)],
      ),
      OnBoardingItem(
        imagePath: Assets.images.onBording4.path,
        title: "Rate, Review, and Learn",
        description:
            "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
        gradientColors: [Color(0XFF60132100), Color(0XFF60132100)],
      ),
      OnBoardingItem(
        imagePath: Assets.images.onBording5.path,
        title: "Start Watching Now",
        gradientColors: [Color(0XFF2A2C3000), Color(0XFF2A2C3000)],
      ),
    ];
  }

  @override
  Future<void> setOnBoardingCompleted() async {
    await localDataSource.saveCompleted();
  }

  @override
  Future<bool> isOnBoardingCompleted() async {
    return await localDataSource.isCompleted();
  }
}
