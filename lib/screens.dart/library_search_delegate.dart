import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wave_pamkiss/Providers/library_provider.dart';

class LibrarySearchDelegate extends SearchDelegate {
  final WidgetRef ref;

  LibrarySearchDelegate(this.ref);

  
  @override
  List<Widget>? buildActions(BuildContext context) {
    return[
      IconButton(
         icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
          ref.read(libraryProvider.notifier).reset();
        },)
    ];
  }
  
  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        ref.read(libraryProvider.notifier).reset();
        close(context, null);
      },
       );
  }
  
  @override
  Widget buildResults(BuildContext context) {
    ref.read(libraryProvider.notifier).search(query);
    return _results();
  }
  
  @override
  Widget buildSuggestions(BuildContext context) {
    ref.read(libraryProvider.notifier).search(query);
    return _results();
  }

    Widget _results() {
    final results = ref.watch(libraryProvider);

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (_, i) => ListTile(
        title: Text(results[i].title),
        subtitle: Text(results[i].course),
      ),
    );
  }
 }