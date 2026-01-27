import 'package:flutter/material.dart';
import 'package:wave_pamkiss/widget/widget.dart';

class PostResourcesPage extends StatelessWidget {
  const PostResourcesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Library",
          style: TextStyle(
            color: Colors.black,
          ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey,
              child: Icon(Icons.book, color: Colors.white, size: 40),
            ),
            SizedBox(height: 8),
            Text("5.4MB", style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

             CustomTxtField(label: "Title", hint: "Electronics"),
             CustomTxtField(label: "Category", hint: "Electronics"),
             CustomTxtField(label: "Department", hint: "Mechanical Engineering"),
             CustomTxtField(label: "Level", hint: "200 level"),
             CustomTxtField(label: "University", hint: "University of Lagos"),
             CustomTxtField(label: "Contributor's Name", hint: "Mr Intellectual"),
             CustomTxtField(label: "Resource Description", hint: "(Optional)", maxLines: 3),
           
           SizedBox(height: 24),
           ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              minimumSize: Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              ),
              icon: Icon(Icons.cloud_upload_outlined, color: Colors.white),
            label: Text(
              "Publish",
              style: TextStyle(color: Colors.white),
            ),
            onPressed: (){},
             ),

          ],
        ),
      ),
    );
  }
}