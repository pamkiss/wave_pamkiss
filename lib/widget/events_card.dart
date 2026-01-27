import 'package:flutter/material.dart';

import '../models/events_model.dart';

class EventsCard extends StatelessWidget {
  final EventsModel event;

  const EventsCard({
    super.key,
     required this.event
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Padding(padding: EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                event.title,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              IconButton(onPressed: () {},
               icon: Icon(Icons.add_circle_outline),
              ),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.place, size: 18, color: Colors.grey),
              SizedBox(width: 6),
              Text(event.location),
            ],
          ),
          SizedBox(height: 4),
          Row(
            children: [
              Icon(Icons.access_time, size: 18, color: Colors.grey),
              SizedBox(width: 6),
              Text(
                event.time,
                style: TextStyle(fontWeight: FontWeight.bold),
              )
            ],
          ), 
          SizedBox(height: 8),
          Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundImage: AssetImage(event.authorImage),
              ),
              SizedBox(width: 8),
              Text(event.author),
              Spacer(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  event.tag,
                  style: TextStyle(
                    color: Colors.black,
                  ),
                ),
              )
            ],
          )
        ],
      ),
      ),
    );
  }
}