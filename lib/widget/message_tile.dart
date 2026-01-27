import 'package:flutter/material.dart';

import '../models/message_model.dart';

class MessageTile extends StatelessWidget {
  final MessageModel message;

  const MessageTile({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage(message.image),
        radius: 25,
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(message.name, style: TextStyle(fontWeight: FontWeight.bold)),
          Text(
            message.time,
            style: TextStyle(color: Colors.grey, fontSize: 12),
          )
        ],
      ),
      subtitle: Text(
        message.message,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: message.unreadCount > 0 
      ? CircleAvatar(
        radius: 12,
        backgroundColor: Colors.blue,
        child: Text(
          "${message.unreadCount}",
          style: TextStyle(color: Colors.white, fontSize: 12),
        ),
      )
      : null,
    );
  }
}