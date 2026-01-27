import 'package:flutter/material.dart';
import 'package:wave_pamkiss/data/dummy_video.dart';

import 'video_card.dart';

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Videos", style: TextStyle(color: Colors.black),),
        actions: [Icon(Icons.search, color: Colors.blue,)],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: dummyVideos.length,
        itemBuilder: (context, index){
          return VideoCard(video: dummyVideos[index]);
        }),
    );
  }
}