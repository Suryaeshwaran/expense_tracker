import 'package:material_ui/material_ui.dart';

import '../../theme/app_theme.dart';
import 'manage_categories_screen.dart';
import 'reminder_settings_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _openCategories(BuildContext context, String type, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ManageCategoriesScreen(type: type, title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = <_SettingsItem>[
      _SettingsItem(
        '💰',
        'Income Categories',
        () => _openCategories(context, 'income', 'Income Categories'),
      ),
      _SettingsItem(
        '💸',
        'Expense Categories',
        () => _openCategories(context, 'expense', 'Expense Categories'),
      ),
      _SettingsItem(
        '🏦',
        'Deposit Categories',
        () => _openCategories(context, 'deposit', 'Deposit Categories'),
      ),
      _SettingsItem(
        '🔔',
        'Reminder',
        () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ReminderSettingsScreen()),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final item = items[i];
          return Material(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(14),
            child: InkWell(
              onTap: item.onTap,
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Row(
                  children: [
                    Text(item.emoji, style: const TextStyle(fontSize: 22)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        item.label,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.accent),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SettingsItem {
  final String emoji;
  final String label;
  final VoidCallback onTap;
  _SettingsItem(this.emoji, this.label, this.onTap);
}