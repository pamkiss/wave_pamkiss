import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/verification_screen.dart';
import 'package:wave_pamkiss/widget/customTextField.dart';

class PhonesignupScreen extends StatefulWidget {
  const PhonesignupScreen({super.key});

  @override
  State<PhonesignupScreen> createState() => _PhonesignupScreenState();
}

class _PhonesignupScreenState extends State<PhonesignupScreen> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24),
            child: Form(
              key: _formkey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Sign up",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                        ),),
                        IconButton(onPressed: () {
                          Navigator.pop(context);
                        },
                         icon: Icon(
                          Icons.close, color: Colors.blue,))
                    ],
                  ),
                  SizedBox(height: 24),
                  Text("Phone number"),
                  SizedBox(height: 8),
                  TextFormField(
                    controller: phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(),
                      validator: (value) {
                      if (value == null || value.isEmpty || value.length < 10) {
                        return 'Enter a valid phone number';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24),
                  
                  Center(
                      child: GestureDetector(
                        onTap: () {},
                        child: Text.rich(
                          TextSpan(
                            text: 'Or sign up with',
                            children: [
                              TextSpan(
                                text: 'Email Address',
                                style: TextStyle(
                                  color: Color(0XFF3478F6),
                                  fontWeight: FontWeight.w500,
                                )
                              )
                            ]
                          )
                        )
                      ),
                  ),
                  Spacer(),
                  SizedBox(width: double.infinity,
                  child: ElevatedButton(onPressed: () {
                    if(_formkey.currentState!.validate()){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => VerificationScreen(phoneNumber: phoneController.text.trim())));
                    }
                  }, 
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0XFF3478F6),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: Text(
                    "Proceed",
                  )
                  ),),
                  Spacer(),
                  SizedBox(height: 24),
                ],
              ),
            ),
            )),
    );
  }
}



InputDecoration inputDecoration(String hint){
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: Color(0XFFF2F2F2),
    border: OutlineInputBorder(
      borderSide: BorderSide.none,
      borderRadius: BorderRadius.circular(8)
    )
  );
}