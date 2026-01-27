import 'package:flutter/material.dart';

import '../widget/events_button.dart';
import '../widget/events_date_field.dart';
import '../widget/events_text_field.dart';

class CreateEventsPage extends StatelessWidget {
  const CreateEventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          color: Colors.black,
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "+Create Event",
          style: TextStyle(color: Colors.blue),
          ),
          centerTitle: false,
      ),
      body: Padding(padding: EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             EventsTextField(label: "Name of event", hint: "Raging competition"),
              EventsTextField(label: "Venue", hint: "Astroworld"),
              EventsDateField(label: "Set event date", hint: "July 27, 2020"),
              EventsTextField(label: "Event Tag", hint: "#Party"),
              EventsTextField(label: "Tag people", hint: "@Username"),
              EventsTextField(label: "Event Privacy", hint: "Public"),
              EventsTextField(label: "Event Description", hint: "(Optional)", maxLines: 3),
              SizedBox(height: 20),
              EventsButton(text: "Proceed to set time"),
          ],
        ),
      ),
      ),
    );
  }
}