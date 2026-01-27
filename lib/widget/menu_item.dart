import 'package:flutter/material.dart';

class MenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color bgColor;
  final VoidCallback? onTap;
  const MenuItem({
    super.key, 
    required this.icon,
     required this.title,
      required this.bgColor,
       this.onTap
      });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 30, color: Colors.blue),
              SizedBox(height: 8),
              Text(title, style: TextStyle(fontWeight: FontWeight.w500),)
            ],
          ),
        ),
      ),
    );
  }
}