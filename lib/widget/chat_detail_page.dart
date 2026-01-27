import 'package:flutter/material.dart';

import '../models/message_model.dart';

class ChatDetailPage extends StatefulWidget {
  final MessageModel contact;
  const ChatDetailPage({super.key, required this.contact});

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  final TextEditingController _controller = TextEditingController();
  late List<ChatMessage>  _message = [];
  
  @override
  void initState() {
    super.initState();
    _message = List.from(widget.contact.chats);
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return; 

    setState(() {
      _message.add(
        ChatMessage(
          text: _controller.text.trim(), 
          isMe: true,
           time: "Now",
           )
      );
      _controller.clear();
    });

    Future.delayed(Duration (seconds: 1), (){
      setState(() {
        _message.add(
          ChatMessage(
            text: "Got it 👍 ", 
            isMe: false, 
            time: "Now",
            )
        );
      });
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
          ),
          title: Row(
            children: [
              CircleAvatar(
                backgroundImage: AssetImage(widget.contact.image),
                radius: 18,
              ),
              SizedBox(width: 8),
              Text(
                widget.contact.name,
                style: TextStyle(color: Colors.black, fontSize: 16),
              ),
            ],
          ),
           ),
           body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: _message.length,
                  itemBuilder: (context, index){
                   final chat = _message[index];
                   return Align(
                    alignment: chat.isMe
                     ? Alignment.centerRight
                     : Alignment.centerLeft,
                     child: Container(
                      margin: EdgeInsets.symmetric(vertical: 4),
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: chat.isMe ?
                         Colors.blue : Colors.grey[200],
                         borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        chat.text,
                        style: TextStyle(
                          color: chat.isMe ? Colors.white: Colors.black,
                        )
                        ),
                      ),
                     );
                   }
                  )
                 ),
                 Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  color: Colors.white,
                  child: Row(
                    children: [
                      Expanded(child: TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          hintText: "Type a message...",
                          border: InputBorder.none,
                        ),
                      )),
                      IconButton(
                        icon: Icon(Icons.send, color: Colors.blue),
                        onPressed: _sendMessage,
                         ),
                    ],
                  ),
                 )
                ],
            ),
      );
  }
}