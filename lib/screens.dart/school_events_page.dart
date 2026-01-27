import 'package:flutter/material.dart';

import '../data/dummy_discover.dart';
import '../widget/events_card.dart';

class SchoolEventsPage extends StatelessWidget {
  const SchoolEventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("School Events"),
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
        itemCount: schoolEvents.length,
        itemBuilder: (context, index) {
          return EventsCard(event: schoolEvents[index]);
        }),
    );
  }
}