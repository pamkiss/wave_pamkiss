import 'package:flutter/material.dart';

import '../data/dummy_event.dart';
import 'events_item.dart';

class EventsTab extends StatelessWidget {
  const EventsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
            padding: EdgeInsets.all(16),
            children: [
              Text(
                "Tuesday July 27, 2020",
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
              ),
              SizedBox(height: 12),
              ...myEvents.map((event)=> EventsItem(event:event)).toList(),
            ],
    );
  }
}