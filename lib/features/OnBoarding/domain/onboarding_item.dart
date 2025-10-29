import 'package:flutter/animation.dart';

class OnBoardingItem {
  final String imagePath;
  final String title;
  final String? description;
  final List<Color>? gradientColors;

  OnBoardingItem({
    required this.imagePath,
    required this.title,
    this.description,
    this.gradientColors,
  });
}
