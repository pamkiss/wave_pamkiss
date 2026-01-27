import 'package:flutter/material.dart';

import '../models/events_model.dart';
import '../screens.dart/departmental_events_page.dart';
import '../screens.dart/school_events_page.dart';
import '../screens.dart/social_events_page.dart';
import 'events_card.dart';

class DiscoverSection extends StatelessWidget {
  final String title;
  final List<EventsModel> events;

  const DiscoverSection({
    super.key, required this.title, 
    required this.events
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "title",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(onPressed: () {
              if (title.contains("School")) {
                Navigator.push(
                  context, MaterialPageRoute(builder: (_) => SchoolEventsPage()),
                  );
              } else if (title.contains("Department")) {
                Navigator.push(context, MaterialPageRoute(builder: (_) => DepartmentalEventsPage()),
                );
              } else if (title.contains("Social")) {
                Navigator.push(context,MaterialPageRoute(builder: (_) => SocialEventsPage()));
              }
            },
             child: Text("See all"))
          ],
        ),
        SizedBox(height: 8),
        Column(
          children: events.take(1).map((event) => EventsCard(event: event)).toList(),
        ),
      ],
    );
  }
}