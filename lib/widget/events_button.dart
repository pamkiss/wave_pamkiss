import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/set_events_time_page.dart';

class EventsButton extends StatelessWidget {
  final String text;
  const EventsButton({
    super.key,
     required this.text});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: double.infinity,
    child: ElevatedButton(onPressed: () {
      Navigator.push(
        context,
         MaterialPageRoute(builder: (context)=> SetEventsTimePage()));
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue,
      padding: EdgeInsets.symmetric(vertical: 16),
    ),
     child: Text(text, style: TextStyle(fontSize: 16, color: Colors.white),)),);
  }
}