import 'package:flutter/material.dart';
import 'package:movies/core/routes/app_route.dart';
import 'package:movies/core/routes/page_routes_name.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movies App',
      theme: ThemeData(),
      initialRoute: PageRoutesName.splashRoute,
      onGenerateRoute: AppRoute.onGenerateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
