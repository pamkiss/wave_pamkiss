import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/password_screen.dart';

class VerificationScreen extends StatefulWidget {
  final String phoneNumber;
  const VerificationScreen({super.key, required this.phoneNumber});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController codeController= TextEditingController();

  int countdown = 24;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 1),tickTimer);
  }
  void tickTimer(){
    if(countdown > 0){
      setState(() {
        countdown--;
      });
      Future.delayed(Duration(seconds: 1), tickTimer);
    }
  }

  void verifyCode() {
    if(_formKey.currentState!.validate()){
      Navigator.push(
        context, MaterialPageRoute(builder: (_)=> PasswordScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
    backgroundColor: Colors.white,
    body: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 60),
              Text(
                "Sign Up",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),),
                SizedBox(height: 16),
                TextFormField(
                controller: codeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  hintText: "Confirmation code",
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Enter the confirmation code';
                  }
                  if (value.length < 4) {
                    return 'Code too short';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
                Row(
                  children: [
                    Text("Didn't receive the code"),
                    Text(
                      countdown > 0? "Resend(${countdown}s)": "Resend",
                      style: TextStyle(color: Colors.blue),
                    )
                  ],
                ),
                SizedBox(height: 24),
                SizedBox(width: double.infinity,
                child: ElevatedButton(onPressed: verifyCode, 
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                child: Text("Next"),)
                )

          
            ],
          
          ),
        ),)
    );
  }
}