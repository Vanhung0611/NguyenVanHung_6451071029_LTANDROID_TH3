// lib/app/Myapp.dart

import 'package:flutter/material.dart';
import '../features/profile/screens/profile_screen.dart';

class AppColors {
  static const Color icon       = Color(0xFF130160);
  static const Color button     = Color(0xFFFF9228);
  static const Color background = Color(0xFFE5E5E5);
  static const Color item       = Color(0xFFFFFFFF);
}

class AppConstants {
  static const double radius = 12;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.icon),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}