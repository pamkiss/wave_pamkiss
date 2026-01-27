class LibraryModel {
  final String id;
  final String title;
  final String course;
  final String level;
  final String school;
  final String category;
  final String? postedBy;
  final String? description;
  final DateTime createdAt;

  LibraryModel({
    required this.id,
    required this.title,
    required this.course,
    required this.level,
    required this.school,
    required this.category,
    this.postedBy,
    this.description,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}