import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("SCOODENT"),
        actions: [
          IconButton(onPressed: () {},
           icon: Icon(Icons.edit),),
           IconButton(onPressed: () {},
            icon: Icon(Icons.search)),
            ],
      ),
      
      
    );
  }
}



