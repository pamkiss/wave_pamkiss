import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/create_events_page.dart';

// import '../data/dummy_event.dart';
// import '../widget/Events_item.dart';
import '../widget/events_tab.dart';
import 'discover_page.dart';

class EventsPage extends StatefulWidget {
  const EventsPage({super.key});

  @override
  State<EventsPage> createState() => _EventsPageState();
}

class _EventsPageState extends State<EventsPage>
with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.addListener((){
      setState(() {
        
      });
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       backgroundColor: Colors.white,
       elevation: 0,
       leading: IconButton(
         icon: Icon(
           Icons.arrow_back,
            color: Colors.black,
            ),
         onPressed: () => Navigator.pop(context),
          ),
          title: Text(
           "Event",
            style: TextStyle(
             color: Colors.black)),
             actions: [
               IconButton(
                 icon: Icon(Icons.search,
                  color: Colors.black),
                 onPressed: () {}, 
               ),
             ],
             bottom: TabBar(
              controller: _tabController,
               labelColor: Colors.blue,
               unselectedLabelColor: Colors.grey,
               indicatorColor: Colors.blue,
               tabs: [
                 Tab(text: "My Events"),
                 Tab(text: "Discover"),
               ]),
     ),
     body: TabBarView(
      controller: _tabController,
      children: [
        EventsTab(),
        DiscoverPage(),
      ],
     ),
     floatingActionButton: _tabController.index ==0
      ? FloatingActionButton(
       onPressed: () {
         Navigator.push(
           context, 
         MaterialPageRoute(
           builder: (context)=> CreateEventsPage()),);
       },
       child: Icon(Icons.add),
      ) : null,
          );
  }
}