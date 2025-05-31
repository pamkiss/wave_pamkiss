import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  bool _obscurePassword = true;

  void _login() {
    if(_formKey.currentState!.validate()){
      Navigator.push(context, MaterialPageRoute(builder: (_)=>HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
           Text(
            "Log in",
            style: TextStyle(
              fontSize: 24,
               fontWeight: FontWeight.bold
               ),
           ), 
           IconButton(onPressed: () {
            Navigator.pop(context);
           },
            icon: Icon(
            Icons.close, color: Colors.blue,))
           ],
              ),
           SizedBox(height: 20),
            TextFormField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: "Username"
              ),
              validator: (value) => value == null
              || value.isEmpty ? 'Enter your username': null,
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: "Password",
                suffixIcon: IconButton(onPressed: () {
                  setState(() {
                    _obscurePassword=! _obscurePassword;
                  });
                },
                 icon: Icon(_obscurePassword ? 
                 Icons.visibility_off : Icons.visibility,
                 )),
              ),
              validator: (value) {
                if (value == null || value.length<8) {
                return "Minimum 8 characters";
                }
                return null;
              }
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(onPressed: () {}, 
              child: Text("Forgot password?"),),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: _login, child: Text("Login")),
            ),
            
          
            

            ]
          ),
        ),),
      ),
    );
  }
}