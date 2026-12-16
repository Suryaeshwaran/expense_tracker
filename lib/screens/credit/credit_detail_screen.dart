import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../theme/app_theme.dart';
import 'add_edit_credit_screen.dart';

class CreditDetailScreen extends StatelessWidget {
  final int creditId;
  const CreditDetailScreen({super.key, required this.creditId});

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();
    final amountFormat = NumberFormat('#,##0.00', 'en_IN');

    return Scaffold(
      appBar: AppBar(title: const Text('Credit Detail')),
      body: StreamBuilder<CreditSummary?>(
        stream: db.watchCreditById(creditId),
        builder: (context, summarySnapshot) {
          // Only show the spinner while we're genuinely waiting on the
          // first emission. Once the stream has emitted, a null result
          // means the credit was deleted (e.g. from the list screen)
          // while this screen was open -- not that it's still loading.
          if (summarySnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final summary = summarySnapshot.data;
          if (summary == null) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'This credit no longer exists.',
                  style: TextStyle(color: AppColors.textLight),
                ),
              ),
            );
          }

          final credit = summary.credit;

          return Column(
            children: [
              Container(
                margin: const EdgeInsets.all(14),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.tableGreen, width: 1.2),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          credit.fromWhom,
                          style: const TextStyle(
                            color: AppColors.textDark,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.edit, color: AppColors.accent),
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddEditCreditScreen(existing: credit),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      DateFormat('EEE, dd MMM yyyy').format(credit.date),
                      style: const TextStyle(color: Colors.black, fontSize: 13),
                    ),
                    if (credit.remarks != null && credit.remarks!.trim().isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        credit.remarks!,
                        style: const TextStyle(color: AppColors.accent, fontSize: 13),
                      ),
                    ],
                    const Divider(height: 24, color: AppColors.tableGreen),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _StatBlock(
                          label: 'Borrowed',
                          value: '\u20b9${amountFormat.format(credit.amount)}',
                        ),
                        _StatBlock(
                          label: 'Paid back',
                          value: '\u20b9${amountFormat.format(summary.totalPaid)}',
                        ),
                        _StatBlock(
                          label: 'Outstanding',
                          value: '\u20b9${amountFormat.format(summary.outstanding < 0 ? 0 : summary.outstanding)}',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Row(
                  children: [
                    Text(
                      'Paybacks',
                      style: TextStyle(
                        color: AppColors.textDark,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: StreamBuilder<List<CreditPayback>>(
                  stream: db.watchPaybacksForCredit(creditId),
                  builder: (context, paybackSnapshot) {
                    final paybacks = paybackSnapshot.data ?? [];
                    if (paybacks.isEmpty) {
                      return const Center(
                        child: Text(
                          'No paybacks recorded yet.',
                          style: TextStyle(color: AppColors.textLight),
                        ),
                      );
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      itemCount: paybacks.length,
                      itemBuilder: (context, index) {
                        final pb = paybacks[index];
                        final isShaded = index.isEven;
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 3),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: isShaded ? AppColors.tableGreen : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                DateFormat('dd MMM yyyy').format(pb.date),
                                style: const TextStyle(color: AppColors.accent, fontSize: 13),
                              ),
                              Text(
                                '\u20b9${amountFormat.format(pb.amount)}',
                                style: const TextStyle(
                                  color: AppColors.accent,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddPaybackDialog(context, db),
        icon: const Icon(Icons.add),
        label: const Text('Add Payback'),
      ),
    );
  }

  void _showAddPaybackDialog(BuildContext context, AppDatabase db) {
    final amountController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return AlertDialog(
              backgroundColor: AppColors.background,
              title: const Text('Add Payback'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Date'),
                    subtitle: Text(DateFormat('dd/MM/yyyy').format(selectedDate)),
                    trailing: const Icon(Icons.calendar_today, color: AppColors.accent),
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: ctx,
                        initialDate: selectedDate,
                        firstDate: DateTime(2015),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) setState(() => selectedDate = picked);
                    },
                  ),
                  TextField(
                    controller: amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Amount', prefixText: '\u20b9 '),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () async {
                    final amount = double.tryParse(amountController.text);
                    if (amount == null || amount <= 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Enter a valid amount')),
                      );
                      return;
                    }
                    try {
                      await db.addPayback(creditId, selectedDate, amount);
                      if (ctx.mounted) Navigator.pop(ctx);
                    } on PaybackExceedsOutstandingError catch (e) {
                      if (ctx.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(e.toString())),
                        );
                      }
                    }
                  },
                  child: const Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}

class _StatBlock extends StatelessWidget {
  final String label;
  final String value;

  const _StatBlock({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.black, fontSize: 12)),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}