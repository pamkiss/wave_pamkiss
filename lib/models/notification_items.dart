class NotificationItems {
  final String userName;
  final String action;
  final String time;
  final String profileImage;
  final String? postImage;

  NotificationItems({
    required this.userName, 
    required this.action,
     required this.time, 
     required this.profileImage,
       this.postImage
  });

  
}