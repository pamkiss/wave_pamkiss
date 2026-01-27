import 'package:flutter/material.dart';
import 'package:wave_pamkiss/data/dummy_data.dart';
import 'package:wave_pamkiss/models/models.dart';
import 'package:wave_pamkiss/models/notification_items.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = "";

  List <NotificationItems> get filteredUsers {
    if (query.isEmpty) return allUsers;
    return allUsers
    .where((user) => 
    user.userName.toLowerCase().contains(query.toLowerCase())).toList();
  }
  @override
  Widget build(BuildContext context) {
   return DefaultTabController(length: 4,
    child: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: TextField(
          onChanged: (val){
            setState(() {
              query = val;
            });
          },
          decoration: InputDecoration(
            hintText: "Search",
            prefixIcon: Icon(Icons.search),
            suffixIcon: GestureDetector(
              onTap: () {
                setState(() {
                  query = "";
                });
              },
            child: Icon(Icons.close),
            ),
            border: InputBorder.none
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context),
           child: Text(
            "Cancle",
            style: TextStyle(color: Colors.black),
            ))
        ],
        bottom: TabBar(
          labelColor: Colors.blue,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.blue,
          tabs:[
            Tab(text: "people"),
            Tab(text: "Event"),
            Tab(text: "Library"),
            Tab(text: "Market"),
          ]),
      ),
      body: TabBarView(children: [
        ListView.builder(
          itemCount: filteredUsers.length,
          itemBuilder: (context, index){
            final user = filteredUsers[index];
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: AssetImage(user.profileImage),
              ),
              title: Text(user.userName),
              subtitle: Text(user.action),
              trailing: TextButton(onPressed: () {},
               child: Text("Follow")),
            );
          }
          ),
          Center(child: Text("Event result")),
          Center(child: Text("Library result")),
          Center(child: Text("Market result")),
      ]),
   ));
  }
}