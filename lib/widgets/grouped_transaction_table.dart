import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../theme/app_theme.dart';

/// Flattened row used by [GroupedTransactionTable], built by the list
/// screens from their respective Income/Expense + category join results.
class TransactionRow {
  final int id;
  final DateTime date;
  final double amount;
  final String category;
  final String? remarks;

  TransactionRow({
    required this.id,
    required this.date,
    required this.amount,
    required this.category,
    this.remarks,
  });
}

/// Groups rows by calendar date. Same-date entries share a single date
/// label, followed by a table (Amount | Category | Remarks) with rows
/// alternating light green and white.
class GroupedTransactionTable extends StatelessWidget {
  final List<TransactionRow> rows;
  final void Function(int id) onTap;
  final void Function(int id) onLongPress;

  const GroupedTransactionTable({
    super.key,
    required this.rows,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final dateKeyFormat = DateFormat('yyyy-MM-dd');
    final groups = <String, List<TransactionRow>>{};
    for (final r in rows) {
      final key = dateKeyFormat.format(r.date);
      groups.putIfAbsent(key, () => []).add(r);
    }
    final sortedKeys = groups.keys.toList()..sort((a, b) => b.compareTo(a));

    return ListView.builder(
      padding: const EdgeInsets.only(top: 8, bottom: 80),
      itemCount: sortedKeys.length,
      itemBuilder: (context, index) {
        final entries = groups[sortedKeys[index]]!;
        return _DateGroupCard(
          date: entries.first.date,
          entries: entries,
          onTap: onTap,
          onLongPress: onLongPress,
        );
      },
    );
  }
}

class _DateGroupCard extends StatelessWidget {
  final DateTime date;
  final List<TransactionRow> entries;
  final void Function(int id) onTap;
  final void Function(int id) onLongPress;

  const _DateGroupCard({
    required this.date,
    required this.entries,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final dateLabel = DateFormat('EEE, dd MMM yyyy').format(date);
    final amountFormat = NumberFormat('#,##0.00', 'en_IN');

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.tableGreen, width: 1.2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
            child: Text(
              dateLabel,
              style: const TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
          const _HeaderRow(),
          ...List.generate(entries.length, (i) {
            final e = entries[i];
            final isShaded = i.isEven;
            return InkWell(
              onTap: () => onTap(e.id),
              onLongPress: () => onLongPress(e.id),
              child: Container(
                color: isShaded ? AppColors.tableGreen : Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        '\u20b9${amountFormat.format(e.amount)}',
                        style: const TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 3,
                      child: Text(
                        e.category,
                        style: const TextStyle(color: AppColors.accent, fontSize: 13),
                      ),
                    ),
                    Expanded(
                      flex: 4,
                      child: Text(
                        (e.remarks == null || e.remarks!.trim().isEmpty)
                            ? '-'
                            : e.remarks!,
                        style: const TextStyle(color: AppColors.accent, fontSize: 13),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _HeaderRow extends StatelessWidget {
  const _HeaderRow();

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(
      color: AppColors.accent,
      fontWeight: FontWeight.w700,
      fontSize: 12,
    );
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text('Amount', style: style)),
          Expanded(flex: 3, child: Text('Category', style: style)),
          Expanded(flex: 4, child: Text('Remarks', style: style)),
        ],
      ),
    );
  }
}