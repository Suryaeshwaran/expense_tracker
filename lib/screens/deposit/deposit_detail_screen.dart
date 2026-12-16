import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../database/app_database.dart';
import '../../theme/app_theme.dart';
import 'add_edit_deposit_screen.dart';

class DepositDetailScreen extends StatelessWidget {
  final int depositId;
  const DepositDetailScreen({super.key, required this.depositId});

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();
    final amountFormat = NumberFormat('#,##0.00', 'en_IN');

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(title: const Text('Deposit Detail')),
        body: StreamBuilder<DepositSummary?>(
          stream: db.watchDepositById(depositId),
          builder: (context, summarySnapshot) {
            // Only show the spinner while we're genuinely waiting on the
            // first emission. Once the stream has emitted, a null result
            // means the deposit was deleted (e.g. from the list screen)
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
                    'This deposit no longer exists.',
                    style: TextStyle(color: AppColors.textLight),
                  ),
                ),
              );
            }

            final deposit = summary.deposit;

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
                          Expanded(
                            child: Text(
                              deposit.forWhat,
                              style: const TextStyle(
                                color: AppColors.textDark,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, color: AppColors.accent),
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AddEditDepositScreen(existing: deposit),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            DateFormat('EEE, dd MMM yyyy').format(deposit.date),
                            style: const TextStyle(color: Colors.black, fontSize: 13),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.tableGreen,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              summary.categoryName,
                              style: const TextStyle(color: AppColors.textMedium, fontSize: 11),
                            ),
                          ),
                        ],
                      ),
                      if (deposit.remarks != null && deposit.remarks!.trim().isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          deposit.remarks!,
                          style: const TextStyle(color: AppColors.accent, fontSize: 13),
                        ),
                      ],
                      const Divider(height: 24, color: AppColors.tableGreen),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _StatBlock(
                            label: 'Deposited',
                            value: '\u20b9${amountFormat.format(deposit.amount)}',
                          ),
                          _StatBlock(
                            label: 'Redeemed',
                            value: '\u20b9${amountFormat.format(summary.totalRedeemed)}',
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
                const TabBar(
                  labelColor: AppColors.textDark,
                  unselectedLabelColor: AppColors.textLight,
                  indicatorColor: AppColors.textMedium,
                  labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  tabs: [
                    Tab(text: 'Instalments'),
                    Tab(text: 'Redemptions'),
                  ],
                ),
                Expanded(
                  child: TabBarView(
                    children: [
                      _TopUpList(db: db, depositId: depositId, amountFormat: amountFormat),
                      _RedemptionList(db: db, depositId: depositId, amountFormat: amountFormat),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            FloatingActionButton.extended(
              heroTag: 'addInstalment',
              onPressed: () => _showAddTopUpDialog(context, db),
              icon: const Icon(Icons.add),
              label: const Text('Add Instalment'),
            ),
            const SizedBox(height: 12),
            FloatingActionButton.extended(
              heroTag: 'addRedemption',
              backgroundColor: AppColors.textMedium,
              onPressed: () => _showAddRedemptionDialog(context, db),
              icon: const Icon(Icons.remove),
              label: const Text('Add Redemption'),
            ),
          ],
        ),
      ),
    );
  }

  void _showAddTopUpDialog(BuildContext context, AppDatabase db) {
    final amountController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return AlertDialog(
              backgroundColor: AppColors.background,
              title: const Text('Add Instalment'),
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
                    await db.addTopUp(depositId, selectedDate, amount);
                    if (ctx.mounted) Navigator.pop(ctx);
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

  void _showAddRedemptionDialog(BuildContext context, AppDatabase db) {
    final amountController = TextEditingController();
    DateTime selectedDate = DateTime.now();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setState) {
            return AlertDialog(
              backgroundColor: AppColors.background,
              title: const Text('Add Redemption'),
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
                      await db.addRedemption(depositId, selectedDate, amount);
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

class _TopUpList extends StatelessWidget {
  final AppDatabase db;
  final int depositId;
  final NumberFormat amountFormat;

  const _TopUpList({
    required this.db,
    required this.depositId,
    required this.amountFormat,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<DepositTopUp>>(
      stream: db.watchTopUpsForDeposit(depositId),
      builder: (context, snapshot) {
        final topUps = snapshot.data ?? [];
        if (topUps.isEmpty) {
          return const Center(
            child: Text(
              'No instalments recorded yet.',
              style: TextStyle(color: AppColors.textLight),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          itemCount: topUps.length,
          itemBuilder: (context, index) {
            final t = topUps[index];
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
                    DateFormat('dd MMM yyyy').format(t.date),
                    style: const TextStyle(color: AppColors.accent, fontSize: 13),
                  ),
                  Text(
                    '\u20b9${amountFormat.format(t.amount)}',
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
    );
  }
}

class _RedemptionList extends StatelessWidget {
  final AppDatabase db;
  final int depositId;
  final NumberFormat amountFormat;

  const _RedemptionList({
    required this.db,
    required this.depositId,
    required this.amountFormat,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<DepositRedemption>>(
      stream: db.watchRedemptionsForDeposit(depositId),
      builder: (context, snapshot) {
        final redemptions = snapshot.data ?? [];
        if (redemptions.isEmpty) {
          return const Center(
            child: Text(
              'No redemptions recorded yet.',
              style: TextStyle(color: AppColors.textLight),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          itemCount: redemptions.length,
          itemBuilder: (context, index) {
            final r = redemptions[index];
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
                    DateFormat('dd MMM yyyy').format(r.date),
                    style: const TextStyle(color: AppColors.accent, fontSize: 13),
                  ),
                  Text(
                    '\u20b9${amountFormat.format(r.amount)}',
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