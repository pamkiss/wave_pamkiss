import 'package:flutter/material.dart';

import '../../models/app_items.dart';
import 'app_details_page.dart';

class AppDetailPage extends StatelessWidget {
  final AppItems app;
  const AppDetailPage({
    super.key, 
    required this.app,
    });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
        leading: IconButton(onPressed: () => Navigator.pop(context),
         icon: Icon(Icons.arrow_back)
         ),
         actions: [
          IconButton(onPressed: () {},
           icon: Icon(Icons.share),
           ),
         ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.asset(
              app.imagePath,
              width: double.infinity,
               fit: BoxFit.cover,
            ),
            SizedBox(height: 16),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              app.name,
               style: TextStyle(
                fontSize: 22,
                 fontWeight: FontWeight.bold),
                 ),),
                 SizedBox(height: 8),
                 Padding(padding: EdgeInsets.symmetric(horizontal: 16),
                 child: Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Est facilisi sem proin sed tellus non elementum sagittis dolor. Dignissim magna elementum dictum orci, adipiscing semper proin bibendum nunc. Eget fermentum curabitur orci, sed nunc tortor commodo amet id. Facilisis ultrices.",
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  ),
                  SizedBox(height: 16),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.white,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.asset(
                            app.imagePath,
                            width: 50, 
                            height: 50, 
                            fit: BoxFit.cover),
                        ),
                        SizedBox(height: 8),
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(app.name, style: TextStyle(fontWeight: FontWeight.bold)),
                            Text("A little short description of app"),
                          ],
                        ),),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.yellow[700],
                            foregroundColor: Colors.black,
                            ),
                           onPressed: () {
                            Navigator.push(
                              context,
                                MaterialPageRoute(
                                builder: (context) => AppDetailsPage(imagePath: app.imagePath,name: app.name),
                                 ),
                               );
                           },
                          child: Text("Action"),
                          ),
                      ],
                    ),
                  ),
                  ),
                  SizedBox(height: 24),
                  Padding(padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Similar Apps", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text("Sell all", style: TextStyle(color: Colors.blue),),   
                    ],
                  ),),
                  SizedBox(height: 8),

                  SizedBox(
                    height: 150,
                    child: ListView.separated(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      scrollDirection: Axis.horizontal,
                      itemCount: 5,
                      separatorBuilder: (context, index) => SizedBox(width: 12),
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(app.imagePath, width: 100, height: 100, fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text("Nmae of App", style: TextStyle(fontSize: 12),),
                          ],
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}