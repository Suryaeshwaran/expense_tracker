import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../theme/app_theme.dart';

class DepositRow {
  final int id;
  final DateTime date;
  final String forWhat;
  final String category;
  final double amount;
  final double outstanding;
  final bool isFullyRedeemed;

  DepositRow({
    required this.id,
    required this.date,
    required this.forWhat,
    required this.category,
    required this.amount,
    required this.outstanding,
    required this.isFullyRedeemed,
  });
}

/// Same date-grouped table pattern as Income/Expense/Credits. The category
/// is shown as a small caption under "For What" so the row stays
/// three columns wide (For What | Amount | Status) on narrow screens.
class GroupedDepositTable extends StatelessWidget {
  final List<DepositRow> rows;
  final void Function(int id) onTap;
  final void Function(int id) onLongPress;

  const GroupedDepositTable({
    super.key,
    required this.rows,
    required this.onTap,
    required this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final dateKeyFormat = DateFormat('yyyy-MM-dd');
    final groups = <String, List<DepositRow>>{};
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
  final List<DepositRow> entries;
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
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Row(
              children: const [
                Expanded(
                  flex: 4,
                  child: Text('For What',
                      style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w700,
                          fontSize: 12)),
                ),
                Expanded(
                  flex: 3,
                  child: Text('Amount',
                      style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w700,
                          fontSize: 12)),
                ),
                Expanded(
                  flex: 3,
                  child: Text('Status',
                      style: TextStyle(
                          color: AppColors.accent,
                          fontWeight: FontWeight.w700,
                          fontSize: 12)),
                ),
              ],
            ),
          ),
          ...List.generate(entries.length, (i) {
            final e = entries[i];
            final isShaded = i.isEven;
            return InkWell(
              onTap: () => onTap(e.id),
              onLongPress: () => onLongPress(e.id),
              child: Container(
                color: isShaded ? AppColors.tableGreen : Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                child: Row(
                  children: [
                    Expanded(
                      flex: 4,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            e.forWhat,
                            style: const TextStyle(
                                color: AppColors.accent, fontSize: 13),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            e.category,
                            style: const TextStyle(
                                color: AppColors.textLight, fontSize: 11),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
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
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: e.isFullyRedeemed
                                ? AppColors.tableGreen
                                : AppColors.background,
                            border: Border.all(
                                color: e.isFullyRedeemed
                                    ? AppColors.textMedium
                                    : AppColors.accent,
                                width: 1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            e.isFullyRedeemed
                                ? 'Redeemed'
                                : '\u20b9${amountFormat.format(e.outstanding)} left',
                            style: TextStyle(
                              color: e.isFullyRedeemed
                                  ? AppColors.textMedium
                                  : AppColors.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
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
