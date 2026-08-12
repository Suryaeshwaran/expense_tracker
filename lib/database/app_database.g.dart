// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $CategoriesTable extends Categories
    with TableInfo<$CategoriesTable, Category> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isDefaultMeta =
      const VerificationMeta('isDefault');
  @override
  late final GeneratedColumn<bool> isDefault = GeneratedColumn<bool>(
      'is_default', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_default" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [id, name, type, isDefault];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'categories';
  @override
  VerificationContext validateIntegrity(Insertable<Category> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_default')) {
      context.handle(_isDefaultMeta,
          isDefault.isAcceptableOrUnknown(data['is_default']!, _isDefaultMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Category map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Category(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      isDefault: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_default'])!,
    );
  }

  @override
  $CategoriesTable createAlias(String alias) {
    return $CategoriesTable(attachedDatabase, alias);
  }
}

class Category extends DataClass implements Insertable<Category> {
  final int id;
  final String name;
  final String type;
  final bool isDefault;
  const Category(
      {required this.id,
      required this.name,
      required this.type,
      required this.isDefault});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name'] = Variable<String>(name);
    map['type'] = Variable<String>(type);
    map['is_default'] = Variable<bool>(isDefault);
    return map;
  }

  CategoriesCompanion toCompanion(bool nullToAbsent) {
    return CategoriesCompanion(
      id: Value(id),
      name: Value(name),
      type: Value(type),
      isDefault: Value(isDefault),
    );
  }

  factory Category.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Category(
      id: serializer.fromJson<int>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      type: serializer.fromJson<String>(json['type']),
      isDefault: serializer.fromJson<bool>(json['isDefault']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'name': serializer.toJson<String>(name),
      'type': serializer.toJson<String>(type),
      'isDefault': serializer.toJson<bool>(isDefault),
    };
  }

  Category copyWith({int? id, String? name, String? type, bool? isDefault}) =>
      Category(
        id: id ?? this.id,
        name: name ?? this.name,
        type: type ?? this.type,
        isDefault: isDefault ?? this.isDefault,
      );
  Category copyWithCompanion(CategoriesCompanion data) {
    return Category(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      type: data.type.present ? data.type.value : this.type,
      isDefault: data.isDefault.present ? data.isDefault.value : this.isDefault,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Category(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, type, isDefault);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Category &&
          other.id == this.id &&
          other.name == this.name &&
          other.type == this.type &&
          other.isDefault == this.isDefault);
}

class CategoriesCompanion extends UpdateCompanion<Category> {
  final Value<int> id;
  final Value<String> name;
  final Value<String> type;
  final Value<bool> isDefault;
  const CategoriesCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.type = const Value.absent(),
    this.isDefault = const Value.absent(),
  });
  CategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String name,
    required String type,
    this.isDefault = const Value.absent(),
  })  : name = Value(name),
        type = Value(type);
  static Insertable<Category> custom({
    Expression<int>? id,
    Expression<String>? name,
    Expression<String>? type,
    Expression<bool>? isDefault,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (type != null) 'type': type,
      if (isDefault != null) 'is_default': isDefault,
    });
  }

  CategoriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? name,
      Value<String>? type,
      Value<bool>? isDefault}) {
    return CategoriesCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isDefault.present) {
      map['is_default'] = Variable<bool>(isDefault.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CategoriesCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('type: $type, ')
          ..write('isDefault: $isDefault')
          ..write(')'))
        .toString();
  }
}

class $IncomeEntriesTable extends IncomeEntries
    with TableInfo<$IncomeEntriesTable, IncomeEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $IncomeEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categories (id)'));
  static const VerificationMeta _remarksMeta =
      const VerificationMeta('remarks');
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
      'remarks', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, date, amount, categoryId, remarks];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'income_entries';
  @override
  VerificationContext validateIntegrity(Insertable<IncomeEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(_remarksMeta,
          remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  IncomeEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return IncomeEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id'])!,
      remarks: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remarks']),
    );
  }

  @override
  $IncomeEntriesTable createAlias(String alias) {
    return $IncomeEntriesTable(attachedDatabase, alias);
  }
}

class IncomeEntry extends DataClass implements Insertable<IncomeEntry> {
  final int id;
  final DateTime date;
  final double amount;
  final int categoryId;
  final String? remarks;
  const IncomeEntry(
      {required this.id,
      required this.date,
      required this.amount,
      required this.categoryId,
      this.remarks});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['amount'] = Variable<double>(amount);
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    return map;
  }

  IncomeEntriesCompanion toCompanion(bool nullToAbsent) {
    return IncomeEntriesCompanion(
      id: Value(id),
      date: Value(date),
      amount: Value(amount),
      categoryId: Value(categoryId),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
    );
  }

  factory IncomeEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return IncomeEntry(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      amount: serializer.fromJson<double>(json['amount']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      remarks: serializer.fromJson<String?>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'amount': serializer.toJson<double>(amount),
      'categoryId': serializer.toJson<int>(categoryId),
      'remarks': serializer.toJson<String?>(remarks),
    };
  }

  IncomeEntry copyWith(
          {int? id,
          DateTime? date,
          double? amount,
          int? categoryId,
          Value<String?> remarks = const Value.absent()}) =>
      IncomeEntry(
        id: id ?? this.id,
        date: date ?? this.date,
        amount: amount ?? this.amount,
        categoryId: categoryId ?? this.categoryId,
        remarks: remarks.present ? remarks.value : this.remarks,
      );
  IncomeEntry copyWithCompanion(IncomeEntriesCompanion data) {
    return IncomeEntry(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('IncomeEntry(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, amount, categoryId, remarks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is IncomeEntry &&
          other.id == this.id &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.categoryId == this.categoryId &&
          other.remarks == this.remarks);
}

class IncomeEntriesCompanion extends UpdateCompanion<IncomeEntry> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<double> amount;
  final Value<int> categoryId;
  final Value<String?> remarks;
  const IncomeEntriesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.remarks = const Value.absent(),
  });
  IncomeEntriesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required double amount,
    required int categoryId,
    this.remarks = const Value.absent(),
  })  : date = Value(date),
        amount = Value(amount),
        categoryId = Value(categoryId);
  static Insertable<IncomeEntry> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<double>? amount,
    Expression<int>? categoryId,
    Expression<String>? remarks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (categoryId != null) 'category_id': categoryId,
      if (remarks != null) 'remarks': remarks,
    });
  }

  IncomeEntriesCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? date,
      Value<double>? amount,
      Value<int>? categoryId,
      Value<String?>? remarks}) {
    return IncomeEntriesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      remarks: remarks ?? this.remarks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('IncomeEntriesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }
}

class $ExpenseEntriesTable extends ExpenseEntries
    with TableInfo<$ExpenseEntriesTable, ExpenseEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExpenseEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categories (id)'));
  static const VerificationMeta _remarksMeta =
      const VerificationMeta('remarks');
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
      'remarks', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, date, amount, categoryId, remarks];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expense_entries';
  @override
  VerificationContext validateIntegrity(Insertable<ExpenseEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(_remarksMeta,
          remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ExpenseEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExpenseEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id'])!,
      remarks: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remarks']),
    );
  }

  @override
  $ExpenseEntriesTable createAlias(String alias) {
    return $ExpenseEntriesTable(attachedDatabase, alias);
  }
}

class ExpenseEntry extends DataClass implements Insertable<ExpenseEntry> {
  final int id;
  final DateTime date;
  final double amount;
  final int categoryId;
  final String? remarks;
  const ExpenseEntry(
      {required this.id,
      required this.date,
      required this.amount,
      required this.categoryId,
      this.remarks});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['date'] = Variable<DateTime>(date);
    map['amount'] = Variable<double>(amount);
    map['category_id'] = Variable<int>(categoryId);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    return map;
  }

  ExpenseEntriesCompanion toCompanion(bool nullToAbsent) {
    return ExpenseEntriesCompanion(
      id: Value(id),
      date: Value(date),
      amount: Value(amount),
      categoryId: Value(categoryId),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
    );
  }

  factory ExpenseEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExpenseEntry(
      id: serializer.fromJson<int>(json['id']),
      date: serializer.fromJson<DateTime>(json['date']),
      amount: serializer.fromJson<double>(json['amount']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      remarks: serializer.fromJson<String?>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'date': serializer.toJson<DateTime>(date),
      'amount': serializer.toJson<double>(amount),
      'categoryId': serializer.toJson<int>(categoryId),
      'remarks': serializer.toJson<String?>(remarks),
    };
  }

  ExpenseEntry copyWith(
          {int? id,
          DateTime? date,
          double? amount,
          int? categoryId,
          Value<String?> remarks = const Value.absent()}) =>
      ExpenseEntry(
        id: id ?? this.id,
        date: date ?? this.date,
        amount: amount ?? this.amount,
        categoryId: categoryId ?? this.categoryId,
        remarks: remarks.present ? remarks.value : this.remarks,
      );
  ExpenseEntry copyWithCompanion(ExpenseEntriesCompanion data) {
    return ExpenseEntry(
      id: data.id.present ? data.id.value : this.id,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseEntry(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, date, amount, categoryId, remarks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExpenseEntry &&
          other.id == this.id &&
          other.date == this.date &&
          other.amount == this.amount &&
          other.categoryId == this.categoryId &&
          other.remarks == this.remarks);
}

class ExpenseEntriesCompanion extends UpdateCompanion<ExpenseEntry> {
  final Value<int> id;
  final Value<DateTime> date;
  final Value<double> amount;
  final Value<int> categoryId;
  final Value<String?> remarks;
  const ExpenseEntriesCompanion({
    this.id = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.remarks = const Value.absent(),
  });
  ExpenseEntriesCompanion.insert({
    this.id = const Value.absent(),
    required DateTime date,
    required double amount,
    required int categoryId,
    this.remarks = const Value.absent(),
  })  : date = Value(date),
        amount = Value(amount),
        categoryId = Value(categoryId);
  static Insertable<ExpenseEntry> custom({
    Expression<int>? id,
    Expression<DateTime>? date,
    Expression<double>? amount,
    Expression<int>? categoryId,
    Expression<String>? remarks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
      if (categoryId != null) 'category_id': categoryId,
      if (remarks != null) 'remarks': remarks,
    });
  }

  ExpenseEntriesCompanion copyWith(
      {Value<int>? id,
      Value<DateTime>? date,
      Value<double>? amount,
      Value<int>? categoryId,
      Value<String?>? remarks}) {
    return ExpenseEntriesCompanion(
      id: id ?? this.id,
      date: date ?? this.date,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      remarks: remarks ?? this.remarks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpenseEntriesCompanion(')
          ..write('id: $id, ')
          ..write('date: $date, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }
}

class $CreditsTable extends Credits with TableInfo<$CreditsTable, Credit> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CreditsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _fromWhomMeta =
      const VerificationMeta('fromWhom');
  @override
  late final GeneratedColumn<String> fromWhom = GeneratedColumn<String>(
      'from_whom', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _remarksMeta =
      const VerificationMeta('remarks');
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
      'remarks', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns => [id, fromWhom, amount, date, remarks];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credits';
  @override
  VerificationContext validateIntegrity(Insertable<Credit> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('from_whom')) {
      context.handle(_fromWhomMeta,
          fromWhom.isAcceptableOrUnknown(data['from_whom']!, _fromWhomMeta));
    } else if (isInserting) {
      context.missing(_fromWhomMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(_remarksMeta,
          remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Credit map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Credit(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      fromWhom: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}from_whom'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      remarks: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remarks']),
    );
  }

  @override
  $CreditsTable createAlias(String alias) {
    return $CreditsTable(attachedDatabase, alias);
  }
}

class Credit extends DataClass implements Insertable<Credit> {
  final int id;
  final String fromWhom;
  final double amount;
  final DateTime date;
  final String? remarks;
  const Credit(
      {required this.id,
      required this.fromWhom,
      required this.amount,
      required this.date,
      this.remarks});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['from_whom'] = Variable<String>(fromWhom);
    map['amount'] = Variable<double>(amount);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    return map;
  }

  CreditsCompanion toCompanion(bool nullToAbsent) {
    return CreditsCompanion(
      id: Value(id),
      fromWhom: Value(fromWhom),
      amount: Value(amount),
      date: Value(date),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
    );
  }

  factory Credit.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Credit(
      id: serializer.fromJson<int>(json['id']),
      fromWhom: serializer.fromJson<String>(json['fromWhom']),
      amount: serializer.fromJson<double>(json['amount']),
      date: serializer.fromJson<DateTime>(json['date']),
      remarks: serializer.fromJson<String?>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'fromWhom': serializer.toJson<String>(fromWhom),
      'amount': serializer.toJson<double>(amount),
      'date': serializer.toJson<DateTime>(date),
      'remarks': serializer.toJson<String?>(remarks),
    };
  }

  Credit copyWith(
          {int? id,
          String? fromWhom,
          double? amount,
          DateTime? date,
          Value<String?> remarks = const Value.absent()}) =>
      Credit(
        id: id ?? this.id,
        fromWhom: fromWhom ?? this.fromWhom,
        amount: amount ?? this.amount,
        date: date ?? this.date,
        remarks: remarks.present ? remarks.value : this.remarks,
      );
  Credit copyWithCompanion(CreditsCompanion data) {
    return Credit(
      id: data.id.present ? data.id.value : this.id,
      fromWhom: data.fromWhom.present ? data.fromWhom.value : this.fromWhom,
      amount: data.amount.present ? data.amount.value : this.amount,
      date: data.date.present ? data.date.value : this.date,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Credit(')
          ..write('id: $id, ')
          ..write('fromWhom: $fromWhom, ')
          ..write('amount: $amount, ')
          ..write('date: $date, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, fromWhom, amount, date, remarks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Credit &&
          other.id == this.id &&
          other.fromWhom == this.fromWhom &&
          other.amount == this.amount &&
          other.date == this.date &&
          other.remarks == this.remarks);
}

class CreditsCompanion extends UpdateCompanion<Credit> {
  final Value<int> id;
  final Value<String> fromWhom;
  final Value<double> amount;
  final Value<DateTime> date;
  final Value<String?> remarks;
  const CreditsCompanion({
    this.id = const Value.absent(),
    this.fromWhom = const Value.absent(),
    this.amount = const Value.absent(),
    this.date = const Value.absent(),
    this.remarks = const Value.absent(),
  });
  CreditsCompanion.insert({
    this.id = const Value.absent(),
    required String fromWhom,
    required double amount,
    required DateTime date,
    this.remarks = const Value.absent(),
  })  : fromWhom = Value(fromWhom),
        amount = Value(amount),
        date = Value(date);
  static Insertable<Credit> custom({
    Expression<int>? id,
    Expression<String>? fromWhom,
    Expression<double>? amount,
    Expression<DateTime>? date,
    Expression<String>? remarks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (fromWhom != null) 'from_whom': fromWhom,
      if (amount != null) 'amount': amount,
      if (date != null) 'date': date,
      if (remarks != null) 'remarks': remarks,
    });
  }

  CreditsCompanion copyWith(
      {Value<int>? id,
      Value<String>? fromWhom,
      Value<double>? amount,
      Value<DateTime>? date,
      Value<String?>? remarks}) {
    return CreditsCompanion(
      id: id ?? this.id,
      fromWhom: fromWhom ?? this.fromWhom,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      remarks: remarks ?? this.remarks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (fromWhom.present) {
      map['from_whom'] = Variable<String>(fromWhom.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CreditsCompanion(')
          ..write('id: $id, ')
          ..write('fromWhom: $fromWhom, ')
          ..write('amount: $amount, ')
          ..write('date: $date, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }
}

class $CreditPaybacksTable extends CreditPaybacks
    with TableInfo<$CreditPaybacksTable, CreditPayback> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CreditPaybacksTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _creditIdMeta =
      const VerificationMeta('creditId');
  @override
  late final GeneratedColumn<int> creditId = GeneratedColumn<int>(
      'credit_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES credits (id)'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, creditId, date, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credit_paybacks';
  @override
  VerificationContext validateIntegrity(Insertable<CreditPayback> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('credit_id')) {
      context.handle(_creditIdMeta,
          creditId.isAcceptableOrUnknown(data['credit_id']!, _creditIdMeta));
    } else if (isInserting) {
      context.missing(_creditIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CreditPayback map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CreditPayback(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      creditId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}credit_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
    );
  }

  @override
  $CreditPaybacksTable createAlias(String alias) {
    return $CreditPaybacksTable(attachedDatabase, alias);
  }
}

class CreditPayback extends DataClass implements Insertable<CreditPayback> {
  final int id;
  final int creditId;
  final DateTime date;
  final double amount;
  const CreditPayback(
      {required this.id,
      required this.creditId,
      required this.date,
      required this.amount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['credit_id'] = Variable<int>(creditId);
    map['date'] = Variable<DateTime>(date);
    map['amount'] = Variable<double>(amount);
    return map;
  }

  CreditPaybacksCompanion toCompanion(bool nullToAbsent) {
    return CreditPaybacksCompanion(
      id: Value(id),
      creditId: Value(creditId),
      date: Value(date),
      amount: Value(amount),
    );
  }

  factory CreditPayback.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CreditPayback(
      id: serializer.fromJson<int>(json['id']),
      creditId: serializer.fromJson<int>(json['creditId']),
      date: serializer.fromJson<DateTime>(json['date']),
      amount: serializer.fromJson<double>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'creditId': serializer.toJson<int>(creditId),
      'date': serializer.toJson<DateTime>(date),
      'amount': serializer.toJson<double>(amount),
    };
  }

  CreditPayback copyWith(
          {int? id, int? creditId, DateTime? date, double? amount}) =>
      CreditPayback(
        id: id ?? this.id,
        creditId: creditId ?? this.creditId,
        date: date ?? this.date,
        amount: amount ?? this.amount,
      );
  CreditPayback copyWithCompanion(CreditPaybacksCompanion data) {
    return CreditPayback(
      id: data.id.present ? data.id.value : this.id,
      creditId: data.creditId.present ? data.creditId.value : this.creditId,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CreditPayback(')
          ..write('id: $id, ')
          ..write('creditId: $creditId, ')
          ..write('date: $date, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, creditId, date, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreditPayback &&
          other.id == this.id &&
          other.creditId == this.creditId &&
          other.date == this.date &&
          other.amount == this.amount);
}

class CreditPaybacksCompanion extends UpdateCompanion<CreditPayback> {
  final Value<int> id;
  final Value<int> creditId;
  final Value<DateTime> date;
  final Value<double> amount;
  const CreditPaybacksCompanion({
    this.id = const Value.absent(),
    this.creditId = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
  });
  CreditPaybacksCompanion.insert({
    this.id = const Value.absent(),
    required int creditId,
    required DateTime date,
    required double amount,
  })  : creditId = Value(creditId),
        date = Value(date),
        amount = Value(amount);
  static Insertable<CreditPayback> custom({
    Expression<int>? id,
    Expression<int>? creditId,
    Expression<DateTime>? date,
    Expression<double>? amount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (creditId != null) 'credit_id': creditId,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
    });
  }

  CreditPaybacksCompanion copyWith(
      {Value<int>? id,
      Value<int>? creditId,
      Value<DateTime>? date,
      Value<double>? amount}) {
    return CreditPaybacksCompanion(
      id: id ?? this.id,
      creditId: creditId ?? this.creditId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (creditId.present) {
      map['credit_id'] = Variable<int>(creditId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CreditPaybacksCompanion(')
          ..write('id: $id, ')
          ..write('creditId: $creditId, ')
          ..write('date: $date, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }
}

class $DepositEntriesTable extends DepositEntries
    with TableInfo<$DepositEntriesTable, DepositEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepositEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _forWhatMeta =
      const VerificationMeta('forWhat');
  @override
  late final GeneratedColumn<String> forWhat = GeneratedColumn<String>(
      'for_what', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 100),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _categoryIdMeta =
      const VerificationMeta('categoryId');
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
      'category_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('REFERENCES categories (id)'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _remarksMeta =
      const VerificationMeta('remarks');
  @override
  late final GeneratedColumn<String> remarks = GeneratedColumn<String>(
      'remarks', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  @override
  List<GeneratedColumn> get $columns =>
      [id, forWhat, amount, categoryId, date, remarks];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deposit_entries';
  @override
  VerificationContext validateIntegrity(Insertable<DepositEntry> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('for_what')) {
      context.handle(_forWhatMeta,
          forWhat.isAcceptableOrUnknown(data['for_what']!, _forWhatMeta));
    } else if (isInserting) {
      context.missing(_forWhatMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
          _categoryIdMeta,
          categoryId.isAcceptableOrUnknown(
              data['category_id']!, _categoryIdMeta));
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('remarks')) {
      context.handle(_remarksMeta,
          remarks.isAcceptableOrUnknown(data['remarks']!, _remarksMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DepositEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DepositEntry(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      forWhat: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}for_what'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
      categoryId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}category_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      remarks: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}remarks']),
    );
  }

  @override
  $DepositEntriesTable createAlias(String alias) {
    return $DepositEntriesTable(attachedDatabase, alias);
  }
}

class DepositEntry extends DataClass implements Insertable<DepositEntry> {
  final int id;
  final String forWhat;
  final double amount;
  final int categoryId;
  final DateTime date;
  final String? remarks;
  const DepositEntry(
      {required this.id,
      required this.forWhat,
      required this.amount,
      required this.categoryId,
      required this.date,
      this.remarks});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['for_what'] = Variable<String>(forWhat);
    map['amount'] = Variable<double>(amount);
    map['category_id'] = Variable<int>(categoryId);
    map['date'] = Variable<DateTime>(date);
    if (!nullToAbsent || remarks != null) {
      map['remarks'] = Variable<String>(remarks);
    }
    return map;
  }

  DepositEntriesCompanion toCompanion(bool nullToAbsent) {
    return DepositEntriesCompanion(
      id: Value(id),
      forWhat: Value(forWhat),
      amount: Value(amount),
      categoryId: Value(categoryId),
      date: Value(date),
      remarks: remarks == null && nullToAbsent
          ? const Value.absent()
          : Value(remarks),
    );
  }

  factory DepositEntry.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DepositEntry(
      id: serializer.fromJson<int>(json['id']),
      forWhat: serializer.fromJson<String>(json['forWhat']),
      amount: serializer.fromJson<double>(json['amount']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      date: serializer.fromJson<DateTime>(json['date']),
      remarks: serializer.fromJson<String?>(json['remarks']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'forWhat': serializer.toJson<String>(forWhat),
      'amount': serializer.toJson<double>(amount),
      'categoryId': serializer.toJson<int>(categoryId),
      'date': serializer.toJson<DateTime>(date),
      'remarks': serializer.toJson<String?>(remarks),
    };
  }

  DepositEntry copyWith(
          {int? id,
          String? forWhat,
          double? amount,
          int? categoryId,
          DateTime? date,
          Value<String?> remarks = const Value.absent()}) =>
      DepositEntry(
        id: id ?? this.id,
        forWhat: forWhat ?? this.forWhat,
        amount: amount ?? this.amount,
        categoryId: categoryId ?? this.categoryId,
        date: date ?? this.date,
        remarks: remarks.present ? remarks.value : this.remarks,
      );
  DepositEntry copyWithCompanion(DepositEntriesCompanion data) {
    return DepositEntry(
      id: data.id.present ? data.id.value : this.id,
      forWhat: data.forWhat.present ? data.forWhat.value : this.forWhat,
      amount: data.amount.present ? data.amount.value : this.amount,
      categoryId:
          data.categoryId.present ? data.categoryId.value : this.categoryId,
      date: data.date.present ? data.date.value : this.date,
      remarks: data.remarks.present ? data.remarks.value : this.remarks,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DepositEntry(')
          ..write('id: $id, ')
          ..write('forWhat: $forWhat, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('date: $date, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, forWhat, amount, categoryId, date, remarks);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DepositEntry &&
          other.id == this.id &&
          other.forWhat == this.forWhat &&
          other.amount == this.amount &&
          other.categoryId == this.categoryId &&
          other.date == this.date &&
          other.remarks == this.remarks);
}

class DepositEntriesCompanion extends UpdateCompanion<DepositEntry> {
  final Value<int> id;
  final Value<String> forWhat;
  final Value<double> amount;
  final Value<int> categoryId;
  final Value<DateTime> date;
  final Value<String?> remarks;
  const DepositEntriesCompanion({
    this.id = const Value.absent(),
    this.forWhat = const Value.absent(),
    this.amount = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.date = const Value.absent(),
    this.remarks = const Value.absent(),
  });
  DepositEntriesCompanion.insert({
    this.id = const Value.absent(),
    required String forWhat,
    required double amount,
    required int categoryId,
    required DateTime date,
    this.remarks = const Value.absent(),
  })  : forWhat = Value(forWhat),
        amount = Value(amount),
        categoryId = Value(categoryId),
        date = Value(date);
  static Insertable<DepositEntry> custom({
    Expression<int>? id,
    Expression<String>? forWhat,
    Expression<double>? amount,
    Expression<int>? categoryId,
    Expression<DateTime>? date,
    Expression<String>? remarks,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (forWhat != null) 'for_what': forWhat,
      if (amount != null) 'amount': amount,
      if (categoryId != null) 'category_id': categoryId,
      if (date != null) 'date': date,
      if (remarks != null) 'remarks': remarks,
    });
  }

  DepositEntriesCompanion copyWith(
      {Value<int>? id,
      Value<String>? forWhat,
      Value<double>? amount,
      Value<int>? categoryId,
      Value<DateTime>? date,
      Value<String?>? remarks}) {
    return DepositEntriesCompanion(
      id: id ?? this.id,
      forWhat: forWhat ?? this.forWhat,
      amount: amount ?? this.amount,
      categoryId: categoryId ?? this.categoryId,
      date: date ?? this.date,
      remarks: remarks ?? this.remarks,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (forWhat.present) {
      map['for_what'] = Variable<String>(forWhat.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (remarks.present) {
      map['remarks'] = Variable<String>(remarks.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepositEntriesCompanion(')
          ..write('id: $id, ')
          ..write('forWhat: $forWhat, ')
          ..write('amount: $amount, ')
          ..write('categoryId: $categoryId, ')
          ..write('date: $date, ')
          ..write('remarks: $remarks')
          ..write(')'))
        .toString();
  }
}

class $DepositRedemptionsTable extends DepositRedemptions
    with TableInfo<$DepositRedemptionsTable, DepositRedemption> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepositRedemptionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _depositIdMeta =
      const VerificationMeta('depositId');
  @override
  late final GeneratedColumn<int> depositId = GeneratedColumn<int>(
      'deposit_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES deposit_entries (id)'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, depositId, date, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deposit_redemptions';
  @override
  VerificationContext validateIntegrity(Insertable<DepositRedemption> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('deposit_id')) {
      context.handle(_depositIdMeta,
          depositId.isAcceptableOrUnknown(data['deposit_id']!, _depositIdMeta));
    } else if (isInserting) {
      context.missing(_depositIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DepositRedemption map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DepositRedemption(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      depositId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deposit_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
    );
  }

  @override
  $DepositRedemptionsTable createAlias(String alias) {
    return $DepositRedemptionsTable(attachedDatabase, alias);
  }
}

class DepositRedemption extends DataClass
    implements Insertable<DepositRedemption> {
  final int id;
  final int depositId;
  final DateTime date;
  final double amount;
  const DepositRedemption(
      {required this.id,
      required this.depositId,
      required this.date,
      required this.amount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['deposit_id'] = Variable<int>(depositId);
    map['date'] = Variable<DateTime>(date);
    map['amount'] = Variable<double>(amount);
    return map;
  }

  DepositRedemptionsCompanion toCompanion(bool nullToAbsent) {
    return DepositRedemptionsCompanion(
      id: Value(id),
      depositId: Value(depositId),
      date: Value(date),
      amount: Value(amount),
    );
  }

  factory DepositRedemption.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DepositRedemption(
      id: serializer.fromJson<int>(json['id']),
      depositId: serializer.fromJson<int>(json['depositId']),
      date: serializer.fromJson<DateTime>(json['date']),
      amount: serializer.fromJson<double>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'depositId': serializer.toJson<int>(depositId),
      'date': serializer.toJson<DateTime>(date),
      'amount': serializer.toJson<double>(amount),
    };
  }

  DepositRedemption copyWith(
          {int? id, int? depositId, DateTime? date, double? amount}) =>
      DepositRedemption(
        id: id ?? this.id,
        depositId: depositId ?? this.depositId,
        date: date ?? this.date,
        amount: amount ?? this.amount,
      );
  DepositRedemption copyWithCompanion(DepositRedemptionsCompanion data) {
    return DepositRedemption(
      id: data.id.present ? data.id.value : this.id,
      depositId: data.depositId.present ? data.depositId.value : this.depositId,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DepositRedemption(')
          ..write('id: $id, ')
          ..write('depositId: $depositId, ')
          ..write('date: $date, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, depositId, date, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DepositRedemption &&
          other.id == this.id &&
          other.depositId == this.depositId &&
          other.date == this.date &&
          other.amount == this.amount);
}

class DepositRedemptionsCompanion extends UpdateCompanion<DepositRedemption> {
  final Value<int> id;
  final Value<int> depositId;
  final Value<DateTime> date;
  final Value<double> amount;
  const DepositRedemptionsCompanion({
    this.id = const Value.absent(),
    this.depositId = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
  });
  DepositRedemptionsCompanion.insert({
    this.id = const Value.absent(),
    required int depositId,
    required DateTime date,
    required double amount,
  })  : depositId = Value(depositId),
        date = Value(date),
        amount = Value(amount);
  static Insertable<DepositRedemption> custom({
    Expression<int>? id,
    Expression<int>? depositId,
    Expression<DateTime>? date,
    Expression<double>? amount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (depositId != null) 'deposit_id': depositId,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
    });
  }

  DepositRedemptionsCompanion copyWith(
      {Value<int>? id,
      Value<int>? depositId,
      Value<DateTime>? date,
      Value<double>? amount}) {
    return DepositRedemptionsCompanion(
      id: id ?? this.id,
      depositId: depositId ?? this.depositId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (depositId.present) {
      map['deposit_id'] = Variable<int>(depositId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepositRedemptionsCompanion(')
          ..write('id: $id, ')
          ..write('depositId: $depositId, ')
          ..write('date: $date, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }
}

class $DepositTopUpsTable extends DepositTopUps
    with TableInfo<$DepositTopUpsTable, DepositTopUp> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DepositTopUpsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      hasAutoIncrement: true,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('PRIMARY KEY AUTOINCREMENT'));
  static const VerificationMeta _depositIdMeta =
      const VerificationMeta('depositId');
  @override
  late final GeneratedColumn<int> depositId = GeneratedColumn<int>(
      'deposit_id', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES deposit_entries (id)'));
  static const VerificationMeta _dateMeta = const VerificationMeta('date');
  @override
  late final GeneratedColumn<DateTime> date = GeneratedColumn<DateTime>(
      'date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _amountMeta = const VerificationMeta('amount');
  @override
  late final GeneratedColumn<double> amount = GeneratedColumn<double>(
      'amount', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, depositId, date, amount];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'deposit_top_ups';
  @override
  VerificationContext validateIntegrity(Insertable<DepositTopUp> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('deposit_id')) {
      context.handle(_depositIdMeta,
          depositId.isAcceptableOrUnknown(data['deposit_id']!, _depositIdMeta));
    } else if (isInserting) {
      context.missing(_depositIdMeta);
    }
    if (data.containsKey('date')) {
      context.handle(
          _dateMeta, date.isAcceptableOrUnknown(data['date']!, _dateMeta));
    } else if (isInserting) {
      context.missing(_dateMeta);
    }
    if (data.containsKey('amount')) {
      context.handle(_amountMeta,
          amount.isAcceptableOrUnknown(data['amount']!, _amountMeta));
    } else if (isInserting) {
      context.missing(_amountMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DepositTopUp map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DepositTopUp(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      depositId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}deposit_id'])!,
      date: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}date'])!,
      amount: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}amount'])!,
    );
  }

  @override
  $DepositTopUpsTable createAlias(String alias) {
    return $DepositTopUpsTable(attachedDatabase, alias);
  }
}

class DepositTopUp extends DataClass implements Insertable<DepositTopUp> {
  final int id;
  final int depositId;
  final DateTime date;
  final double amount;
  const DepositTopUp(
      {required this.id,
      required this.depositId,
      required this.date,
      required this.amount});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['deposit_id'] = Variable<int>(depositId);
    map['date'] = Variable<DateTime>(date);
    map['amount'] = Variable<double>(amount);
    return map;
  }

  DepositTopUpsCompanion toCompanion(bool nullToAbsent) {
    return DepositTopUpsCompanion(
      id: Value(id),
      depositId: Value(depositId),
      date: Value(date),
      amount: Value(amount),
    );
  }

  factory DepositTopUp.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DepositTopUp(
      id: serializer.fromJson<int>(json['id']),
      depositId: serializer.fromJson<int>(json['depositId']),
      date: serializer.fromJson<DateTime>(json['date']),
      amount: serializer.fromJson<double>(json['amount']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'depositId': serializer.toJson<int>(depositId),
      'date': serializer.toJson<DateTime>(date),
      'amount': serializer.toJson<double>(amount),
    };
  }

  DepositTopUp copyWith(
          {int? id, int? depositId, DateTime? date, double? amount}) =>
      DepositTopUp(
        id: id ?? this.id,
        depositId: depositId ?? this.depositId,
        date: date ?? this.date,
        amount: amount ?? this.amount,
      );
  DepositTopUp copyWithCompanion(DepositTopUpsCompanion data) {
    return DepositTopUp(
      id: data.id.present ? data.id.value : this.id,
      depositId: data.depositId.present ? data.depositId.value : this.depositId,
      date: data.date.present ? data.date.value : this.date,
      amount: data.amount.present ? data.amount.value : this.amount,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DepositTopUp(')
          ..write('id: $id, ')
          ..write('depositId: $depositId, ')
          ..write('date: $date, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, depositId, date, amount);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DepositTopUp &&
          other.id == this.id &&
          other.depositId == this.depositId &&
          other.date == this.date &&
          other.amount == this.amount);
}

class DepositTopUpsCompanion extends UpdateCompanion<DepositTopUp> {
  final Value<int> id;
  final Value<int> depositId;
  final Value<DateTime> date;
  final Value<double> amount;
  const DepositTopUpsCompanion({
    this.id = const Value.absent(),
    this.depositId = const Value.absent(),
    this.date = const Value.absent(),
    this.amount = const Value.absent(),
  });
  DepositTopUpsCompanion.insert({
    this.id = const Value.absent(),
    required int depositId,
    required DateTime date,
    required double amount,
  })  : depositId = Value(depositId),
        date = Value(date),
        amount = Value(amount);
  static Insertable<DepositTopUp> custom({
    Expression<int>? id,
    Expression<int>? depositId,
    Expression<DateTime>? date,
    Expression<double>? amount,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (depositId != null) 'deposit_id': depositId,
      if (date != null) 'date': date,
      if (amount != null) 'amount': amount,
    });
  }

  DepositTopUpsCompanion copyWith(
      {Value<int>? id,
      Value<int>? depositId,
      Value<DateTime>? date,
      Value<double>? amount}) {
    return DepositTopUpsCompanion(
      id: id ?? this.id,
      depositId: depositId ?? this.depositId,
      date: date ?? this.date,
      amount: amount ?? this.amount,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (depositId.present) {
      map['deposit_id'] = Variable<int>(depositId.value);
    }
    if (date.present) {
      map['date'] = Variable<DateTime>(date.value);
    }
    if (amount.present) {
      map['amount'] = Variable<double>(amount.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DepositTopUpsCompanion(')
          ..write('id: $id, ')
          ..write('depositId: $depositId, ')
          ..write('date: $date, ')
          ..write('amount: $amount')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $CategoriesTable categories = $CategoriesTable(this);
  late final $IncomeEntriesTable incomeEntries = $IncomeEntriesTable(this);
  late final $ExpenseEntriesTable expenseEntries = $ExpenseEntriesTable(this);
  late final $CreditsTable credits = $CreditsTable(this);
  late final $CreditPaybacksTable creditPaybacks = $CreditPaybacksTable(this);
  late final $DepositEntriesTable depositEntries = $DepositEntriesTable(this);
  late final $DepositRedemptionsTable depositRedemptions =
      $DepositRedemptionsTable(this);
  late final $DepositTopUpsTable depositTopUps = $DepositTopUpsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        categories,
        incomeEntries,
        expenseEntries,
        credits,
        creditPaybacks,
        depositEntries,
        depositRedemptions,
        depositTopUps
      ];
}

typedef $$CategoriesTableCreateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  required String name,
  required String type,
  Value<bool> isDefault,
});
typedef $$CategoriesTableUpdateCompanionBuilder = CategoriesCompanion Function({
  Value<int> id,
  Value<String> name,
  Value<String> type,
  Value<bool> isDefault,
});

final class $$CategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $CategoriesTable, Category> {
  $$CategoriesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$IncomeEntriesTable, List<IncomeEntry>>
      _incomeEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.incomeEntries,
              aliasName: 'categories__id__income_entries__category_id');

  $$IncomeEntriesTableProcessedTableManager get incomeEntriesRefs {
    final manager = $$IncomeEntriesTableTableManager($_db, $_db.incomeEntries)
        .filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_incomeEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$ExpenseEntriesTable, List<ExpenseEntry>>
      _expenseEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.expenseEntries,
              aliasName: 'categories__id__expense_entries__category_id');

  $$ExpenseEntriesTableProcessedTableManager get expenseEntriesRefs {
    final manager = $$ExpenseEntriesTableTableManager($_db, $_db.expenseEntries)
        .filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_expenseEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DepositEntriesTable, List<DepositEntry>>
      _depositEntriesRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.depositEntries,
              aliasName: 'categories__id__deposit_entries__category_id');

  $$DepositEntriesTableProcessedTableManager get depositEntriesRefs {
    final manager = $$DepositEntriesTableTableManager($_db, $_db.depositEntries)
        .filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_depositEntriesRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnFilters(column));

  Expression<bool> incomeEntriesRefs(
      Expression<bool> Function($$IncomeEntriesTableFilterComposer f) f) {
    final $$IncomeEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.incomeEntries,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IncomeEntriesTableFilterComposer(
              $db: $db,
              $table: $db.incomeEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> expenseEntriesRefs(
      Expression<bool> Function($$ExpenseEntriesTableFilterComposer f) f) {
    final $$ExpenseEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenseEntries,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpenseEntriesTableFilterComposer(
              $db: $db,
              $table: $db.expenseEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> depositEntriesRefs(
      Expression<bool> Function($$DepositEntriesTableFilterComposer f) f) {
    final $$DepositEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableFilterComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isDefault => $composableBuilder(
      column: $table.isDefault, builder: (column) => ColumnOrderings(column));
}

class $$CategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CategoriesTable> {
  $$CategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isDefault =>
      $composableBuilder(column: $table.isDefault, builder: (column) => column);

  Expression<T> incomeEntriesRefs<T extends Object>(
      Expression<T> Function($$IncomeEntriesTableAnnotationComposer a) f) {
    final $$IncomeEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.incomeEntries,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$IncomeEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.incomeEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> expenseEntriesRefs<T extends Object>(
      Expression<T> Function($$ExpenseEntriesTableAnnotationComposer a) f) {
    final $$ExpenseEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.expenseEntries,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$ExpenseEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.expenseEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<T> depositEntriesRefs<T extends Object>(
      Expression<T> Function($$DepositEntriesTableAnnotationComposer a) f) {
    final $$DepositEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.categoryId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CategoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, $$CategoriesTableReferences),
    Category,
    PrefetchHooks Function(
        {bool incomeEntriesRefs,
        bool expenseEntriesRefs,
        bool depositEntriesRefs})> {
  $$CategoriesTableTableManager(_$AppDatabase db, $CategoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<bool> isDefault = const Value.absent(),
          }) =>
              CategoriesCompanion(
            id: id,
            name: name,
            type: type,
            isDefault: isDefault,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String name,
            required String type,
            Value<bool> isDefault = const Value.absent(),
          }) =>
              CategoriesCompanion.insert(
            id: id,
            name: name,
            type: type,
            isDefault: isDefault,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CategoriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {incomeEntriesRefs = false,
              expenseEntriesRefs = false,
              depositEntriesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (incomeEntriesRefs) db.incomeEntries,
                if (expenseEntriesRefs) db.expenseEntries,
                if (depositEntriesRefs) db.depositEntries
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (incomeEntriesRefs)
                    await $_getPrefetchedData<Category, $CategoriesTable,
                            IncomeEntry>(
                        currentTable: table,
                        referencedTable: $$CategoriesTableReferences
                            ._incomeEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CategoriesTableReferences(db, table, p0)
                                .incomeEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.categoryId == item.id),
                        typedResults: items),
                  if (expenseEntriesRefs)
                    await $_getPrefetchedData<Category, $CategoriesTable,
                            ExpenseEntry>(
                        currentTable: table,
                        referencedTable: $$CategoriesTableReferences
                            ._expenseEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CategoriesTableReferences(db, table, p0)
                                .expenseEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.categoryId == item.id),
                        typedResults: items),
                  if (depositEntriesRefs)
                    await $_getPrefetchedData<Category, $CategoriesTable,
                            DepositEntry>(
                        currentTable: table,
                        referencedTable: $$CategoriesTableReferences
                            ._depositEntriesRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CategoriesTableReferences(db, table, p0)
                                .depositEntriesRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.categoryId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CategoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CategoriesTable,
    Category,
    $$CategoriesTableFilterComposer,
    $$CategoriesTableOrderingComposer,
    $$CategoriesTableAnnotationComposer,
    $$CategoriesTableCreateCompanionBuilder,
    $$CategoriesTableUpdateCompanionBuilder,
    (Category, $$CategoriesTableReferences),
    Category,
    PrefetchHooks Function(
        {bool incomeEntriesRefs,
        bool expenseEntriesRefs,
        bool depositEntriesRefs})>;
typedef $$IncomeEntriesTableCreateCompanionBuilder = IncomeEntriesCompanion
    Function({
  Value<int> id,
  required DateTime date,
  required double amount,
  required int categoryId,
  Value<String?> remarks,
});
typedef $$IncomeEntriesTableUpdateCompanionBuilder = IncomeEntriesCompanion
    Function({
  Value<int> id,
  Value<DateTime> date,
  Value<double> amount,
  Value<int> categoryId,
  Value<String?> remarks,
});

final class $$IncomeEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $IncomeEntriesTable, IncomeEntry> {
  $$IncomeEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('income_entries__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager($_db, $_db.categories)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$IncomeEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $IncomeEntriesTable> {
  $$IncomeEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnFilters(column));

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableFilterComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$IncomeEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $IncomeEntriesTable> {
  $$IncomeEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnOrderings(column));

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableOrderingComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$IncomeEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $IncomeEntriesTable> {
  $$IncomeEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableAnnotationComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$IncomeEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $IncomeEntriesTable,
    IncomeEntry,
    $$IncomeEntriesTableFilterComposer,
    $$IncomeEntriesTableOrderingComposer,
    $$IncomeEntriesTableAnnotationComposer,
    $$IncomeEntriesTableCreateCompanionBuilder,
    $$IncomeEntriesTableUpdateCompanionBuilder,
    (IncomeEntry, $$IncomeEntriesTableReferences),
    IncomeEntry,
    PrefetchHooks Function({bool categoryId})> {
  $$IncomeEntriesTableTableManager(_$AppDatabase db, $IncomeEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$IncomeEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$IncomeEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$IncomeEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<int> categoryId = const Value.absent(),
            Value<String?> remarks = const Value.absent(),
          }) =>
              IncomeEntriesCompanion(
            id: id,
            date: date,
            amount: amount,
            categoryId: categoryId,
            remarks: remarks,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime date,
            required double amount,
            required int categoryId,
            Value<String?> remarks = const Value.absent(),
          }) =>
              IncomeEntriesCompanion.insert(
            id: id,
            date: date,
            amount: amount,
            categoryId: categoryId,
            remarks: remarks,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$IncomeEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (categoryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoryId,
                    referencedTable:
                        $$IncomeEntriesTableReferences._categoryIdTable(db),
                    referencedColumn:
                        $$IncomeEntriesTableReferences._categoryIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$IncomeEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $IncomeEntriesTable,
    IncomeEntry,
    $$IncomeEntriesTableFilterComposer,
    $$IncomeEntriesTableOrderingComposer,
    $$IncomeEntriesTableAnnotationComposer,
    $$IncomeEntriesTableCreateCompanionBuilder,
    $$IncomeEntriesTableUpdateCompanionBuilder,
    (IncomeEntry, $$IncomeEntriesTableReferences),
    IncomeEntry,
    PrefetchHooks Function({bool categoryId})>;
typedef $$ExpenseEntriesTableCreateCompanionBuilder = ExpenseEntriesCompanion
    Function({
  Value<int> id,
  required DateTime date,
  required double amount,
  required int categoryId,
  Value<String?> remarks,
});
typedef $$ExpenseEntriesTableUpdateCompanionBuilder = ExpenseEntriesCompanion
    Function({
  Value<int> id,
  Value<DateTime> date,
  Value<double> amount,
  Value<int> categoryId,
  Value<String?> remarks,
});

final class $$ExpenseEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $ExpenseEntriesTable, ExpenseEntry> {
  $$ExpenseEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('expense_entries__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager($_db, $_db.categories)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$ExpenseEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnFilters(column));

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableFilterComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpenseEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnOrderings(column));

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableOrderingComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpenseEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExpenseEntriesTable> {
  $$ExpenseEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableAnnotationComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$ExpenseEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ExpenseEntriesTable,
    ExpenseEntry,
    $$ExpenseEntriesTableFilterComposer,
    $$ExpenseEntriesTableOrderingComposer,
    $$ExpenseEntriesTableAnnotationComposer,
    $$ExpenseEntriesTableCreateCompanionBuilder,
    $$ExpenseEntriesTableUpdateCompanionBuilder,
    (ExpenseEntry, $$ExpenseEntriesTableReferences),
    ExpenseEntry,
    PrefetchHooks Function({bool categoryId})> {
  $$ExpenseEntriesTableTableManager(
      _$AppDatabase db, $ExpenseEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExpenseEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExpenseEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExpenseEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<int> categoryId = const Value.absent(),
            Value<String?> remarks = const Value.absent(),
          }) =>
              ExpenseEntriesCompanion(
            id: id,
            date: date,
            amount: amount,
            categoryId: categoryId,
            remarks: remarks,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required DateTime date,
            required double amount,
            required int categoryId,
            Value<String?> remarks = const Value.absent(),
          }) =>
              ExpenseEntriesCompanion.insert(
            id: id,
            date: date,
            amount: amount,
            categoryId: categoryId,
            remarks: remarks,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$ExpenseEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (categoryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoryId,
                    referencedTable:
                        $$ExpenseEntriesTableReferences._categoryIdTable(db),
                    referencedColumn:
                        $$ExpenseEntriesTableReferences._categoryIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$ExpenseEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ExpenseEntriesTable,
    ExpenseEntry,
    $$ExpenseEntriesTableFilterComposer,
    $$ExpenseEntriesTableOrderingComposer,
    $$ExpenseEntriesTableAnnotationComposer,
    $$ExpenseEntriesTableCreateCompanionBuilder,
    $$ExpenseEntriesTableUpdateCompanionBuilder,
    (ExpenseEntry, $$ExpenseEntriesTableReferences),
    ExpenseEntry,
    PrefetchHooks Function({bool categoryId})>;
typedef $$CreditsTableCreateCompanionBuilder = CreditsCompanion Function({
  Value<int> id,
  required String fromWhom,
  required double amount,
  required DateTime date,
  Value<String?> remarks,
});
typedef $$CreditsTableUpdateCompanionBuilder = CreditsCompanion Function({
  Value<int> id,
  Value<String> fromWhom,
  Value<double> amount,
  Value<DateTime> date,
  Value<String?> remarks,
});

final class $$CreditsTableReferences
    extends BaseReferences<_$AppDatabase, $CreditsTable, Credit> {
  $$CreditsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CreditPaybacksTable, List<CreditPayback>>
      _creditPaybacksRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.creditPaybacks,
              aliasName: 'credits__id__credit_paybacks__credit_id');

  $$CreditPaybacksTableProcessedTableManager get creditPaybacksRefs {
    final manager = $$CreditPaybacksTableTableManager($_db, $_db.creditPaybacks)
        .filter((f) => f.creditId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_creditPaybacksRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$CreditsTableFilterComposer
    extends Composer<_$AppDatabase, $CreditsTable> {
  $$CreditsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get fromWhom => $composableBuilder(
      column: $table.fromWhom, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnFilters(column));

  Expression<bool> creditPaybacksRefs(
      Expression<bool> Function($$CreditPaybacksTableFilterComposer f) f) {
    final $$CreditPaybacksTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.creditPaybacks,
        getReferencedColumn: (t) => t.creditId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CreditPaybacksTableFilterComposer(
              $db: $db,
              $table: $db.creditPaybacks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CreditsTableOrderingComposer
    extends Composer<_$AppDatabase, $CreditsTable> {
  $$CreditsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get fromWhom => $composableBuilder(
      column: $table.fromWhom, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnOrderings(column));
}

class $$CreditsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CreditsTable> {
  $$CreditsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get fromWhom =>
      $composableBuilder(column: $table.fromWhom, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  Expression<T> creditPaybacksRefs<T extends Object>(
      Expression<T> Function($$CreditPaybacksTableAnnotationComposer a) f) {
    final $$CreditPaybacksTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.creditPaybacks,
        getReferencedColumn: (t) => t.creditId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CreditPaybacksTableAnnotationComposer(
              $db: $db,
              $table: $db.creditPaybacks,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$CreditsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CreditsTable,
    Credit,
    $$CreditsTableFilterComposer,
    $$CreditsTableOrderingComposer,
    $$CreditsTableAnnotationComposer,
    $$CreditsTableCreateCompanionBuilder,
    $$CreditsTableUpdateCompanionBuilder,
    (Credit, $$CreditsTableReferences),
    Credit,
    PrefetchHooks Function({bool creditPaybacksRefs})> {
  $$CreditsTableTableManager(_$AppDatabase db, $CreditsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CreditsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CreditsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CreditsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> fromWhom = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> remarks = const Value.absent(),
          }) =>
              CreditsCompanion(
            id: id,
            fromWhom: fromWhom,
            amount: amount,
            date: date,
            remarks: remarks,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String fromWhom,
            required double amount,
            required DateTime date,
            Value<String?> remarks = const Value.absent(),
          }) =>
              CreditsCompanion.insert(
            id: id,
            fromWhom: fromWhom,
            amount: amount,
            date: date,
            remarks: remarks,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) =>
                  (e.readTable(table), $$CreditsTableReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: ({creditPaybacksRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (creditPaybacksRefs) db.creditPaybacks
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (creditPaybacksRefs)
                    await $_getPrefetchedData<Credit, $CreditsTable,
                            CreditPayback>(
                        currentTable: table,
                        referencedTable: $$CreditsTableReferences
                            ._creditPaybacksRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$CreditsTableReferences(db, table, p0)
                                .creditPaybacksRefs,
                        referencedItemsForCurrentItem: (item,
                                referencedItems) =>
                            referencedItems.where((e) => e.creditId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$CreditsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CreditsTable,
    Credit,
    $$CreditsTableFilterComposer,
    $$CreditsTableOrderingComposer,
    $$CreditsTableAnnotationComposer,
    $$CreditsTableCreateCompanionBuilder,
    $$CreditsTableUpdateCompanionBuilder,
    (Credit, $$CreditsTableReferences),
    Credit,
    PrefetchHooks Function({bool creditPaybacksRefs})>;
typedef $$CreditPaybacksTableCreateCompanionBuilder = CreditPaybacksCompanion
    Function({
  Value<int> id,
  required int creditId,
  required DateTime date,
  required double amount,
});
typedef $$CreditPaybacksTableUpdateCompanionBuilder = CreditPaybacksCompanion
    Function({
  Value<int> id,
  Value<int> creditId,
  Value<DateTime> date,
  Value<double> amount,
});

final class $$CreditPaybacksTableReferences
    extends BaseReferences<_$AppDatabase, $CreditPaybacksTable, CreditPayback> {
  $$CreditPaybacksTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CreditsTable _creditIdTable(_$AppDatabase db) =>
      db.credits.createAlias('credit_paybacks__credit_id__credits__id');

  $$CreditsTableProcessedTableManager get creditId {
    final $_column = $_itemColumn<int>('credit_id')!;

    final manager = $$CreditsTableTableManager($_db, $_db.credits)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_creditIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CreditPaybacksTableFilterComposer
    extends Composer<_$AppDatabase, $CreditPaybacksTable> {
  $$CreditPaybacksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  $$CreditsTableFilterComposer get creditId {
    final $$CreditsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.creditId,
        referencedTable: $db.credits,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CreditsTableFilterComposer(
              $db: $db,
              $table: $db.credits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CreditPaybacksTableOrderingComposer
    extends Composer<_$AppDatabase, $CreditPaybacksTable> {
  $$CreditPaybacksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  $$CreditsTableOrderingComposer get creditId {
    final $$CreditsTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.creditId,
        referencedTable: $db.credits,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CreditsTableOrderingComposer(
              $db: $db,
              $table: $db.credits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CreditPaybacksTableAnnotationComposer
    extends Composer<_$AppDatabase, $CreditPaybacksTable> {
  $$CreditPaybacksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$CreditsTableAnnotationComposer get creditId {
    final $$CreditsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.creditId,
        referencedTable: $db.credits,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CreditsTableAnnotationComposer(
              $db: $db,
              $table: $db.credits,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CreditPaybacksTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CreditPaybacksTable,
    CreditPayback,
    $$CreditPaybacksTableFilterComposer,
    $$CreditPaybacksTableOrderingComposer,
    $$CreditPaybacksTableAnnotationComposer,
    $$CreditPaybacksTableCreateCompanionBuilder,
    $$CreditPaybacksTableUpdateCompanionBuilder,
    (CreditPayback, $$CreditPaybacksTableReferences),
    CreditPayback,
    PrefetchHooks Function({bool creditId})> {
  $$CreditPaybacksTableTableManager(
      _$AppDatabase db, $CreditPaybacksTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CreditPaybacksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CreditPaybacksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CreditPaybacksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> creditId = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<double> amount = const Value.absent(),
          }) =>
              CreditPaybacksCompanion(
            id: id,
            creditId: creditId,
            date: date,
            amount: amount,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int creditId,
            required DateTime date,
            required double amount,
          }) =>
              CreditPaybacksCompanion.insert(
            id: id,
            creditId: creditId,
            date: date,
            amount: amount,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CreditPaybacksTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({creditId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (creditId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.creditId,
                    referencedTable:
                        $$CreditPaybacksTableReferences._creditIdTable(db),
                    referencedColumn:
                        $$CreditPaybacksTableReferences._creditIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$CreditPaybacksTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CreditPaybacksTable,
    CreditPayback,
    $$CreditPaybacksTableFilterComposer,
    $$CreditPaybacksTableOrderingComposer,
    $$CreditPaybacksTableAnnotationComposer,
    $$CreditPaybacksTableCreateCompanionBuilder,
    $$CreditPaybacksTableUpdateCompanionBuilder,
    (CreditPayback, $$CreditPaybacksTableReferences),
    CreditPayback,
    PrefetchHooks Function({bool creditId})>;
typedef $$DepositEntriesTableCreateCompanionBuilder = DepositEntriesCompanion
    Function({
  Value<int> id,
  required String forWhat,
  required double amount,
  required int categoryId,
  required DateTime date,
  Value<String?> remarks,
});
typedef $$DepositEntriesTableUpdateCompanionBuilder = DepositEntriesCompanion
    Function({
  Value<int> id,
  Value<String> forWhat,
  Value<double> amount,
  Value<int> categoryId,
  Value<DateTime> date,
  Value<String?> remarks,
});

final class $$DepositEntriesTableReferences
    extends BaseReferences<_$AppDatabase, $DepositEntriesTable, DepositEntry> {
  $$DepositEntriesTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $CategoriesTable _categoryIdTable(_$AppDatabase db) =>
      db.categories.createAlias('deposit_entries__category_id__categories__id');

  $$CategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$CategoriesTableTableManager($_db, $_db.categories)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }

  static MultiTypedResultKey<$DepositRedemptionsTable, List<DepositRedemption>>
      _depositRedemptionsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.depositRedemptions,
              aliasName:
                  'deposit_entries__id__deposit_redemptions__deposit_id');

  $$DepositRedemptionsTableProcessedTableManager get depositRedemptionsRefs {
    final manager =
        $$DepositRedemptionsTableTableManager($_db, $_db.depositRedemptions)
            .filter((f) => f.depositId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache =
        $_typedResult.readTableOrNull(_depositRedemptionsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }

  static MultiTypedResultKey<$DepositTopUpsTable, List<DepositTopUp>>
      _depositTopUpsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.depositTopUps,
              aliasName: 'deposit_entries__id__deposit_top_ups__deposit_id');

  $$DepositTopUpsTableProcessedTableManager get depositTopUpsRefs {
    final manager = $$DepositTopUpsTableTableManager($_db, $_db.depositTopUps)
        .filter((f) => f.depositId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_depositTopUpsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$DepositEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $DepositEntriesTable> {
  $$DepositEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get forWhat => $composableBuilder(
      column: $table.forWhat, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnFilters(column));

  $$CategoriesTableFilterComposer get categoryId {
    final $$CategoriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableFilterComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<bool> depositRedemptionsRefs(
      Expression<bool> Function($$DepositRedemptionsTableFilterComposer f) f) {
    final $$DepositRedemptionsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.depositRedemptions,
        getReferencedColumn: (t) => t.depositId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositRedemptionsTableFilterComposer(
              $db: $db,
              $table: $db.depositRedemptions,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }

  Expression<bool> depositTopUpsRefs(
      Expression<bool> Function($$DepositTopUpsTableFilterComposer f) f) {
    final $$DepositTopUpsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.depositTopUps,
        getReferencedColumn: (t) => t.depositId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositTopUpsTableFilterComposer(
              $db: $db,
              $table: $db.depositTopUps,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DepositEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $DepositEntriesTable> {
  $$DepositEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get forWhat => $composableBuilder(
      column: $table.forWhat, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get remarks => $composableBuilder(
      column: $table.remarks, builder: (column) => ColumnOrderings(column));

  $$CategoriesTableOrderingComposer get categoryId {
    final $$CategoriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableOrderingComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DepositEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepositEntriesTable> {
  $$DepositEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get forWhat =>
      $composableBuilder(column: $table.forWhat, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<String> get remarks =>
      $composableBuilder(column: $table.remarks, builder: (column) => column);

  $$CategoriesTableAnnotationComposer get categoryId {
    final $$CategoriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.categoryId,
        referencedTable: $db.categories,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CategoriesTableAnnotationComposer(
              $db: $db,
              $table: $db.categories,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }

  Expression<T> depositRedemptionsRefs<T extends Object>(
      Expression<T> Function($$DepositRedemptionsTableAnnotationComposer a) f) {
    final $$DepositRedemptionsTableAnnotationComposer composer =
        $composerBuilder(
            composer: this,
            getCurrentColumn: (t) => t.id,
            referencedTable: $db.depositRedemptions,
            getReferencedColumn: (t) => t.depositId,
            builder: (joinBuilder,
                    {$addJoinBuilderToRootComposer,
                    $removeJoinBuilderFromRootComposer}) =>
                $$DepositRedemptionsTableAnnotationComposer(
                  $db: $db,
                  $table: $db.depositRedemptions,
                  $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                  joinBuilder: joinBuilder,
                  $removeJoinBuilderFromRootComposer:
                      $removeJoinBuilderFromRootComposer,
                ));
    return f(composer);
  }

  Expression<T> depositTopUpsRefs<T extends Object>(
      Expression<T> Function($$DepositTopUpsTableAnnotationComposer a) f) {
    final $$DepositTopUpsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.depositTopUps,
        getReferencedColumn: (t) => t.depositId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositTopUpsTableAnnotationComposer(
              $db: $db,
              $table: $db.depositTopUps,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$DepositEntriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DepositEntriesTable,
    DepositEntry,
    $$DepositEntriesTableFilterComposer,
    $$DepositEntriesTableOrderingComposer,
    $$DepositEntriesTableAnnotationComposer,
    $$DepositEntriesTableCreateCompanionBuilder,
    $$DepositEntriesTableUpdateCompanionBuilder,
    (DepositEntry, $$DepositEntriesTableReferences),
    DepositEntry,
    PrefetchHooks Function(
        {bool categoryId,
        bool depositRedemptionsRefs,
        bool depositTopUpsRefs})> {
  $$DepositEntriesTableTableManager(
      _$AppDatabase db, $DepositEntriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepositEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepositEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepositEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> forWhat = const Value.absent(),
            Value<double> amount = const Value.absent(),
            Value<int> categoryId = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<String?> remarks = const Value.absent(),
          }) =>
              DepositEntriesCompanion(
            id: id,
            forWhat: forWhat,
            amount: amount,
            categoryId: categoryId,
            date: date,
            remarks: remarks,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String forWhat,
            required double amount,
            required int categoryId,
            required DateTime date,
            Value<String?> remarks = const Value.absent(),
          }) =>
              DepositEntriesCompanion.insert(
            id: id,
            forWhat: forWhat,
            amount: amount,
            categoryId: categoryId,
            date: date,
            remarks: remarks,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DepositEntriesTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: (
              {categoryId = false,
              depositRedemptionsRefs = false,
              depositTopUpsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (depositRedemptionsRefs) db.depositRedemptions,
                if (depositTopUpsRefs) db.depositTopUps
              ],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (categoryId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.categoryId,
                    referencedTable:
                        $$DepositEntriesTableReferences._categoryIdTable(db),
                    referencedColumn:
                        $$DepositEntriesTableReferences._categoryIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (depositRedemptionsRefs)
                    await $_getPrefetchedData<DepositEntry,
                            $DepositEntriesTable, DepositRedemption>(
                        currentTable: table,
                        referencedTable: $$DepositEntriesTableReferences
                            ._depositRedemptionsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DepositEntriesTableReferences(db, table, p0)
                                .depositRedemptionsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.depositId == item.id),
                        typedResults: items),
                  if (depositTopUpsRefs)
                    await $_getPrefetchedData<DepositEntry,
                            $DepositEntriesTable, DepositTopUp>(
                        currentTable: table,
                        referencedTable: $$DepositEntriesTableReferences
                            ._depositTopUpsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$DepositEntriesTableReferences(db, table, p0)
                                .depositTopUpsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.depositId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$DepositEntriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DepositEntriesTable,
    DepositEntry,
    $$DepositEntriesTableFilterComposer,
    $$DepositEntriesTableOrderingComposer,
    $$DepositEntriesTableAnnotationComposer,
    $$DepositEntriesTableCreateCompanionBuilder,
    $$DepositEntriesTableUpdateCompanionBuilder,
    (DepositEntry, $$DepositEntriesTableReferences),
    DepositEntry,
    PrefetchHooks Function(
        {bool categoryId,
        bool depositRedemptionsRefs,
        bool depositTopUpsRefs})>;
typedef $$DepositRedemptionsTableCreateCompanionBuilder
    = DepositRedemptionsCompanion Function({
  Value<int> id,
  required int depositId,
  required DateTime date,
  required double amount,
});
typedef $$DepositRedemptionsTableUpdateCompanionBuilder
    = DepositRedemptionsCompanion Function({
  Value<int> id,
  Value<int> depositId,
  Value<DateTime> date,
  Value<double> amount,
});

final class $$DepositRedemptionsTableReferences extends BaseReferences<
    _$AppDatabase, $DepositRedemptionsTable, DepositRedemption> {
  $$DepositRedemptionsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DepositEntriesTable _depositIdTable(_$AppDatabase db) =>
      db.depositEntries
          .createAlias('deposit_redemptions__deposit_id__deposit_entries__id');

  $$DepositEntriesTableProcessedTableManager get depositId {
    final $_column = $_itemColumn<int>('deposit_id')!;

    final manager = $$DepositEntriesTableTableManager($_db, $_db.depositEntries)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_depositIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DepositRedemptionsTableFilterComposer
    extends Composer<_$AppDatabase, $DepositRedemptionsTable> {
  $$DepositRedemptionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  $$DepositEntriesTableFilterComposer get depositId {
    final $$DepositEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.depositId,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableFilterComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DepositRedemptionsTableOrderingComposer
    extends Composer<_$AppDatabase, $DepositRedemptionsTable> {
  $$DepositRedemptionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  $$DepositEntriesTableOrderingComposer get depositId {
    final $$DepositEntriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.depositId,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableOrderingComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DepositRedemptionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepositRedemptionsTable> {
  $$DepositRedemptionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$DepositEntriesTableAnnotationComposer get depositId {
    final $$DepositEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.depositId,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DepositRedemptionsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DepositRedemptionsTable,
    DepositRedemption,
    $$DepositRedemptionsTableFilterComposer,
    $$DepositRedemptionsTableOrderingComposer,
    $$DepositRedemptionsTableAnnotationComposer,
    $$DepositRedemptionsTableCreateCompanionBuilder,
    $$DepositRedemptionsTableUpdateCompanionBuilder,
    (DepositRedemption, $$DepositRedemptionsTableReferences),
    DepositRedemption,
    PrefetchHooks Function({bool depositId})> {
  $$DepositRedemptionsTableTableManager(
      _$AppDatabase db, $DepositRedemptionsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepositRedemptionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepositRedemptionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepositRedemptionsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> depositId = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<double> amount = const Value.absent(),
          }) =>
              DepositRedemptionsCompanion(
            id: id,
            depositId: depositId,
            date: date,
            amount: amount,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int depositId,
            required DateTime date,
            required double amount,
          }) =>
              DepositRedemptionsCompanion.insert(
            id: id,
            depositId: depositId,
            date: date,
            amount: amount,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DepositRedemptionsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({depositId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (depositId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.depositId,
                    referencedTable:
                        $$DepositRedemptionsTableReferences._depositIdTable(db),
                    referencedColumn: $$DepositRedemptionsTableReferences
                        ._depositIdTable(db)
                        .id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DepositRedemptionsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DepositRedemptionsTable,
    DepositRedemption,
    $$DepositRedemptionsTableFilterComposer,
    $$DepositRedemptionsTableOrderingComposer,
    $$DepositRedemptionsTableAnnotationComposer,
    $$DepositRedemptionsTableCreateCompanionBuilder,
    $$DepositRedemptionsTableUpdateCompanionBuilder,
    (DepositRedemption, $$DepositRedemptionsTableReferences),
    DepositRedemption,
    PrefetchHooks Function({bool depositId})>;
typedef $$DepositTopUpsTableCreateCompanionBuilder = DepositTopUpsCompanion
    Function({
  Value<int> id,
  required int depositId,
  required DateTime date,
  required double amount,
});
typedef $$DepositTopUpsTableUpdateCompanionBuilder = DepositTopUpsCompanion
    Function({
  Value<int> id,
  Value<int> depositId,
  Value<DateTime> date,
  Value<double> amount,
});

final class $$DepositTopUpsTableReferences
    extends BaseReferences<_$AppDatabase, $DepositTopUpsTable, DepositTopUp> {
  $$DepositTopUpsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $DepositEntriesTable _depositIdTable(_$AppDatabase db) =>
      db.depositEntries
          .createAlias('deposit_top_ups__deposit_id__deposit_entries__id');

  $$DepositEntriesTableProcessedTableManager get depositId {
    final $_column = $_itemColumn<int>('deposit_id')!;

    final manager = $$DepositEntriesTableTableManager($_db, $_db.depositEntries)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_depositIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$DepositTopUpsTableFilterComposer
    extends Composer<_$AppDatabase, $DepositTopUpsTable> {
  $$DepositTopUpsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnFilters(column));

  $$DepositEntriesTableFilterComposer get depositId {
    final $$DepositEntriesTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.depositId,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableFilterComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DepositTopUpsTableOrderingComposer
    extends Composer<_$AppDatabase, $DepositTopUpsTable> {
  $$DepositTopUpsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get date => $composableBuilder(
      column: $table.date, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get amount => $composableBuilder(
      column: $table.amount, builder: (column) => ColumnOrderings(column));

  $$DepositEntriesTableOrderingComposer get depositId {
    final $$DepositEntriesTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.depositId,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableOrderingComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DepositTopUpsTableAnnotationComposer
    extends Composer<_$AppDatabase, $DepositTopUpsTable> {
  $$DepositTopUpsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get date =>
      $composableBuilder(column: $table.date, builder: (column) => column);

  GeneratedColumn<double> get amount =>
      $composableBuilder(column: $table.amount, builder: (column) => column);

  $$DepositEntriesTableAnnotationComposer get depositId {
    final $$DepositEntriesTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.depositId,
        referencedTable: $db.depositEntries,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$DepositEntriesTableAnnotationComposer(
              $db: $db,
              $table: $db.depositEntries,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$DepositTopUpsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $DepositTopUpsTable,
    DepositTopUp,
    $$DepositTopUpsTableFilterComposer,
    $$DepositTopUpsTableOrderingComposer,
    $$DepositTopUpsTableAnnotationComposer,
    $$DepositTopUpsTableCreateCompanionBuilder,
    $$DepositTopUpsTableUpdateCompanionBuilder,
    (DepositTopUp, $$DepositTopUpsTableReferences),
    DepositTopUp,
    PrefetchHooks Function({bool depositId})> {
  $$DepositTopUpsTableTableManager(_$AppDatabase db, $DepositTopUpsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DepositTopUpsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DepositTopUpsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DepositTopUpsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> depositId = const Value.absent(),
            Value<DateTime> date = const Value.absent(),
            Value<double> amount = const Value.absent(),
          }) =>
              DepositTopUpsCompanion(
            id: id,
            depositId: depositId,
            date: date,
            amount: amount,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int depositId,
            required DateTime date,
            required double amount,
          }) =>
              DepositTopUpsCompanion.insert(
            id: id,
            depositId: depositId,
            date: date,
            amount: amount,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$DepositTopUpsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({depositId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (depositId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.depositId,
                    referencedTable:
                        $$DepositTopUpsTableReferences._depositIdTable(db),
                    referencedColumn:
                        $$DepositTopUpsTableReferences._depositIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$DepositTopUpsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $DepositTopUpsTable,
    DepositTopUp,
    $$DepositTopUpsTableFilterComposer,
    $$DepositTopUpsTableOrderingComposer,
    $$DepositTopUpsTableAnnotationComposer,
    $$DepositTopUpsTableCreateCompanionBuilder,
    $$DepositTopUpsTableUpdateCompanionBuilder,
    (DepositTopUp, $$DepositTopUpsTableReferences),
    DepositTopUp,
    PrefetchHooks Function({bool depositId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$CategoriesTableTableManager get categories =>
      $$CategoriesTableTableManager(_db, _db.categories);
  $$IncomeEntriesTableTableManager get incomeEntries =>
      $$IncomeEntriesTableTableManager(_db, _db.incomeEntries);
  $$ExpenseEntriesTableTableManager get expenseEntries =>
      $$ExpenseEntriesTableTableManager(_db, _db.expenseEntries);
  $$CreditsTableTableManager get credits =>
      $$CreditsTableTableManager(_db, _db.credits);
  $$CreditPaybacksTableTableManager get creditPaybacks =>
      $$CreditPaybacksTableTableManager(_db, _db.creditPaybacks);
  $$DepositEntriesTableTableManager get depositEntries =>
      $$DepositEntriesTableTableManager(_db, _db.depositEntries);
  $$DepositRedemptionsTableTableManager get depositRedemptions =>
      $$DepositRedemptionsTableTableManager(_db, _db.depositRedemptions);
  $$DepositTopUpsTableTableManager get depositTopUps =>
      $$DepositTopUpsTableTableManager(_db, _db.depositTopUps);
}
