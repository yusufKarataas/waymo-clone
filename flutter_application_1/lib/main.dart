// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/core/theme/colors.dart';
import 'package:flutter_application_1/presentation/pages/home_page.dart';
import 'package:flutter_application_1/router/app_router.dart';

void main() {
  runApp(MyApp());
}

// app.dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.background2,
      ),
    );

    /*MaterialApp.router(
      theme: AppTheme.lightTheme,
      title: 'Waymo',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );*/
  }
}
