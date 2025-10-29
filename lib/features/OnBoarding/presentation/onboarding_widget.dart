import 'package:flutter/material.dart';
import 'package:movies/features/OnBoarding/domain/onboarding_item.dart';

class OnboardingWidget extends StatelessWidget {
  final OnBoardingItem item;

  const OnboardingWidget({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Background image
        Image.asset(item.imagePath, fit: BoxFit.cover),

        // Gradient overlay using the gradientColors from the item
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: item.gradientColors ?? [Colors.transparent],
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
            ),
          ),
        ),

        // Title & Description positioned at bottom
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              if (item.description != null && item.description!.isNotEmpty)
                Text(
                  item.description!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                    height: 1.4,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
