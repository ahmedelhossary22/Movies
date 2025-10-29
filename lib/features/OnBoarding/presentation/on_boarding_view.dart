import 'package:flutter/material.dart';
import 'package:movies/core/Theme/color_pallate.dart';
import 'package:movies/features/OnBoarding/domain/onboarding_item.dart';
import 'package:movies/features/OnBoarding/presentation/onboarding_viewmodel.dart';
import 'package:movies/features/OnBoarding/presentation/onboarding_widget.dart';

class OnBoardingView extends StatefulWidget {
  final OnboardingViewModel viewmodel;

  const OnBoardingView({super.key, required this.viewmodel});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  final PageController _controller = PageController();
  int _currentPage = 0;
  List<OnBoardingItem> items = [];

  @override
  void initState() {
    super.initState();
    widget.viewmodel.loadItems().then((value) {
      setState(() => items = value);
    });
  }

  void _nextPage() {
    if (_currentPage < items.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      widget.viewmodel.finish();
      // Navigator.of(context).pushReplacementNamed(PageRoutesName.splashRoute);
    }
  }

  void _prevPage() {
    if (_currentPage > 0) {
      _controller.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPallate.ScaffoldBackGroundColor,
      body: SafeArea(
        child: items.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : Stack(
                children: [
                  PageView.builder(
                    controller: _controller,
                    itemCount: items.length,
                    onPageChanged: (index) =>
                        setState(() => _currentPage = index),
                    itemBuilder: (context, index) =>
                        OnboardingWidget(item: items[index]),
                  ),

                  /// ---- Bottom Full-Width Box ----
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.85),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            items[_currentPage].title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: ColorPallate.TextColor,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (items[_currentPage].description != null &&
                              items[_currentPage].description!.isNotEmpty)
                            Text(
                              items[_currentPage].description!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                                height: 1.4,
                              ),
                            ),
                          const SizedBox(height: 30),

                          SizedBox(
                            width: double.infinity,
                            height: 45,
                            child: ElevatedButton(
                              onPressed: _nextPage,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorPallate.ButtonColor,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                _currentPage == items.length - 1
                                    ? 'Finish'
                                    : 'Next',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (_currentPage > 0)
                            SizedBox(
                              width: double.infinity,
                              height: 45,
                              child: OutlinedButton(
                                onPressed: _prevPage,
                                style: OutlinedButton.styleFrom(
                                  side: BorderSide(
                                    color: ColorPallate.ButtonColor,
                                  ),
                                  foregroundColor: ColorPallate.ButtonColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: const Text(
                                  'Back',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
