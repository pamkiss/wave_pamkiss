
import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/library_page.dart';

class BuildTopButton extends StatelessWidget {
  const BuildTopButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 16.0, vertical: 12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSingleButton(
              icon: Icons.storefront,
              label: "Market",
              onTap: () {},
            ),
            _buildSingleButton(
              icon: Icons.library_books,
              label: "Library",
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => LibraryPage()));
              },
            )
                ],),
    );
  }
}

class _buildSingleButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _buildSingleButton({
    required this.icon,
     required this.label, 
     required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(child: GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16),
        margin: EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.blue),
            SizedBox(height: 8),
            Text(label, style: TextStyle(fontWeight: FontWeight.w500),)
          ],
        ),
      ),
    ));
  }
}