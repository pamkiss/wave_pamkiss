import 'package:flutter/material.dart';

import '../models/video_items.dart';
import '../screens.dart/video_detail_page.dart';

class VideoCard extends StatelessWidget {
  final Video video;
  const VideoCard({
    super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
         MaterialPageRoute(
          builder: (_) => VideoDetailPage(video: video),
           )),
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      video.thumbnail,
                       height: 200,
                       width: double.infinity, 
                       fit: BoxFit.cover),
                  ),
                  Positioned(
                    bottom: 8,
                    left: 8,
                    child: Container(
                      color: Colors.black54,
                      padding: EdgeInsets.symmetric(horizontal: 6,vertical: 2),
                      child: Text(
                        video.durations, 
                        style: TextStyle(
                        color: Colors.white, fontSize: 12),
                        ),
                  )),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  CircleAvatar(child: Text("W")),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "${video.uploader} .${video.timeago}",
                      style: TextStyle(fontWeight: FontWeight.w500),
                    )),
                    Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: 12),
            ],
           ),
    );
  }
}