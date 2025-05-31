import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/login_screen.dart';
import 'package:wave_pamkiss/screens.dart/signup_screen.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            SizedBox(height: 40),
            Center(child: Image.asset(
              "assets/manie.png", height: 250),
              ),
              SizedBox(height: 30),
              Text(
                "Welcome to Scoodent",
                 style: TextStyle(
                  fontSize: 23,
                   fontWeight: FontWeight.bold,
                   ),),
                   SizedBox(height: 12),
                   Text(
                    "Amet minim mollit non deserunt ullamco est sit aliqua dolor do amet sint. Velit .",
                    style: TextStyle(fontSize: 15, 
                    color: Colors.grey[600]), 
                    textAlign: TextAlign.center,
                    ),
                    Spacer(),
                    SizedBox(width: double.infinity,
                    child: ElevatedButton(onPressed: () {
                      Navigator.push(
                        context, MaterialPageRoute(
                          builder: (context) => SignupScreen()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0XFFF3478F6),
                       padding: EdgeInsets.symmetric(vertical: 16),
                       foregroundColor: Colors.white,
                       shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                       )),
                     child: Text(
                      "Sign up"
                      ),

                     ),),SizedBox(height: 16),
                     SizedBox(width: double.infinity,
                     child: OutlinedButton(onPressed: () {
                      Navigator.push(
                        context, MaterialPageRoute(
                          builder: (context) => LoginScreen())
                      );
                     },
                     style: OutlinedButton.styleFrom(backgroundColor: Color(0XFFF5F7FA), 
                     foregroundColor: Colors.black, padding: EdgeInsets.symmetric(vertical: 16),
                     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10),
                     )),
                      child: Text(
                        "Log in",
                        )),),
                        Spacer(),
          ],
        ),
        ),
      ),
    );
  }}