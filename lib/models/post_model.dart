import 'package:meta/meta.dart';
import 'package:wave_pamkiss/models/models.dart';

class Post {
  final String userName;
  final String avatarUrl;
  final String caption;
  final String timeago;
  final String imageUrl;
  final int likes;
  final int comments;
  final int shares;

  Post({
    required this.userName,
    required this.avatarUrl,
     required this.caption,
      required this.timeago,
       required this.imageUrl,
        required this.likes, 
        required this.comments, 
        required this.shares,   
        });
}