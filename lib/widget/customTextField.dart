import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/signup_screen.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    required this.label,
    this.validationText,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String label;
  final String? validationText;
  final String? keyboardType;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
     controller: controller,
     decoration: inputDecoration(label),
     validator: (value) {
       if (value == null || value.isEmpty) {
         return validationText;
       }
       return null;
     },
                    );
  }
}