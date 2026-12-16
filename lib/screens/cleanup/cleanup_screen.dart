import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../theme/app_theme.dart';

class CleanupScreen extends StatefulWidget {
  const CleanupScreen({super.key});

  @override
  State<CleanupScreen> createState() => _CleanupScreenState();
}

class _CleanupScreenState extends State<CleanupScreen> {
  final Set<DateTime> _selected = {};
  bool _deleting = false;

  Future<void> _confirmAndDelete(AppDatabase db) async {
    final count = _selected.length;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text('Delete Data'),
        content: Text(
          'Delete Income & Expense data for $count month'
          '${count > 1 ? 's' : ''}? This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _deleting = true);
    await db.deleteIncomeAndExpenseForMonths(_selected.toList());
    if (!mounted) return;
    setState(() {
      _selected.clear();
      _deleting = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Deleted data for $count month${count > 1 ? 's' : ''}')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();

    return Scaffold(
      appBar: AppBar(title: const Text('Cleanup')),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            color: AppColors.accentBg,
            child: const Text(
              'Transaction data of Income & Expense',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textDark,
              ),
            ),
          ),
          Expanded(
            child: StreamBuilder<List<CleanupMonth>>(
              stream: db.watchMonthsWithIncomeOrExpense(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final months = snapshot.data!;
                if (months.isEmpty) {
                  return const Center(child: Text('No data to clean up'));
                }

                return ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                  itemCount: months.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, i) {
                    final m = months[i];
                    final isChecked = _selected.contains(m.month);
                    return Material(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(12),
                      child: CheckboxListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        value: isChecked,
                        activeColor: AppColors.accent,
                        title: Text(
                          m.label,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        onChanged: _deleting
                            ? null
                            : (checked) {
                                setState(() {
                                  if (checked == true) {
                                    _selected.add(m.month);
                                  } else {
                                    _selected.remove(m.month);
                                  }
                                });
                              },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: ElevatedButton(
            onPressed: (_selected.isEmpty || _deleting)
                ? null
                : () => _confirmAndDelete(db),
            child: _deleting
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Text('Delete Selected (${_selected.length})'),
          ),
        ),
      ),
    );
  }
}
