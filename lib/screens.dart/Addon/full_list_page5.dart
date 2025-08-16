import 'package:flutter/material.dart';
import 'package:wave_pamkiss/screens.dart/Addon/editorschoice_detail_page.dart';

class FullListPage5 extends StatelessWidget {
  final String title;
  final List<dynamic> items;
  const FullListPage5({
    super.key,
     required this.title, 
     required this.items
    });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title,
         style: TextStyle(color: Colors.black,
         fontWeight: FontWeight.bold),),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(Icons.notifications_none)),
          ],
          leading: IconButton(onPressed: () =>
           Navigator.pop(context),
            icon: Icon(Icons.arrow_back),
            ),
            ),
            body: ListView.builder(
              padding: EdgeInsets.all(8),
              itemCount: items.length,
              itemBuilder: (context, index) {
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
                      "To be successful man it depends on good education"
                    ),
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
                          MaterialPageRoute(builder: (context) => EditorschoiceDetailPage(app:item),));
                      }, child: Text(
                        "Action", 
                        style: TextStyle(color: Colors.white),
                        ),
                      ),
                  ),
                );
              },
            ),
 
    );
  }
}