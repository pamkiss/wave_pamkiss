import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wave_pamkiss/config/palette.dart';
// import 'package:wave_pamkiss/screens.dart/Welcome_screen.dart';
// import 'package:wave_pamkiss/screens.dart/home_screen.dart';
import 'package:wave_pamkiss/screens.dart/nav_screen.dart';
// import 'package:wave_pamkiss/screens.dart/onboarding_screen.dart';
// import 'package:wave_pamkiss/screens.dart/signup_screen.dart';




void main() {
  runApp(
    ProviderScope(
      child: MyApp()
      ),
    );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      primarySwatch: Colors.blue,
      visualDensity: VisualDensity.adaptivePlatformDensity,
      scaffoldBackgroundColor: Palette.Scaffold,
    ),
    home: NavScreen()
   );
  }
}
