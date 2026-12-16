/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class PatientAccount
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PatientAccount._({
    this.id,
    required this.patientId,
    required this.name,
    required this.phone,
    this.email,
    this.abhaNumber,
    required this.passwordHash,
    required this.onboardingComplete,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PatientAccount({
    int? id,
    required String patientId,
    required String name,
    required String phone,
    String? email,
    String? abhaNumber,
    required String passwordHash,
    required bool onboardingComplete,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PatientAccountImpl;

  factory PatientAccount.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientAccount(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      abhaNumber: jsonSerialization['abhaNumber'] as String?,
      passwordHash: jsonSerialization['passwordHash'] as String,
      onboardingComplete: _is.BoolJsonExtension.fromJson(
        jsonSerialization['onboardingComplete'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = PatientAccountTable();

  static const db = PatientAccountRepository._();

  @override
  int? id;

  String patientId;

  String name;

  String phone;

  String? email;

  String? abhaNumber;

  String passwordHash;

  bool onboardingComplete;

  DateTime createdAt;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PatientAccount]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PatientAccount copyWith({
    int? id,
    String? patientId,
    String? name,
    String? phone,
    String? email,
    String? abhaNumber,
    String? passwordHash,
    bool? onboardingComplete,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientAccount',
      if (id != null) 'id': id,
      'patientId': patientId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      'passwordHash': passwordHash,
      'onboardingComplete': onboardingComplete,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientAccount',
      if (id != null) 'id': id,
      'patientId': patientId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      'passwordHash': passwordHash,
      'onboardingComplete': onboardingComplete,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PatientAccountInclude include() {
    return PatientAccountInclude._();
  }

  static PatientAccountIncludeList includeList({
    _is.WhereExpressionBuilder<PatientAccountTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientAccountTable>? orderBy,
    _is.OrderByListBuilder<PatientAccountTable>? orderByList,
    PatientAccountInclude? include,
  }) {
    return PatientAccountIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientAccount.t),
      orderByList: orderByList?.call(PatientAccount.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientAccountImpl extends PatientAccount {
  _PatientAccountImpl({
    int? id,
    required String patientId,
    required String name,
    required String phone,
    String? email,
    String? abhaNumber,
    required String passwordHash,
    required bool onboardingComplete,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         name: name,
         phone: phone,
         email: email,
         abhaNumber: abhaNumber,
         passwordHash: passwordHash,
         onboardingComplete: onboardingComplete,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PatientAccount]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PatientAccount copyWith({
    Object? id = _Undefined,
    String? patientId,
    String? name,
    String? phone,
    Object? email = _Undefined,
    Object? abhaNumber = _Undefined,
    String? passwordHash,
    bool? onboardingComplete,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PatientAccount(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      abhaNumber: abhaNumber is String? ? abhaNumber : this.abhaNumber,
      passwordHash: passwordHash ?? this.passwordHash,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PatientAccountUpdateTable extends _is.UpdateTable<PatientAccountTable> {
  PatientAccountUpdateTable(super.table);

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> email(String? value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> abhaNumber(String? value) => _is.ColumnValue(
    table.abhaNumber,
    value,
  );

  _is.ColumnValue<String, String> passwordHash(String value) => _is.ColumnValue(
    table.passwordHash,
    value,
  );

  _is.ColumnValue<bool, bool> onboardingComplete(bool value) => _is.ColumnValue(
    table.onboardingComplete,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PatientAccountTable extends _is.Table<int?> {
  PatientAccountTable({super.tableRelation})
    : super(tableName: 'patient_account') {
    updateTable = PatientAccountUpdateTable(this);
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    abhaNumber = _is.ColumnString(
      'abhaNumber',
      this,
    );
    passwordHash = _is.ColumnString(
      'passwordHash',
      this,
    );
    onboardingComplete = _is.ColumnBool(
      'onboardingComplete',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final PatientAccountUpdateTable updateTable;

  late final _is.ColumnString patientId;

  late final _is.ColumnString name;

  late final _is.ColumnString phone;

  late final _is.ColumnString email;

  late final _is.ColumnString abhaNumber;

  late final _is.ColumnString passwordHash;

  late final _is.ColumnBool onboardingComplete;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    name,
    phone,
    email,
    abhaNumber,
    passwordHash,
    onboardingComplete,
    createdAt,
    updatedAt,
  ];
}

class PatientAccountInclude extends _is.IncludeObject {
  PatientAccountInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PatientAccount.t;
}

class PatientAccountIncludeList extends _is.IncludeList {
  PatientAccountIncludeList._({
    _is.WhereExpressionBuilder<PatientAccountTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PatientAccount.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PatientAccount.t;
}

class PatientAccountRepository {
  const PatientAccountRepository._();

  /// Returns a list of [PatientAccount]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<PatientAccount>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientAccountTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientAccountTable>? orderBy,
    _is.OrderByListBuilder<PatientAccountTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PatientAccount>(
      where: where?.call(PatientAccount.t),
      orderBy: orderBy?.call(PatientAccount.t),
      orderByList: orderByList?.call(PatientAccount.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PatientAccount]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `PatientAccount.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<PatientAccount>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientAccountTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientAccountTable>? orderBy,
    _is.OrderByListBuilder<PatientAccountTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PatientAccount>(
      where: where?.call(PatientAccount.t),
      orderBy: orderBy?.call(PatientAccount.t),
      orderByList: orderByList?.call(PatientAccount.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PatientAccount] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<PatientAccount?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientAccountTable>? where,
    int? offset,
    _is.OrderByBuilder<PatientAccountTable>? orderBy,
    _is.OrderByListBuilder<PatientAccountTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PatientAccount>(
      where: where?.call(PatientAccount.t),
      orderBy: orderBy?.call(PatientAccount.t),
      orderByList: orderByList?.call(PatientAccount.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PatientAccount] by its [id] or null if no such row exists.
  Future<PatientAccount?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PatientAccount>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PatientAccount]s in the list and returns the inserted rows.
  ///
  /// The returned [PatientAccount]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientAccount>> insert(
    _is.DatabaseSession session,
    List<PatientAccount> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PatientAccount>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PatientAccount] and returns the inserted row.
  ///
  /// The returned [PatientAccount] will have its `id` field set.
  Future<PatientAccount> insertRow(
    _is.DatabaseSession session,
    PatientAccount row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PatientAccount>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PatientAccount]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [PatientAccount]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientAccount>> upsert(
    _is.DatabaseSession session,
    List<PatientAccount> rows, {
    required _is.ColumnSelections<PatientAccountTable> conflictColumns,
    _is.ColumnSelections<PatientAccountTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientAccountTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PatientAccount>(
      rows,
      conflictColumns: conflictColumns(PatientAccount.t),
      updateColumns: updateColumns?.call(PatientAccount.t),
      updateWhere: updateWhere?.call(PatientAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PatientAccount] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [PatientAccount] will have its `id` field set.
  Future<PatientAccount?> upsertRow(
    _is.DatabaseSession session,
    PatientAccount row, {
    required _is.ColumnSelections<PatientAccountTable> conflictColumns,
    _is.ColumnSelections<PatientAccountTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientAccountTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PatientAccount>(
      row,
      conflictColumns: conflictColumns(PatientAccount.t),
      updateColumns: updateColumns?.call(PatientAccount.t),
      updateWhere: updateWhere?.call(PatientAccount.t),
      transaction: transaction,
    );
  }

  /// Updates all [PatientAccount]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientAccount>> update(
    _is.DatabaseSession session,
    List<PatientAccount> rows, {
    _is.ColumnSelections<PatientAccountTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PatientAccount>(
      rows,
      columns: columns?.call(PatientAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PatientAccount]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PatientAccount> updateRow(
    _is.DatabaseSession session,
    PatientAccount row, {
    _is.ColumnSelections<PatientAccountTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PatientAccount>(
      row,
      columns: columns?.call(PatientAccount.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PatientAccount] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PatientAccount?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PatientAccountUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PatientAccount>(
      id,
      columnValues: columnValues(PatientAccount.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PatientAccount]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientAccount>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PatientAccountUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PatientAccountTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientAccountTable>? orderBy,
    _is.OrderByListBuilder<PatientAccountTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PatientAccount>(
      columnValues: columnValues(PatientAccount.t.updateTable),
      where: where(PatientAccount.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientAccount.t),
      orderByList: orderByList?.call(PatientAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PatientAccount]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientAccount>> delete(
    _is.DatabaseSession session,
    List<PatientAccount> rows, {
    _is.OrderByBuilder<PatientAccountTable>? orderBy,
    _is.OrderByListBuilder<PatientAccountTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PatientAccount>(
      rows,
      orderBy: orderBy?.call(PatientAccount.t),
      orderByList: orderByList?.call(PatientAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PatientAccount].
  Future<PatientAccount> deleteRow(
    _is.DatabaseSession session,
    PatientAccount row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PatientAccount>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientAccount>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientAccountTable> where,
    _is.OrderByBuilder<PatientAccountTable>? orderBy,
    _is.OrderByListBuilder<PatientAccountTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PatientAccount>(
      where: where(PatientAccount.t),
      orderBy: orderBy?.call(PatientAccount.t),
      orderByList: orderByList?.call(PatientAccount.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientAccountTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PatientAccount>(
      where: where?.call(PatientAccount.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PatientAccount] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientAccountTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PatientAccount>(
      where: where(PatientAccount.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
