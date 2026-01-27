import 'package:flutter/material.dart';
import 'package:wave_pamkiss/widget/widget.dart';

class SetEventsTimePage extends StatefulWidget {
  const SetEventsTimePage({super.key});

  @override
  State<SetEventsTimePage> createState() => _SetEventsTimePageState();
}

class _SetEventsTimePageState extends State<SetEventsTimePage> {
  String? selectedStart;
  String? selectedEnd;

  final List <String> startTimes = [
     "09:00 AM", "10:00 AM", "11:00 AM", "12:00 PM", "01:00 PM"
  ];

  final List<String> endTimes = [
    "01:00 PM", "02:00 PM", "03:00 PM", "04:00 PM", "05:00 PM"
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          color: Colors.black
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "Set event time",
          style: TextStyle(color: Colors.blue),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TimeColumn(
                  label: "Start time",
                   times: startTimes,
                    selected: selectedStart,
                     onSelect: (time) => setState(() => selectedStart = time),
                     ),
                     TimeColumn(
                      label: "End time", 
                      times: endTimes, 
                      selected: selectedEnd,
                       onSelect: (time) => setState(()=> selectedEnd =time),
                       ),
              ],
            ),
            Spacer(),

            SizedBox(width: double.infinity,
            child: ElevatedButton(onPressed: () {
              if (selectedStart != null && selectedEnd != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Event created from $selectedStart to $selectedEnd"),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Please select start and end time")),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              padding: EdgeInsets.symmetric(vertical: 16)
            ),
             child: Text(
              "Create event",
               style: TextStyle(
                fontSize: 16)
                ),
            ),),
          ],
        ),
        ),
    );
  }
}