import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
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