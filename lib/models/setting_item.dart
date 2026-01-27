class SettingItem {
  final String id;
  final String title;
  final String category;
  final String icon;
  final String? subtitle;

  SettingItem({
    required this.id,
    required this.title,
    required this.category,
    required this.icon,
    this.subtitle,
  });
}
