import 'package:flutter/material.dart';
import 'package:test_1/core/theme/app_theme.dart';
import 'package:test_1/pages/home/home_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Bluetooth App",
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
