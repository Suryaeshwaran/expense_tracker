import 'dart:async';
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables.dart';

part 'app_database.g.dart';

/// Convenience wrapper: an income row joined with its category name,
/// used directly by the list screen so it doesn't need a second query.
class IncomeWithCategory {
  final IncomeEntry entry;
  final String categoryName;
  IncomeWithCategory(this.entry, this.categoryName);
}

class ExpenseWithCategory {
  final ExpenseEntry entry;
  final String categoryName;
  ExpenseWithCategory(this.entry, this.categoryName);
}

/// A credit joined with the sum of its paybacks so far.
class CreditSummary {
  final Credit credit;
  final double totalPaid;
  CreditSummary(this.credit, this.totalPaid);
  double get outstanding => credit.amount - totalPaid;
  bool get isPaidOff => outstanding <= 0.0001;
}

/// A deposit joined with its category name and the sum of its redemptions
/// so far.
class DepositSummary {
  final DepositEntry deposit;
  final String categoryName;
  final double totalRedeemed;
  DepositSummary(this.deposit, this.categoryName, this.totalRedeemed);
  double get outstanding => deposit.amount - totalRedeemed;
  bool get isFullyRedeemed => outstanding <= 0.0001;
}

/// A single category's total for a given month, used by the Monthly
/// Summary screen. Only categories with at least one entry that month
/// are ever produced, so zero-value categories never appear.
class CategoryTotal {
  final int categoryId;
  final String categoryName;
  final double total;
  CategoryTotal(this.categoryId, this.categoryName, this.total);
}

/// A single calendar month that has Income and/or Expense data, used by
/// the Cleanup screen. [month] is always the 1st of that month.
class CleanupMonth {
  final DateTime month;
  final String label; // e.g. "2026-Aug"
  CleanupMonth(this.month, this.label);

  @override
  bool operator ==(Object other) =>
      other is CleanupMonth &&
      other.month.year == month.year &&
      other.month.month == month.month;

  @override
  int get hashCode => Object.hash(month.year, month.month);
}

/// Thrown when a payback (or redemption) would exceed what's owed/available.
class PaybackExceedsOutstandingError extends Error {
  final double outstanding;
  PaybackExceedsOutstandingError(this.outstanding);
  @override
  String toString() =>
      'Payback exceeds outstanding amount of \u20b9${outstanding.toStringAsFixed(2)}';
}

@DriftDatabase(tables: [
  Categories,
  IncomeEntries,
  ExpenseEntries,
  Credits,
  CreditPaybacks,
  DepositEntries,
  DepositRedemptions,
  DepositTopUps,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaultCategories();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            // Credits/CreditPaybacks were added after the first release;
            // existing databases need these tables created explicitly.
            await m.createTable(credits);
            await m.createTable(creditPaybacks);
          }
          if (from < 3) {
            // Deposits were added after the first release; existing
            // databases need these tables (and default categories)
            // created explicitly.
            await m.createTable(depositEntries);
            await m.createTable(depositRedemptions);
            await _seedCategories(_depositDefaults, 'deposit');
          }
          if (from < 4) {
            // Instalment/top-up history ledger for recurring deposits.
            await m.createTable(depositTopUps);
          }
        },
      );

  static const _expenseDefaults = [
    'Snacks/Drinks',
    'Fuel',
    'Health/medical',
    'Grocery',
    'Utilities',
    'Service-Charge',
    'Mobile/Entertainment',
    'Broadband',
    'Labour',
    'MISC',
    'Dining',
    'Travel',
    'Others',
  ];
  static const _incomeDefaults = [
    'Savings',
    'Rental-income',
    'Bonus',
    'Interest',
    'Gift',
    'Other',
  ];
  static const _depositDefaults = [
    'Fixed Deposit',
    'Recurring Deposit',
    'Gold',
    'Mutual Fund',
    'Stocks',
    'Insurance',
    'Bonds',
    'Others',
  ];

  Future<void> _seedDefaultCategories() async {
    await _seedCategories(_expenseDefaults, 'expense');
    await _seedCategories(_incomeDefaults, 'income');
    await _seedCategories(_depositDefaults, 'deposit');
  }

  Future<void> _seedCategories(List<String> names, String type) async {
    for (final name in names) {
      await into(categories).insert(
        CategoriesCompanion.insert(
          name: name,
          type: type,
          isDefault: const Value(true),
        ),
      );
    }
  }

  // ---------------- Categories ----------------

  Stream<List<Category>> watchCategoriesByType(String type) {
    return (select(categories)
          ..where((t) => t.type.equals(type))
          ..orderBy([(t) => OrderingTerm.asc(t.name)]))
        .watch();
  }

  /// Returns true if the category is referenced by any income, expense,
  /// or deposit row.
  Future<bool> categoryInUse(int categoryId) async {
    final incomeCount = await (select(incomeEntries)
          ..where((t) => t.categoryId.equals(categoryId)))
        .get();
    if (incomeCount.isNotEmpty) return true;
    final expenseCount = await (select(expenseEntries)
          ..where((t) => t.categoryId.equals(categoryId)))
        .get();
    if (expenseCount.isNotEmpty) return true;
    final depositCount = await (select(depositEntries)
          ..where((t) => t.categoryId.equals(categoryId)))
        .get();
    return depositCount.isNotEmpty;
  }

  Future<int> addCategory(String name, String type) {
    return into(categories).insert(
      CategoriesCompanion.insert(name: name, type: type),
    );
  }

  /// Renames an existing category.
  Future<void> updateCategory(int id, String newName) async {
    await (update(categories)..where((t) => t.id.equals(id))).write(
      CategoriesCompanion(name: Value(newName)),
    );
  }

  /// Case-insensitive duplicate check within the same [type]. Pass
  /// [excludingId] when renaming so the category isn't compared against
  /// itself.
  Future<bool> isCategoryNameDuplicate(
    String name,
    String type, {
    int? excludingId,
  }) async {
    final all = await (select(categories)
          ..where((t) => t.type.equals(type)))
        .get();
    final normalized = name.trim().toLowerCase();
    return all.any((c) =>
        c.id != excludingId && c.name.trim().toLowerCase() == normalized);
  }

  Future<int> countCategoriesOfType(String type) async {
    final all =
        await (select(categories)..where((t) => t.type.equals(type))).get();
    return all.length;
  }

  /// Throws a [StateError] if the category still has transactions tagged to
  /// it, or if it's the last remaining category of its type.
  Future<void> deleteCategory(int id) async {
    final category =
        await (select(categories)..where((t) => t.id.equals(id)))
            .getSingle();

    if (await categoryInUse(id)) {
      throw StateError(
        'Category is used by existing records and cannot be deleted.',
      );
    }

    final remaining = await countCategoriesOfType(category.type);
    if (remaining <= 1) {
      throw StateError(
        'Can\'t delete the only category — at least one is required.',
      );
    }

    await (delete(categories)..where((t) => t.id.equals(id))).go();
  }

  // ---------------- Income ----------------

  Stream<List<IncomeWithCategory>> watchAllIncome() {
    final query = select(incomeEntries).join([
      innerJoin(categories, categories.id.equalsExp(incomeEntries.categoryId)),
    ])
      ..orderBy([OrderingTerm.desc(incomeEntries.date)]);

    return query.watch().map((rows) => rows
        .map((row) => IncomeWithCategory(
              row.readTable(incomeEntries),
              row.readTable(categories).name,
            ))
        .toList());
  }

  /// Income entries for the calendar month containing [month], newest first.
  Stream<List<IncomeWithCategory>> watchIncomeByMonth(DateTime month) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 1);

    final query = select(incomeEntries).join([
      innerJoin(categories, categories.id.equalsExp(incomeEntries.categoryId)),
    ])
      ..where(incomeEntries.date.isBiggerOrEqualValue(start) &
          incomeEntries.date.isSmallerThanValue(end))
      ..orderBy([OrderingTerm.desc(incomeEntries.date)]);

    return query.watch().map((rows) => rows
        .map((row) => IncomeWithCategory(
              row.readTable(incomeEntries),
              row.readTable(categories).name,
            ))
        .toList());
  }

  Future<int> addIncome(IncomeEntriesCompanion entry) =>
      into(incomeEntries).insert(entry);

  Future<bool> updateIncome(IncomeEntriesCompanion entry) =>
      update(incomeEntries).replace(entry);

  Future<int> deleteIncome(int id) =>
      (delete(incomeEntries)..where((t) => t.id.equals(id))).go();

  // ---------------- Expense ----------------

  Stream<List<ExpenseWithCategory>> watchAllExpense() {
    final query = select(expenseEntries).join([
      innerJoin(
          categories, categories.id.equalsExp(expenseEntries.categoryId)),
    ])
      ..orderBy([OrderingTerm.desc(expenseEntries.date)]);

    return query.watch().map((rows) => rows
        .map((row) => ExpenseWithCategory(
              row.readTable(expenseEntries),
              row.readTable(categories).name,
            ))
        .toList());
  }

  /// Expense entries for the calendar month containing [month], newest
  /// first.
  Stream<List<ExpenseWithCategory>> watchExpenseByMonth(DateTime month) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 1);

    final query = select(expenseEntries).join([
      innerJoin(
          categories, categories.id.equalsExp(expenseEntries.categoryId)),
    ])
      ..where(expenseEntries.date.isBiggerOrEqualValue(start) &
          expenseEntries.date.isSmallerThanValue(end))
      ..orderBy([OrderingTerm.desc(expenseEntries.date)]);

    return query.watch().map((rows) => rows
        .map((row) => ExpenseWithCategory(
              row.readTable(expenseEntries),
              row.readTable(categories).name,
            ))
        .toList());
  }

  Future<int> addExpense(ExpenseEntriesCompanion entry) =>
      into(expenseEntries).insert(entry);

  Future<bool> updateExpense(ExpenseEntriesCompanion entry) =>
      update(expenseEntries).replace(entry);

  Future<int> deleteExpense(int id) =>
      (delete(expenseEntries)..where((t) => t.id.equals(id))).go();

  // ---------------- Credits ----------------

  /// Credits joined with the sum of their paybacks, newest first.
  Stream<List<CreditSummary>> watchAllCredits() {
    final paidSum = creditPaybacks.amount.sum();
    final query = select(credits).join([
      leftOuterJoin(
          creditPaybacks, creditPaybacks.creditId.equalsExp(credits.id)),
    ])
      ..addColumns([paidSum])
      ..groupBy([credits.id])
      ..orderBy([OrderingTerm.desc(credits.date)]);

    return query.watch().map((rows) => rows.map((row) {
          final credit = row.readTable(credits);
          final total = row.read(paidSum) ?? 0.0;
          return CreditSummary(credit, total);
        }).toList());
  }

  /// A single credit joined with its payback total. Emits `null` if the
  /// credit doesn't exist (e.g. it was deleted while being viewed) so the
  /// UI can tell "not found" apart from "still loading".
  Stream<CreditSummary?> watchCreditById(int id) {
    final paidSum = creditPaybacks.amount.sum();
    final query = select(credits).join([
      leftOuterJoin(
          creditPaybacks, creditPaybacks.creditId.equalsExp(credits.id)),
    ])
      ..addColumns([paidSum])
      ..where(credits.id.equals(id))
      ..groupBy([credits.id]);

    return query.watchSingleOrNull().map((row) {
      if (row == null) return null;
      final credit = row.readTable(credits);
      final total = row.read(paidSum) ?? 0.0;
      return CreditSummary(credit, total);
    });
  }

  Stream<List<CreditPayback>> watchPaybacksForCredit(int creditId) {
    return (select(creditPaybacks)
          ..where((t) => t.creditId.equals(creditId))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch();
  }

  Future<double> _totalPaidForCredit(int creditId) async {
    final paidSum = creditPaybacks.amount.sum();
    final query = selectOnly(creditPaybacks)
      ..addColumns([paidSum])
      ..where(creditPaybacks.creditId.equals(creditId));
    final result = await query.getSingle();
    return result.read(paidSum) ?? 0.0;
  }

  Future<int> addCredit(CreditsCompanion entry) => into(credits).insert(entry);

  Future<bool> updateCredit(CreditsCompanion entry) =>
      update(credits).replace(entry);

  /// Deletes a credit and all of its paybacks together.
  Future<void> deleteCredit(int id) async {
    await transaction(() async {
      await (delete(creditPaybacks)..where((t) => t.creditId.equals(id)))
          .go();
      await (delete(credits)..where((t) => t.id.equals(id))).go();
    });
  }

  /// Adds a payback after validating it won't exceed the outstanding
  /// amount on the credit. Throws [PaybackExceedsOutstandingError] if it would.
  Future<void> addPayback(int creditId, DateTime date, double amount) async {
    final credit =
        await (select(credits)..where((t) => t.id.equals(creditId)))
            .getSingle();
    final alreadyPaid = await _totalPaidForCredit(creditId);
    final outstanding = credit.amount - alreadyPaid;

    if (amount > outstanding + 0.0001) {
      throw PaybackExceedsOutstandingError(outstanding);
    }

    await into(creditPaybacks).insert(
      CreditPaybacksCompanion.insert(
        creditId: creditId,
        date: date,
        amount: amount,
      ),
    );
  }

  Future<int> deletePayback(int id) =>
      (delete(creditPaybacks)..where((t) => t.id.equals(id))).go();

  // ---------------- Deposits ----------------

  /// Deposits joined with their category name and the sum of their
  /// redemptions, newest first.
  Stream<List<DepositSummary>> watchAllDeposits() {
    final redeemedSum = depositRedemptions.amount.sum();
    final query = select(depositEntries).join([
      innerJoin(
          categories, categories.id.equalsExp(depositEntries.categoryId)),
      leftOuterJoin(depositRedemptions,
          depositRedemptions.depositId.equalsExp(depositEntries.id)),
    ])
      ..addColumns([redeemedSum])
      ..groupBy([depositEntries.id])
      ..orderBy([OrderingTerm.desc(depositEntries.date)]);

    return query.watch().map((rows) => rows.map((row) {
          final deposit = row.readTable(depositEntries);
          final categoryName = row.readTable(categories).name;
          final total = row.read(redeemedSum) ?? 0.0;
          return DepositSummary(deposit, categoryName, total);
        }).toList());
  }

  /// A single deposit joined with its category and redemption total.
  /// Emits `null` if the deposit doesn't exist (e.g. it was deleted while
  /// being viewed) so the UI can tell "not found" apart from "still loading".
  Stream<DepositSummary?> watchDepositById(int id) {
    final redeemedSum = depositRedemptions.amount.sum();
    final query = select(depositEntries).join([
      innerJoin(
          categories, categories.id.equalsExp(depositEntries.categoryId)),
      leftOuterJoin(depositRedemptions,
          depositRedemptions.depositId.equalsExp(depositEntries.id)),
    ])
      ..addColumns([redeemedSum])
      ..where(depositEntries.id.equals(id))
      ..groupBy([depositEntries.id]);

    return query.watchSingleOrNull().map((row) {
      if (row == null) return null;
      final deposit = row.readTable(depositEntries);
      final categoryName = row.readTable(categories).name;
      final total = row.read(redeemedSum) ?? 0.0;
      return DepositSummary(deposit, categoryName, total);
    });
  }

  Stream<List<DepositRedemption>> watchRedemptionsForDeposit(int depositId) {
    return (select(depositRedemptions)
          ..where((t) => t.depositId.equals(depositId))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch();
  }

  Future<double> _totalRedeemedForDeposit(int depositId) async {
    final redeemedSum = depositRedemptions.amount.sum();
    final query = selectOnly(depositRedemptions)
      ..addColumns([redeemedSum])
      ..where(depositRedemptions.depositId.equals(depositId));
    final result = await query.getSingle();
    return result.read(redeemedSum) ?? 0.0;
  }

  Future<int> addDeposit(DepositEntriesCompanion entry) =>
      into(depositEntries).insert(entry);

  Future<bool> updateDeposit(DepositEntriesCompanion entry) =>
      update(depositEntries).replace(entry);

  /// Deletes a deposit and all of its redemptions and instalment history
  /// together.
  Future<void> deleteDeposit(int id) async {
    await transaction(() async {
      await (delete(depositRedemptions)
            ..where((t) => t.depositId.equals(id)))
          .go();
      await (delete(depositTopUps)..where((t) => t.depositId.equals(id)))
          .go();
      await (delete(depositEntries)..where((t) => t.id.equals(id))).go();
    });
  }

  /// Adds a redemption after validating it won't exceed the outstanding
  /// amount on the deposit. Throws [PaybackExceedsOutstandingError] if it would.
  Future<void> addRedemption(int depositId, DateTime date, double amount) async {
    final deposit = await (select(depositEntries)
          ..where((t) => t.id.equals(depositId)))
        .getSingle();
    final alreadyRedeemed = await _totalRedeemedForDeposit(depositId);
    final outstanding = deposit.amount - alreadyRedeemed;

    if (amount > outstanding + 0.0001) {
      throw PaybackExceedsOutstandingError(outstanding);
    }

    await into(depositRedemptions).insert(
      DepositRedemptionsCompanion.insert(
        depositId: depositId,
        date: date,
        amount: amount,
      ),
    );
  }

  Future<int> deleteRedemption(int id) =>
      (delete(depositRedemptions)..where((t) => t.id.equals(id))).go();

  // ---------------- Deposit instalments (top-ups) ----------------

  Stream<List<DepositTopUp>> watchTopUpsForDeposit(int depositId) {
    return (select(depositTopUps)
          ..where((t) => t.depositId.equals(depositId))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch();
  }

  /// Records a new instalment against an existing deposit (e.g. this
  /// month's contribution to a Recurring Deposit). Logs it in the
  /// instalment history and increases the deposit's running total in the
  /// same transaction, so `outstanding` stays correct automatically.
  Future<void> addTopUp(int depositId, DateTime date, double amount) async {
    await transaction(() async {
      await into(depositTopUps).insert(
        DepositTopUpsCompanion.insert(
          depositId: depositId,
          date: date,
          amount: amount,
        ),
      );
      final deposit = await (select(depositEntries)
            ..where((t) => t.id.equals(depositId)))
          .getSingle();
      await (update(depositEntries)..where((t) => t.id.equals(depositId)))
          .write(DepositEntriesCompanion(
        amount: Value(deposit.amount + amount),
      ));
    });
  }

  Future<int> deleteTopUp(int id) =>
      (delete(depositTopUps)..where((t) => t.id.equals(id))).go();

  // ---------------- Cleanup ----------------

  /// Distinct calendar months (newest first) that have at least one Income
  /// or Expense entry. Used by the Cleanup screen so only months with data
  /// are ever listed. Combines the Income and Expense date streams so the
  /// list stays live if either changes.
  Stream<List<CleanupMonth>> watchMonthsWithIncomeOrExpense() {
    final incomeDateStream = (selectOnly(incomeEntries)
          ..addColumns([incomeEntries.date]))
        .watch()
        .map((rows) => rows.map((r) => r.read(incomeEntries.date)!).toList());

    final expenseDateStream = (selectOnly(expenseEntries)
          ..addColumns([expenseEntries.date]))
        .watch()
        .map(
            (rows) => rows.map((r) => r.read(expenseEntries.date)!).toList());

    late final StreamController<List<CleanupMonth>> controller;
    List<DateTime>? latestIncome;
    List<DateTime>? latestExpense;
    StreamSubscription<List<DateTime>>? incomeSub;
    StreamSubscription<List<DateTime>>? expenseSub;

    void emitIfReady() {
      if (latestIncome == null || latestExpense == null) return;
      final seen = <DateTime>{};
      for (final d in [...latestIncome!, ...latestExpense!]) {
        seen.add(DateTime(d.year, d.month));
      }
      final months = seen.toList()..sort((a, b) => b.compareTo(a));
      final formatter = DateFormat('yyyy-MMM');
      controller.add(
        months.map((m) => CleanupMonth(m, formatter.format(m))).toList(),
      );
    }

    controller = StreamController<List<CleanupMonth>>.broadcast(
      onListen: () {
        incomeSub = incomeDateStream.listen((dates) {
          latestIncome = dates;
          emitIfReady();
        });
        expenseSub = expenseDateStream.listen((dates) {
          latestExpense = dates;
          emitIfReady();
        });
      },
      onCancel: () {
        incomeSub?.cancel();
        expenseSub?.cancel();
      },
    );

    return controller.stream;
  }

  /// Deletes all Income and Expense entries falling within any of the
  /// given [months] (each treated as a whole calendar month), in a single
  /// transaction.
  Future<void> deleteIncomeAndExpenseForMonths(List<DateTime> months) async {
    await transaction(() async {
      for (final month in months) {
        final start = DateTime(month.year, month.month, 1);
        final end = DateTime(month.year, month.month + 1, 1);
        await (delete(incomeEntries)
              ..where((t) =>
                  t.date.isBiggerOrEqualValue(start) &
                  t.date.isSmallerThanValue(end)))
            .go();
        await (delete(expenseEntries)
              ..where((t) =>
                  t.date.isBiggerOrEqualValue(start) &
                  t.date.isSmallerThanValue(end)))
            .go();
      }
    });
  }

  // ---------------- Monthly Summary ----------------

  /// Category-wise expense totals for the calendar month containing
  /// [month]. Categories with no expense entries that month are simply
  /// absent from the result (INNER JOIN + GROUP BY only ever produces a
  /// row when at least one entry exists).
  Stream<List<CategoryTotal>> watchMonthlyExpenseByCategory(DateTime month) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 1);
    final amountSum = expenseEntries.amount.sum();

    final query = select(expenseEntries).join([
      innerJoin(
          categories, categories.id.equalsExp(expenseEntries.categoryId)),
    ])
      ..addColumns([amountSum])
      ..where(expenseEntries.date.isBiggerOrEqualValue(start) &
          expenseEntries.date.isSmallerThanValue(end))
      ..groupBy([categories.id])
      ..orderBy([OrderingTerm.desc(amountSum)]);

    return query.watch().map((rows) => rows
        .map((row) => CategoryTotal(
              row.readTable(categories).id,
              row.readTable(categories).name,
              row.read(amountSum) ?? 0.0,
            ))
        .where((c) => c.total > 0)
        .toList());
  }

  /// Individual expense entries (remarks + amount) for a given category in
  /// the calendar month containing [month], newest first. Used by the
  /// Monthly Summary screen when a category row is expanded.
  Stream<List<ExpenseEntry>> watchExpenseEntriesByCategoryAndMonth(
      int categoryId, DateTime month) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 1);

    return (select(expenseEntries)
          ..where((t) =>
              t.categoryId.equals(categoryId) &
              t.date.isBiggerOrEqualValue(start) &
              t.date.isSmallerThanValue(end))
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch();
  }

  /// Category-wise income totals for the calendar month containing [month].
  Stream<List<CategoryTotal>> watchMonthlyIncomeByCategory(DateTime month) {
    final start = DateTime(month.year, month.month, 1);
    final end = DateTime(month.year, month.month + 1, 1);
    final amountSum = incomeEntries.amount.sum();

    final query = select(incomeEntries).join([
      innerJoin(
          categories, categories.id.equalsExp(incomeEntries.categoryId)),
    ])
      ..addColumns([amountSum])
      ..where(incomeEntries.date.isBiggerOrEqualValue(start) &
          incomeEntries.date.isSmallerThanValue(end))
      ..groupBy([categories.id])
      ..orderBy([OrderingTerm.desc(amountSum)]);

    return query.watch().map((rows) => rows
        .map((row) => CategoryTotal(
              row.readTable(categories).id,
              row.readTable(categories).name,
              row.read(amountSum) ?? 0.0,
            ))
        .where((c) => c.total > 0)
        .toList());
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'expense_tracker.sqlite'));
    return NativeDatabase(file);
  });
}