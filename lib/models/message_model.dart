class ChatMessage{
  final String text;
  final bool isMe;
  final String time;

  ChatMessage({
    required this.text,
     required this.isMe,
      required this.time
  });
}

class MessageModel {
  final String name;
  final String message;
  final String time;
  final String image;
  final int unreadCount;
  final List<ChatMessage> chats;

  MessageModel({
    required this.name,
     required this.message,
      required this.time,
       required this.image,
        this.unreadCount = 0,
        this.chats = const [],
  });
}