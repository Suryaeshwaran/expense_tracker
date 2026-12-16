import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../database/app_database.dart';
import 'cleanup/cleanup_screen.dart';
import 'credit/credits_list_screen.dart';
import 'deposit/deposits_list_screen.dart';
import 'expense/expense_list_screen.dart';
import 'income/income_list_screen.dart';
import 'monthly_summary_screen.dart';
import 'settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // ---- Shared palette (hero-specific colors added; core palette unchanged) ----
  static const _darkGreen = Color(0xFF0B3D2E);
  static const _accentGreen = Color(0xFF2E7D32);
  static const _darkBlue = Color.fromARGB(255, 0, 0, 0);
  static const _orange = Color(0xFFFF8F00);
  static const _white = Colors.white;
  static const _black = Colors.black;

  final _rupee = NumberFormat('#,##0', 'en_IN');

  void _comingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$feature — coming soon')),
    );
  }

  void _push(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: _white,
        body: SafeArea(
          top: false,
          child: RefreshIndicator(
            color: _accentGreen,
            onRefresh: () async => setState(() {}),
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildHero(topPadding),
                const SizedBox(height: 12),
                // Added day and date display below app title
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        DateFormat('EEE').format(DateTime.now()),
                        style: const TextStyle(
                          color: Color.fromARGB(255, 3, 92, 160),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        DateFormat('dd-MMM-yyyy').format(DateTime.now()),
                        style: const TextStyle(
                          color: Color.fromARGB(255, 1, 60, 23),
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _buildMenuGrid(context),
                const SizedBox(height: 26),
                _buildDivider(),
                const SizedBox(height: 14),
                _buildStatsGrid(context),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHero(double topPadding) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, topPadding + 14, 20, 18),
      decoration: const BoxDecoration(
        color: _darkGreen,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: const BoxDecoration(
              color: _darkBlue,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text(
              '₹',
              style: TextStyle(
                color: _orange,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Text(
            'Expense Tracker',
            style: TextStyle(
              color: _white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuGrid(BuildContext context) {
    final items = <_MenuItem>[
      _MenuItem('💸', 'Expense', () => _push(context, const ExpenseListScreen())),
      _MenuItem('💰', 'Income', () => _push(context, const IncomeListScreen())),
      _MenuItem('🤝', 'Credit', () => _push(context, const CreditsListScreen())),
      _MenuItem('🏦', 'Deposit', () => _push(context, const DepositsListScreen())),
      _MenuItem('📊', 'Summary', () => _push(context, const MonthlySummaryScreen())),
      _MenuItem('⚙️', 'Settings', () => _push(context, const SettingsScreen())),
      _MenuItem('🧹', 'Cleanup', () => _push(context, const CleanupScreen())),
      _MenuItem('➕', 'More', () => _comingSoon('More')),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          mainAxisSpacing: 12,
          crossAxisSpacing: 10,
          childAspectRatio: 0.82,
        ),
        itemBuilder: (context, i) => _MenuTile(
          item: items[i],
          onTap: items[i].onTap,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(
          child: Divider(color: _accentGreen, thickness: 1, indent: 24, endIndent: 12),
        ),
        Text(
          'Quick Stats',
          style: TextStyle(
            color: _black,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
        Expanded(
          child: Divider(color: _accentGreen, thickness: 1, indent: 12, endIndent: 24),
        ),
      ],
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    final db = context.watch<AppDatabase>();
    final now = DateTime.now();
    final month = DateTime(now.year, now.month);

    // Spend / Balance: same formulas as Monthly Summary (sum of this month's
    // expense / income category totals).
    // Credit / Deposit: same "outstanding" field the list screens use for
    // each row's due / left-over amount, summed across all records.
    return StreamBuilder<List<CategoryTotal>>(
      stream: db.watchMonthlyExpenseByCategory(month),
      builder: (context, expenseSnap) {
        return StreamBuilder<List<CategoryTotal>>(
          stream: db.watchMonthlyIncomeByCategory(month),
          builder: (context, incomeSnap) {
            return StreamBuilder<List<CreditSummary>>(
              stream: db.watchAllCredits(),
              builder: (context, creditSnap) {
                return StreamBuilder<List<DepositSummary>>(
                  stream: db.watchAllDeposits(),
                  builder: (context, depositSnap) {
                    final loading = !expenseSnap.hasData ||
                        !incomeSnap.hasData ||
                        !creditSnap.hasData ||
                        !depositSnap.hasData;

                    if (loading) {
                      return const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24),
                        child: Center(
                          child: CircularProgressIndicator(color: _accentGreen),
                        ),
                      );
                    }

                    final totalExpense = expenseSnap.data!
                        .fold<double>(0, (sum, c) => sum + c.total);
                    final totalIncome = incomeSnap.data!
                        .fold<double>(0, (sum, c) => sum + c.total);
                    final balance = totalIncome - totalExpense;

                    // Sum of "due" across all credits — same outstanding
                    // value shown per-row on the Credits list screen.
                    final totalCreditDue = creditSnap.data!
                        .fold<double>(0, (sum, s) => sum + s.outstanding);

                    // Sum of "left" across all deposits — same outstanding
                    // value shown per-row on the Deposits list screen.
                    final totalDepositLeft = depositSnap.data!
                        .fold<double>(0, (sum, s) => sum + s.outstanding);

                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  label: 'Spend (This Month)',
                                  value: '₹${_rupee.format(totalExpense)}',
                                  valueColor: Colors.orange.shade800,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _StatCard(
                                  label: 'Balance (This Month)',
                                  value: '₹${_rupee.format(balance)}',
                                  valueColor: balance < 0
                                      ? Colors.red.shade700
                                      : _accentGreen,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  label: 'Credit (Due)',
                                  value: '₹${_rupee.format(totalCreditDue)}',
                                  valueColor: Colors.deepOrange.shade700,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _StatCard(
                                  label: 'Deposit (Saved)',
                                  value: '₹${_rupee.format(totalDepositLeft)}',
                                  valueColor: Colors.teal.shade700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

class _MenuItem {
  final String emoji;
  final String label;
  final VoidCallback onTap;
  _MenuItem(this.emoji, this.label, this.onTap);
}

// ── Menu Tile (feature card, matches reference _FeatureCard style) ──────────
class _MenuTile extends StatelessWidget {
  final _MenuItem item;
  final VoidCallback onTap;
  const _MenuTile({required this.item, required this.onTap});

  static const _accentGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            color: Colors.white,
            border: Border.all(color: Colors.grey.shade200, width: 0.8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: _accentGreen.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(item.emoji, style: const TextStyle(fontSize: 22)),
              ),
              const SizedBox(height: 6),
              Text(
                item.label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A2E1A),
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Quick Stat Card (matches reference _StatCard style) ──────────────────────
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final Color valueColor;

  const _StatCard({
    required this.label,
    required this.value,
    required this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.grey.shade200, width: 0.8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Colors.black,
              letterSpacing: 0.2,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 5),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: valueColor,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}