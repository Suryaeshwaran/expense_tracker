import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../theme/app_theme.dart';
import '../../widgets/grouped_credit_table.dart';
import 'add_edit_credit_screen.dart';
import 'credit_detail_screen.dart';

class CreditsListScreen extends StatelessWidget {
  const CreditsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();

    return Scaffold(
      appBar: AppBar(title: const Text('Credits')),
      body: StreamBuilder<List<CreditSummary>>(
        stream: db.watchAllCredits(),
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
                  'No credits recorded yet.\nTap + to add a borrowed amount.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.accent),
                ),
              ),
            );
          }
          final rows = items
              .map((s) => CreditRow(
                    id: s.credit.id,
                    date: s.credit.date,
                    fromWhom: s.credit.fromWhom,
                    amount: s.credit.amount,
                    outstanding: s.outstanding,
                    isPaidOff: s.isPaidOff,
                  ))
              .toList();

          return GroupedCreditTable(
            rows: rows,
            onTap: (id) => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CreditDetailScreen(creditId: id)),
            ),
            onLongPress: (id) => _confirmDelete(context, db, id),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const AddEditCreditScreen()),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _confirmDelete(BuildContext context, AppDatabase db, int id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete credit?'),
        content: const Text(
          'This credit and all of its paybacks will be permanently removed.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              db.deleteCredit(id);
              Navigator.pop(ctx);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}