import 'package:flutter/material.dart';

class TimeColumn extends StatelessWidget {
  final String label;
  final List<String> times;
  final String? selected;
  final Function(String) onSelect;
  const TimeColumn({
    super.key, 
    required this.label,
     required this.times,
      required this.selected, 
      required this.onSelect
      });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        ...times.map((time) {
          final isSelected = selected == time;
          return GestureDetector(
            onTap: () => onSelect(time),
            child: Container(
              margin: EdgeInsets.symmetric(vertical: 4),
              padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
              decoration: BoxDecoration(
                color: isSelected ? Colors.blue : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(time,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black54,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),),
            ),
          );
        }).toList(),
      ],
    );
  }
}