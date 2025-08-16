import 'package:flutter/material.dart';
import 'package:wave_pamkiss/data/dummy_data.dart';
import 'package:wave_pamkiss/widget/post_card.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(12.0),
      itemCount: posts.length,
       itemBuilder: (context, index){
      final post = posts[index];
      return PostCard(post: post);
    });
  }
  
}