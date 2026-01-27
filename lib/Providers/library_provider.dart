import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wave_pamkiss/models/library_model.dart';

import '../data/dummy_library.dart';

class LibraryNotifier extends StateNotifier<List<LibraryModel>> {
  LibraryNotifier() : super(List.from(libraryResources));

  final List<LibraryModel> _allResources =
List.from(libraryResources);

  void addResources(LibraryModel resource) {
    state = [...state, resource]; 
    _allResources.add(resource);
  }
    void removeResources(String id) {
      state = state.where((item) => item.id != id).toList();
      _allResources.removeWhere((item) => item.id == id );
    }

    void filterByCategory(String category) {
      if (category == "all") {
        state = libraryResources;
      } else {
        state = libraryResources
        .where((item) => item.category == category).toList();
      }
    }
    void search(String query) {
    final q = query.toLowerCase();
    state = libraryResources.where((item) {
      return item.title.toLowerCase().contains(q) ||
          item.course.toLowerCase().contains(q) ||
          item.school.toLowerCase().contains(q);
    }).toList();
  }

  void reset() {
    state = List.from(_allResources);
  }
}


final libraryProvider =
    StateNotifierProvider<LibraryNotifier, List<LibraryModel>>(
  (ref) => LibraryNotifier(),
);