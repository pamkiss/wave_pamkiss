import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/phonesignup_screen.dart';
import 'package:wave_pamkiss/widget/customTextField.dart';


class SignupScreen extends StatefulWidget {
  
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formkey = GlobalKey<FormState>();


  final TextEditingController fullnameController = TextEditingController();
  final TextEditingController schoolnameController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 24),
            child: Form(
              key: _formkey,
              child: ListView(
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Sign up",
                         style: TextStyle(
                          fontSize: 22, 
                          fontWeight: FontWeight.w600,
                          ),
                          ),
                          IconButton(onPressed: () {
                            Navigator.pop(context);
                          },
                           icon: Icon(
                            Icons.close, color: Colors.blue,))
                    ],
                  ),
                  SizedBox(height: 24),
                  Text("FullName"),
                  SizedBox(height: 8),
                   CustomTextFormField(
                    label: "Surname First",
                    controller: fullnameController,
                    validationText: "Please enter your surname",
                    
                    ),
              
                  SizedBox(height: 16),
              
                  Text("School Name"),
                  SizedBox(height: 8),
              
                    CustomTextFormField(
                    label: "Enter school name",
                    controller: schoolnameController,
                    validationText: "Please enter your school name",
                    ),
              
               
                  SizedBox(height: 16),
              
                   Text("Department"),
                  SizedBox(height: 8),
              
                  CustomTextFormField(
                    label: "08140294824",
                    controller: departmentController,
                    validationText: "Please enter your department",
                    ),
              
                  SizedBox(height: 16),
                   Text("School Website URL"),
                  SizedBox(height: 8),
              
                  CustomTextFormField(
                    label: "Enter your school web link",
                    controller: websiteController,
                    validationText: "Please enter your school name",
                    ),
                  
                  SizedBox(height: 35),
                  SizedBox(width: double.infinity,
                  child: ElevatedButton(onPressed: () {
                    if (_formkey.currentState!.validate()) {
                          
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Processing Data...')),
                          );
                          Navigator.push(context, MaterialPageRoute(builder: (_) => PhonesignupScreen()));
                        }
                  },
                
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF3478F6),
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)
                    )
                  ), 
                  child: Text("Proceed"),
                  ),),
                  SizedBox(height: 24),
                 
              
                ],
              ),
            ),
            ),
            
      ),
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
    borderRadius:BorderRadius.circular(8))
  );
}

