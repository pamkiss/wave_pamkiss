import 'package:flutter/material.dart';
import 'package:wave_pamkiss/widget/widget.dart';

import '../models/models.dart';
import '../widget/message_tile.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final messages = [
      MessageModel(
        name: "Wole Majekodunmi",
        message: "Velit officia consequat sunt nostrud amet.",
        time: "45 min ago",
        image: "assets/Ellipse 3(1).png",
        unreadCount: 1,
      ),
      MessageModel(
        name: "Darlene Robertson",
        message: "Velit officia consequat sunt nostrud amet.",
        time: "1 hour ago",
        image: "assets/Component 49.png",
        unreadCount: 1,
      ),
      MessageModel(
        name: "Jerome Bell",
        message: "Velit officia consequat sunt nostrud amet.",
        time: "1 hour ago",
        image: "assets/Component 52.png",
        unreadCount: 1,
      ),
      MessageModel(
        name: "Brooklyn Simmons",
        message: "Velit officia consequat sunt nostrud amet.",
        time: "2 days ago",
        image: "assets/Component 55.png",
        unreadCount: 1,
      ),
      MessageModel(
          name: "Albert Flores",
          message: "Velit officia consequat sunt nostrud amet.",
          time: "3 days ago",
          image: "assets/Component 49.png",
          unreadCount: 1,
          ),
          MessageModel(
            name: "Annette Black",
             message: "Velit officia consequat sunt nostrud amet.",
              time: "1 week ago",
               image: "assets/Component 58.png",
                unreadCount: 1,
                ),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,
           color: Colors.black,),
          onPressed: () => Navigator.pop(context),
         ),
         title: Text(
          "Message", 
          style: TextStyle(
            color: Colors.black),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.search, color: Colors.white),
                onPressed: () {},
                ),
            ],
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: messages.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                 MaterialPageRoute(builder: (_) => ChatDetailPage(contact: messages[index]),
                 ));
            },
            child: MessageTile(message: messages[index]));
        },
         separatorBuilder: (context, index) => Divider(),
         ),
    );
  }
}
