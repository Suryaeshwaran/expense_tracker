import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../database/app_database.dart';
import '../theme/app_theme.dart';

class MonthlySummaryScreen extends StatefulWidget {
  const MonthlySummaryScreen({super.key});

  @override
  State<MonthlySummaryScreen> createState() => _MonthlySummaryScreenState();
}

class _MonthlySummaryScreenState extends State<MonthlySummaryScreen> {
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _month = DateTime(now.year, now.month);
  }

  void _shiftMonth(int delta) {
    setState(() => _month = DateTime(_month.year, _month.month + delta));
  }

  @override
  Widget build(BuildContext context) {
    final db = context.watch<AppDatabase>();
    final monthLabel = DateFormat('MMMM yyyy').format(_month);

    return Scaffold(
      appBar: AppBar(title: const Text('Monthly Summary')),
      body: ListView(
        padding: const EdgeInsets.all(14),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left, color: AppColors.accent),
                onPressed: () => _shiftMonth(-1),
              ),
              Text(
                monthLabel,
                style: const TextStyle(
                  color: AppColors.textDark,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right, color: AppColors.accent),
                onPressed: () => _shiftMonth(1),
              ),
            ],
          ),
          const SizedBox(height: 8),
          StreamBuilder<List<CategoryTotal>>(
            stream: db.watchMonthlyExpenseByCategory(_month),
            builder: (context, snapshot) {
              return _CategorySummaryCard(
                title: 'Expense',
                items: snapshot.data ?? [],
                isLoading: !snapshot.hasData,
                isExpandable: true,
                month: _month,
              );
            },
          ),
          const SizedBox(height: 14),
          StreamBuilder<List<CategoryTotal>>(
            stream: db.watchMonthlyIncomeByCategory(_month),
            builder: (context, snapshot) {
              return _CategorySummaryCard(
                title: 'Income',
                items: snapshot.data ?? [],
                isLoading: !snapshot.hasData,
              );
            },
          ),
        ],
      ),
    );
  }
}

class _CategorySummaryCard extends StatelessWidget {
  final String title;
  final List<CategoryTotal> items;
  final bool isLoading;
  final bool isExpandable;
  final DateTime? month;

  const _CategorySummaryCard({
    required this.title,
    required this.items,
    required this.isLoading,
    this.isExpandable = false,
    this.month,
  });

  @override
  Widget build(BuildContext context) {
    final amountFormat = NumberFormat('#,##0.00', 'en_IN');
    final total = items.fold<double>(0, (sum, c) => sum + c.total);

    return Container(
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
              title,
              style: const TextStyle(
                color: AppColors.textDark,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.fromLTRB(14, 4, 14, 16),
              child: Text(
                'No entries this month.',
                style: TextStyle(color: AppColors.accent),
              ),
            )
          else ...[
            ...List.generate(items.length, (i) {
              final c = items[i];
              final isShaded = i.isEven;
              return _ExpandableCategoryRow(
                category: c,
                isShaded: isShaded,
                isExpandable: isExpandable,
                month: month,
                amountFormat: amountFormat,
              );
            }),
            const Divider(height: 1, color: AppColors.tableGreen),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total',
                    style: TextStyle(
                      color: AppColors.textDark,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Text(
                    '\u20b9${amountFormat.format(total)}',
                    style: const TextStyle(
                      color: AppColors.textMedium,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A single category row within [_CategorySummaryCard]. When [isExpandable]
/// is true, tapping the row toggles a sub-list of that category's individual
/// entries (remarks + amount) for [month].
class _ExpandableCategoryRow extends StatefulWidget {
  final CategoryTotal category;
  final bool isShaded;
  final bool isExpandable;
  final DateTime? month;
  final NumberFormat amountFormat;

  const _ExpandableCategoryRow({
    required this.category,
    required this.isShaded,
    required this.isExpandable,
    required this.month,
    required this.amountFormat,
  });

  @override
  State<_ExpandableCategoryRow> createState() =>
      _ExpandableCategoryRowState();
}

class _ExpandableCategoryRowState extends State<_ExpandableCategoryRow> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final c = widget.category;
    final rowColor = widget.isShaded ? AppColors.tableGreen : Colors.white;

    final header = Container(
      color: rowColor,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                if (widget.isExpandable) ...[
                  Icon(
                    _expanded ? Icons.expand_less : Icons.expand_more,
                    size: 18,
                    color: AppColors.accent,
                  ),
                  const SizedBox(width: 4),
                ],
                Flexible(
                  child: Text(
                    c.categoryName,
                    style: const TextStyle(
                        color: AppColors.accent, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          Text(
            '\u20b9${widget.amountFormat.format(c.total)}',
            style: const TextStyle(
              color: AppColors.accent,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );

    if (!widget.isExpandable) return header;

    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          child: header,
        ),
        if (_expanded)
          Container(
            color: rowColor,
            padding: const EdgeInsets.only(left: 30, right: 14, bottom: 8),
            child: StreamBuilder<List<ExpenseEntry>>(
              stream: context
                  .read<AppDatabase>()
                  .watchExpenseEntriesByCategoryAndMonth(
                      c.categoryId, widget.month!),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Center(
                      child: SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  );
                }
                final entries = snapshot.data!;
                if (entries.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 6),
                    child: Text(
                      'No entries.',
                      style: TextStyle(
                          color: AppColors.textMedium, fontSize: 12),
                    ),
                  );
                }
                return Column(
                  children: entries.map((e) {
                    final remarks =
                        (e.remarks == null || e.remarks!.trim().isEmpty)
                            ? '(no remarks)'
                            : e.remarks!;
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              remarks,
                              style: const TextStyle(
                                color: AppColors.textMedium,
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                          Text(
                            '\u20b9${widget.amountFormat.format(e.amount)}',
                            style: const TextStyle(
                              color: AppColors.textMedium,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
          ),
      ],
    );
  }
}