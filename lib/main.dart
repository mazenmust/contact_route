import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const RouteContactApp());
}

class RouteContactApp extends StatelessWidget {
  const RouteContactApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,

        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.cream,
          brightness: Brightness.dark,
        ),
        fontFamily: 'Arial',
      ),
      home: const SplashScreen(),
    );
  }
}

class AppColors {
  static const background = Color(0xFF29384D);
  static const backgroundDark = Color(0xFF29384D);
  static const cream = Color(0xFFFFF1D4);
  static const red = Color(0xFFF93E3E);
  static const white = Color(0xFFFFF1D4);
  static const muted = Color(0xFFD7C9B0);
}
