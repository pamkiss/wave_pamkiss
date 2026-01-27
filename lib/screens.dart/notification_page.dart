import 'package:flutter/material.dart';
import 'package:wave_pamkiss/data/dummy_data.dart';
import 'package:wave_pamkiss/widget/widget.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
       child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Notification",
            style: TextStyle(
              color: Colors.black,
            ),
          ),
          backgroundColor: Colors.white,
          elevation: 0,
          actions: [
            IconButton( icon: Icon(
              Icons.search,
               color: Colors.black),
              onPressed: () {
                Navigator.push(
                context, MaterialPageRoute(
                  builder: (context) => SearchPage()));},
               ),
          ],
          bottom: TabBar(
            isScrollable: true,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.blue,
            tabs: [
            Tab(text: "All Notification"),
            Tab(text: "Feed"),
            Tab(text: "Event"),
            Tab(text: "Market"),
          ]),
        ),
        body: TabBarView(
          children: [
          ListView(
            children: [
              Padding(padding: EdgeInsets.all(8.0),
              child: Text(
                "Today",
                 style: TextStyle(
                  fontWeight: FontWeight.bold),
                  )),
                   ...todayNotifications.map((n) => NotificationItem(item: n)).toList(),

                   Padding(padding: EdgeInsets.all(8.0),
                   child: Text(
                    "This week",
                     style: TextStyle(
                      fontWeight: FontWeight.bold),
                      ),
                   ),
                   ...weekNotifications.map((n) => NotificationItem(item: n)).toList(),
            ],
          ),
          
             Center(child: Text("Feed Notifications")),

            
             Center(child: Text("Event Notifications")),

           
             Center(child: Text("Market Notifications")),
        ]),
       ));
  }
}