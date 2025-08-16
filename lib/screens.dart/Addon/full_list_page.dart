import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/Addon/app_detail_page.dart';

class FullListPage extends StatelessWidget {
  final String title;
  final List<dynamic> items;
  const FullListPage({
    super.key,
     required this.title, 
     required this.items
    });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
       title: Text(title, 
       style: TextStyle(
        color: Colors.black, 
        fontWeight: FontWeight.bold),),
        actions: [
          IconButton(onPressed: () {}, 
          icon: Icon(Icons.notifications_none),)
        ],
       leading: IconButton(
        onPressed: () =>
         Navigator.pop(context),
          icon: Icon(
            Icons.arrow_back),
            ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: items.length,
        itemBuilder: (context, index){
          final item = items[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)
            ),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  item.imagePath,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                item.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold
                ),
              ),
              subtitle: Text(
                "A little short description off app"),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context, 
                      MaterialPageRoute(
                        builder: (context) => AppDetailPage(app:item),));
                  }, child: Text(
                    "Action",
                    style: TextStyle(color: Colors.white),
                  )),
            ),
          );
        }
        )
        );
    
  }
}