import 'package:flutter/material.dart';

import '../data/dummy_discover.dart';
import '../widget/events_card.dart';

class SocialEventsPage extends StatelessWidget {
  const SocialEventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Departmental Events"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        actions: [
               IconButton(
                 icon: Icon(Icons.search,
                  color: Colors.black),
                 onPressed: () {}, 
               ),
             ],
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: socialEvents.length,
        itemBuilder: (context, index) {
          return EventsCard(event: socialEvents[index]);
        }),
 
    );
  }
}