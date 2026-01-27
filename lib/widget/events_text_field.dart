import 'package:flutter/material.dart';

class EventsTextField extends StatelessWidget {
  final String label;
  final String hint;
  final int maxLines;
  const EventsTextField({
    super.key, required this.label, 
    required this.hint, 
     this.maxLines = 1,
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
          fontWeight: FontWeight.bold, color: Colors.black87
        ),),
        SizedBox(height: 6),
        TextField(
          maxLength: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey.shade200,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }
}