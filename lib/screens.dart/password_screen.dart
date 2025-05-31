import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/login_screen.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _PasswordController = TextEditingController();
   bool _obscureText = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(padding: EdgeInsets.all(20),
       child: Form(
        key: _formKey,
         child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Complete your registration",
            style: TextStyle(fontSize: 16)
            ),
            SizedBox(height: 5),
            Text("Pick a password",
            style: TextStyle(fontSize: 18, 
            fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 30),
            Text(
              "Password",
              ),
              SizedBox(height: 8),
              TextFormField(
                controller: _PasswordController,
                obscureText: _obscureText,
                decoration: InputDecoration(
                  hintText: "kidcudi%&887",
                  suffixIcon: IconButton(
                    onPressed: (){
                      setState(() {
                        _obscureText=! _obscureText;
                      });
                    }, 
                    icon: Icon(
                      _obscureText ? Icons.visibility_off :Icons.visibility,
                  )),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
                validator: (value) {
                  if (value == null || value.length<8){
                    return"password must be at least 8 characters";
                  }
                  return null;
                },
              ),
              SizedBox(height: 8),
              Text(
                "Must be 8 character long",
                style: TextStyle(color: Colors.grey),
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
                  onPressed: () {
                    if(_formKey.currentState!.validate()){
                      Navigator.push(context, MaterialPageRoute(builder: (_)=> LoginScreen()));
                    }
                  }, 
                  child: Text("Finish")),
              )
              
              
          ],
         ),
       ),),
    );
  }
}