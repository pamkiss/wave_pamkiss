import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wave_pamkiss/screens.dart/library_list.dart';
import 'package:wave_pamkiss/widget/widget.dart';

import '../Providers/library_provider.dart';
import '../data/dummy_library.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resources = ref.watch(libraryProvider);
    final notifier = ref.read(libraryProvider.notifier);
    return DefaultTabController(
      length: 4,
     child: Scaffold(
      appBar: AppBar(
        title: Text(
          "Library", 
          style: TextStyle(
            color: Colors.black)),
            backgroundColor: Colors.white,
            elevation: 0,
            actions: [
              IconButton(
                onPressed: () {
                Navigator.push(context,
                 MaterialPageRoute(builder: (context) => SearchPage()));
              },
               icon: Icon(Icons.search))
            ],
            iconTheme: IconThemeData(color: Colors.black),
            bottom: TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              onTap: (index) {
                switch(index) {
                  case 0:
                  notifier.filterByCategory("texbooks");
                  break;
                  case 1:
                  notifier.filterByCategory("past_question");
                  break;
                  case 2:
                  notifier.filterByCategory("novels");
                  break;
                  case 3:
                  notifier.filterByCategory("notes");
                   break;
                }
              },
              tabs: [
                Tab(text: "Textbooks"),
                Tab(text: "Past questions"),
                Tab(text: "Novels"),
                Tab(text: "Class notes"),
              ],
              ),
      ),
      body: TabBarView(
          children: List.generate(
            4,
           (_) => LibraryList(resources: resources))
        ),
      
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newResource = await Navigator.push(
            context, MaterialPageRoute(
              builder: (_) => PostResourcesPage()));
              if (newResource != null) {
                ref.read(libraryProvider.notifier).addResources(newResource);
              }
        },
        child: Icon(Icons.upload),
      ),
     ));
  }
}