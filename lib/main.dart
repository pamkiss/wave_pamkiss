import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/Welcome_screen.dart';
import 'package:wave_pamkiss/screens.dart/home_screen.dart';
import 'package:wave_pamkiss/screens.dart/onboarding_screen.dart';
import 'package:wave_pamkiss/screens.dart/signup_screen.dart';




void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen()
   );
  }
}
