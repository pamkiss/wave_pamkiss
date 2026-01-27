import 'package:flutter/material.dart';
import 'package:wave_pamkiss/widget/widget.dart';

import '../models/library_model.dart';

class LibraryItem extends StatelessWidget {
  final LibraryModel resource;
  const LibraryItem({
    super.key, required this.resource
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey.shade200,
          child: Icon(Icons.menu_book, color: Colors.black),
        ),
        title: GestureDetector(
          onTap: () {
            Navigator.push(
              context, MaterialPageRoute(
                builder: (context) =>
                 LibraryDetailPage(resource: resource)));
          },
          child: Text(
            resource.title,
             style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
              decoration: TextDecoration.underline,
              ))),
        subtitle: Text(
          "${resource.course}\n${resource.level}\n${resource.school}"
        ),isThreeLine: true,
        trailing: Icon(Icons.more_vert),
      ),
    );
  }
}