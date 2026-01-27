import 'package:flutter/material.dart';
import 'package:wave_pamkiss/models/models.dart';

class NotificationItem extends StatelessWidget {
  final NotificationItems item;

  const NotificationItem({
    super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: AssetImage(item.profileImage),
        radius: 22,
      ),
      title: Row(
        children: [
          Expanded(
            child: 
          RichText(
            text: TextSpan(
              style: TextStyle(color: Colors.black, fontSize: 14),
              children: [
                TextSpan(
                  text: item.userName,
                  style: TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black
                  ),
                ),
                TextSpan(text: " "),
                TextSpan(
                  text: item.action,
                  style: TextStyle(color: Colors.black),
                )
              ]
            )),),
        ],
      ),
        subtitle: Text(item.time),
        trailing: item.postImage != null
        ? ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.asset(item.postImage!,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          ),
        ) : null,
    );
  }
}