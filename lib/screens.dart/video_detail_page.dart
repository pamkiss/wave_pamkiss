import 'package:flutter/material.dart';
import 'package:wave_pamkiss/models/video_items.dart';

class VideoDetailPage extends StatelessWidget {
  final Video video;

  const VideoDetailPage({super.key, 
  required this.video
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(video.title),
        actions: [Icon(Icons.share)],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              video.thumbnail, 
              height: 200, 
              width: double.infinity, 
              fit: BoxFit.cover),
            ),
            SizedBox(height: 8),
            Text(video.title,
             style: TextStyle(
              fontSize: 18, 
              fontWeight: FontWeight.bold),),
              SizedBox(height: 8),
              Row(
                children: [
                  Text("${video.views} views . ${video.likes} likes"),
                  Spacer(),
                  ElevatedButton(onPressed: () {}, child: Text(
                    "Subscribe",
                     style: TextStyle(
                      color: Colors.black,
                       fontWeight: FontWeight.bold,
                       ),)),
                ],
              ),
              Divider(height: 32),
              Text("comments", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              ...List.generate(5, (i) => ListTile(
                leading: CircleAvatar(child: Text("W")),
                title: Text("Wole Majekodunmi"),
                subtitle: Text("I'd like to make enquiary concerning the label of school premises"),
              )),
        ],
      ),
    );
  }
}