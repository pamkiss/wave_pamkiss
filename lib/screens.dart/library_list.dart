import 'package:flutter/material.dart';
import '../models/library_model.dart';
import '../widget/library_item.dart';
import '../widget/widget.dart';

class LibraryList extends StatelessWidget {
  final List<LibraryModel> resources;

  const LibraryList({super.key, required this.resources});

  @override
  Widget build(BuildContext context) {
    if (resources.isEmpty) {
      return const Center(
        child: Text("No resources found"),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: resources.length,
      itemBuilder: (context, index) {
        final res = resources[index];

        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => LibraryDetailPage(resource: res),
              ),
            );
          },
          child: LibraryItem(resource: res),
        );
      },
    );
  }
}
