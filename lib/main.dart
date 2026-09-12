import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const CarCarMyanmarApp());
}

class CarCarMyanmarApp extends StatelessWidget {
  const CarCarMyanmarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CarCarMyanmar',
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}