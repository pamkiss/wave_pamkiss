import 'package:flutter/material.dart';

class EventsDateField extends StatelessWidget {
  final String label;
  final String hint;
  const EventsDateField({
    super.key,
     required this.label, 
     required this.hint});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold, color: Colors.black87
          ),
        ),
        SizedBox(height: 6),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: Colors.grey.shade200,
            suffixIcon: Icon(Icons.calendar_today),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none
              ),
              ),
              onTap: () {
                showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                 firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
              },
            ),
            SizedBox(height: 16),       
      ],
    );
  }
}