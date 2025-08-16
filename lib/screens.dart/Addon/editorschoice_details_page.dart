import 'package:flutter/material.dart';

class EditorschoiceDetailsPage extends StatelessWidget {
  final String imagePath;
  final String name;
  const EditorschoiceDetailsPage({
    super.key, 
    required this.imagePath,
     required this.name
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(imagePath, fit: BoxFit.cover),
            SizedBox(height: 16),
            Padding(padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              name, 
              style: TextStyle(
                fontSize: 20,
                 fontWeight: FontWeight.bold),
            ),
            ),
            Padding(padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              "Lorem ipsum dolor sit amet, consectetur adipiscing elit. "
                "Est facilisi sem proin sed tellus non elementum sagittis dolor.",
                style: TextStyle(fontSize: 14, color: Colors.black54),
            ),)
          ],
        ),
      ),
    );
  }
}