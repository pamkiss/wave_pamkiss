class Video {
  final String thumbnail;
  final String title;
  final String uploader;
  final String timeago;
  final String durations;
  final int views;
  final int likes;
  final int comments;

  Video({
    required this.durations,
    required this.thumbnail, 
    required this.title,
     required this.uploader,
      required this.timeago,
       required this.views,
        required this.likes,
         required this.comments,
  });
}