// main.dart
import 'package:flutter/material.dart';
import 'package:flutter_application_1/core/theme/app_theme.dart';
import 'package:flutter_application_1/router/app_router.dart';

void main() {
  runApp(MyApp());
}

// app.dart
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      theme: AppTheme.lightTheme,
      title: 'Waymo',
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
