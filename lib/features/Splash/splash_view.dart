import 'package:flutter/material.dart';
import 'package:movies/core/Theme/color_pallate.dart';
import 'package:movies/core/routes/page_routes_name.dart';
import 'package:movies/gen/assets.gen.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacementNamed(
          PageRoutesName.onBoardingRoute);
    });
  }

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.of(context);
    return Scaffold(
      backgroundColor: ColorPallate.ScaffoldBackGroundColor,
      body: Center(
        child: Assets.images.appImg.image(
          height: mediaQuery.size.height * 0.5,
        ),
      ),
    );
  }
}
