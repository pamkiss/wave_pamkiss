import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wave_pamkiss/models/setting_item.dart';

final List<SettingItem> allSettings = [
  // Account
  SettingItem(id: '1', title: 'Edit Profile', category: 'Account', icon: 'person_outline'),
  SettingItem(id: '2', title: 'Change Password', category: 'Account', icon: 'lock_outline'),
  SettingItem(id: '3', title: 'Privacy', category: 'Account', icon: 'security'),
  SettingItem(id: '4', title: 'Security', category: 'Account', icon: 'shield'),

  // Preferences
  SettingItem(id: '5', title: 'Notifications', category: 'Preferences', icon: 'notifications_outlined', subtitle: 'Manage notifications'),
  SettingItem(id: '6', title: 'Dark Mode', category: 'Preferences', icon: 'dark_mode_outlined'),
  SettingItem(id: '7', title: 'Language', category: 'Preferences', icon: 'language', subtitle: 'English'),
  SettingItem(id: '8', title: 'Display', category: 'Preferences', icon: 'display_settings'),

  // Support
  SettingItem(id: '9', title: 'Help Center', category: 'Support', icon: 'help_outline'),
  SettingItem(id: '10', title: 'About', category: 'Support', icon: 'info_outline'),
  SettingItem(id: '11', title: 'Terms of Service', category: 'Support', icon: 'description_outlined'),
  SettingItem(id: '12', title: 'Privacy Policy', category: 'Support', icon: 'policy'),
  SettingItem(id: '13', title: 'Contact Us', category: 'Support', icon: 'contact_support'),

  // Data
  SettingItem(id: '14', title: 'Storage', category: 'Data', icon: 'storage'),
  SettingItem(id: '15', title: 'Clear Cache', category: 'Data', icon: 'cleaning_services'),
  SettingItem(id: '16', title: 'Download Settings', category: 'Data', icon: 'download'),
];

class SettingsNotifier extends StateNotifier<List<SettingItem>> {
  SettingsNotifier() : super(List.from(allSettings));

  final List<SettingItem> _allSettings = List.from(allSettings);

  void search(String query) {
    if (query.isEmpty) {
      state = List.from(_allSettings);
      return;
    }
    final q = query.toLowerCase();
    state = _allSettings.where((item) {
      return item.title.toLowerCase().contains(q) ||
          item.category.toLowerCase().contains(q) ||
          (item.subtitle?.toLowerCase().contains(q) ?? false);
    }).toList();
  }

  void filterByCategory(String category) {
    if (category == 'All') {
      state = List.from(_allSettings);
    } else {
      state = _allSettings.where((item) => item.category == category).toList();
    }
  }

  void reset() {
    state = List.from(_allSettings);
  }
}

final settingsProvider =
    StateNotifierProvider<SettingsNotifier, List<SettingItem>>(
  (ref) => SettingsNotifier(),
);

// Provider for search query
final settingsSearchQueryProvider = StateProvider<String>((ref) => '');

// Provider for selected category
final settingsCategoryProvider = StateProvider<String>((ref) => 'All');
