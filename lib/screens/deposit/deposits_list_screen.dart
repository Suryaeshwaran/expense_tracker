import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../theme/app_theme.dart';
import '../../widgets/grouped_deposit_table.dart';
import 'add_edit_deposit_screen.dart';
import 'deposit_detail_screen.dart';

class DepositsListScreen extends StatelessWidget {
  const DepositsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();

    return Scaffold(
      appBar: AppBar(title: const Text('Deposits')),
      body: StreamBuilder<List<DepositSummary>>(
        stream: db.watchAllDeposits(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snapshot.data!;
          if (items.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No deposits recorded yet.\nTap + to add one.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.accent),
                ),
              ),
            );
          }
          final rows = items
              .map((s) => DepositRow(
                    id: s.deposit.id,
                    date: s.deposit.date,
                    forWhat: s.deposit.forWhat,
                    category: s.categoryName,
                    amount: s.deposit.amount,
                    outstanding: s.outstanding,
                    isFullyRedeemed: s.isFullyRedeemed,
                  ))
              .toList();

          return GroupedDepositTable(
            rows: rows,
            onTap: (id) => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DepositDetailScreen(depositId: id)),
            ),
            onLongPress: (id) => _confirmDelete(context, db, id),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditDepositScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _confirmDelete(BuildContext context, AppDatabase db, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete deposit?'),
        content: const Text(
          'This deposit and all of its redemptions will be permanently removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              db.deleteDeposit(id);
              Navigator.pop(ctx);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}