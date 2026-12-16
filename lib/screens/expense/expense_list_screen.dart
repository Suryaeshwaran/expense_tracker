import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../theme/app_theme.dart';
import '../../widgets/grouped_transaction_table.dart';
import 'add_edit_expense_screen.dart';

class ExpenseListScreen extends StatefulWidget {
  const ExpenseListScreen({super.key});

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {
  late DateTime _selectedMonth;
  final _monthFormat = DateFormat('MMM yyyy');

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedMonth = DateTime(now.year, now.month);
  }

  bool get _isCurrentMonth {
    final now = DateTime.now();
    return _selectedMonth.year == now.year && _selectedMonth.month == now.month;
  }

  void _shiftMonth(int delta) {
    setState(() {
      _selectedMonth = DateTime(_selectedMonth.year, _selectedMonth.month + delta);
    });
  }

  Widget _buildMonthBar() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 6),
      color: AppColors.cardBackground,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left, color: AppColors.accent),
            onPressed: () => _shiftMonth(-1),
            tooltip: 'Previous month',
          ),
          Text(
            _monthFormat.format(_selectedMonth),
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 15,
              color: AppColors.textDark,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right, color: AppColors.accent),
            onPressed: _isCurrentMonth ? null : () => _shiftMonth(1),
            tooltip: 'Next month',
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();

    return Scaffold(
      appBar: AppBar(title: const Text('Expense')),
      body: Column(
        children: [
          _buildMonthBar(),
          Expanded(
            child: StreamBuilder<List<ExpenseWithCategory>>(
              stream: db.watchExpenseByMonth(_selectedMonth),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final items = snapshot.data!;
                if (items.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        _isCurrentMonth
                            ? 'No expenses recorded yet.\nTap + to add your first entry.'
                            : 'No expenses for this month.',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppColors.accent),
                      ),
                    ),
                  );
                }
                final rows = items
                    .map((item) => TransactionRow(
                          id: item.entry.id,
                          date: item.entry.date,
                          amount: item.entry.amount,
                          category: item.categoryName,
                          remarks: item.entry.remarks,
                        ))
                    .toList();

                return GroupedTransactionTable(
                  rows: rows,
                  onTap: (id) {
                    final item = items.firstWhere((i) => i.entry.id == id);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            AddEditExpenseScreen(existing: item.entry),
                      ),
                    );
                  },
                  onLongPress: (id) => _confirmDelete(context, db, id),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditExpenseScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _confirmDelete(BuildContext context, AppDatabase db, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete entry?'),
        content: const Text('This expense record will be permanently removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              db.deleteExpense(id);
              Navigator.pop(ctx);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}