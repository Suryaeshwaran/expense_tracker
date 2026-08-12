import 'package:drift/drift.dart';

/// Category master table, shared by Income and Expense (and Deposits, later).
/// `type` distinguishes which module a category belongs to: 'income' | 'expense'.
class Categories extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 50)();
  TextColumn get type => text()();
  BoolColumn get isDefault => boolean().withDefault(const Constant(false))();
}

class IncomeEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  RealColumn get amount => real()();
  IntColumn get categoryId => integer().references(Categories, #id)();
  TextColumn get remarks => text().nullable()();
}

class ExpenseEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  RealColumn get amount => real()();
  IntColumn get categoryId => integer().references(Categories, #id)();
  TextColumn get remarks => text().nullable()();
}

/// A credit is money YOU borrowed from someone. Amount here is the
/// original borrowed amount; repayments are tracked in [CreditPaybacks].
class Credits extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fromWhom => text()();
  RealColumn get amount => real()();
  DateTimeColumn get date => dateTime()();
  TextColumn get remarks => text().nullable()();
}

class CreditPaybacks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get creditId => integer().references(Credits, #id)();
  DateTimeColumn get date => dateTime()();
  RealColumn get amount => real()();
}

/// A deposit is money YOU put away/invested (FD, gold, insurance, etc).
/// `forWhat` is a short description of what it's for/in. `amount` is the
/// original deposited amount; redemptions (partial or full withdrawals)
/// are tracked in [DepositRedemptions]. Categories are shared with
/// Income/Expense via `Categories.type == 'deposit'`.
class DepositEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get forWhat => text().withLength(min: 1, max: 100)();
  RealColumn get amount => real()();
  IntColumn get categoryId => integer().references(Categories, #id)();
  DateTimeColumn get date => dateTime()();
  TextColumn get remarks => text().nullable()();
}

class DepositRedemptions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get depositId => integer().references(DepositEntries, #id)();
  DateTimeColumn get date => dateTime()();
  RealColumn get amount => real()();
}

/// A history ledger of instalments added to a deposit after it was first
/// created (e.g. monthly contributions to a Recurring Deposit). Each entry
/// here also increases [DepositEntries.amount] by the same amount, so
/// `amount` always reflects the deposit's current running total and the
/// existing outstanding/redeemed math doesn't need to change.
class DepositTopUps extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get depositId => integer().references(DepositEntries, #id)();
  DateTimeColumn get date => dateTime()();
  RealColumn get amount => real()();
}