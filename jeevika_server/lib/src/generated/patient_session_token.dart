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

abstract class PatientSessionToken
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PatientSessionToken._({
    this.id,
    required this.tokenHash,
    required this.patientId,
    required this.expiresAt,
    required this.createdAt,
  });

  factory PatientSessionToken({
    int? id,
    required String tokenHash,
    required String patientId,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) = _PatientSessionTokenImpl;

  factory PatientSessionToken.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientSessionToken(
      id: jsonSerialization['id'] as int?,
      tokenHash: jsonSerialization['tokenHash'] as String,
      patientId: jsonSerialization['patientId'] as String,
      expiresAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = PatientSessionTokenTable();

  static const db = PatientSessionTokenRepository._();

  @override
  int? id;

  String tokenHash;

  String patientId;

  DateTime expiresAt;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PatientSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PatientSessionToken copyWith({
    int? id,
    String? tokenHash,
    String? patientId,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientSessionToken',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'patientId': patientId,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientSessionToken',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'patientId': patientId,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  static PatientSessionTokenInclude include() {
    return PatientSessionTokenInclude._();
  }

  static PatientSessionTokenIncludeList includeList({
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<PatientSessionTokenTable>? orderByList,
    PatientSessionTokenInclude? include,
  }) {
    return PatientSessionTokenIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientSessionToken.t),
      orderByList: orderByList?.call(PatientSessionToken.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientSessionTokenImpl extends PatientSessionToken {
  _PatientSessionTokenImpl({
    int? id,
    required String tokenHash,
    required String patientId,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         tokenHash: tokenHash,
         patientId: patientId,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PatientSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PatientSessionToken copyWith({
    Object? id = _Undefined,
    String? tokenHash,
    String? patientId,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return PatientSessionToken(
      id: id is int? ? id : this.id,
      tokenHash: tokenHash ?? this.tokenHash,
      patientId: patientId ?? this.patientId,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class PatientSessionTokenUpdateTable
    extends _is.UpdateTable<PatientSessionTokenTable> {
  PatientSessionTokenUpdateTable(super.table);

  _is.ColumnValue<String, String> tokenHash(String value) => _is.ColumnValue(
    table.tokenHash,
    value,
  );

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> expiresAt(DateTime value) =>
      _is.ColumnValue(
        table.expiresAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class PatientSessionTokenTable extends _is.Table<int?> {
  PatientSessionTokenTable({super.tableRelation})
    : super(tableName: 'patient_session_token') {
    updateTable = PatientSessionTokenUpdateTable(this);
    tokenHash = _is.ColumnString(
      'tokenHash',
      this,
    );
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    expiresAt = _is.ColumnDateTime(
      'expiresAt',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final PatientSessionTokenUpdateTable updateTable;

  late final _is.ColumnString tokenHash;

  late final _is.ColumnString patientId;

  late final _is.ColumnDateTime expiresAt;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    tokenHash,
    patientId,
    expiresAt,
    createdAt,
  ];
}

class PatientSessionTokenInclude extends _is.IncludeObject {
  PatientSessionTokenInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PatientSessionToken.t;
}

class PatientSessionTokenIncludeList extends _is.IncludeList {
  PatientSessionTokenIncludeList._({
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PatientSessionToken.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PatientSessionToken.t;
}

class PatientSessionTokenRepository {
  const PatientSessionTokenRepository._();

  /// Returns a list of [PatientSessionToken]s matching the given query parameters.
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
  Future<List<PatientSessionToken>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<PatientSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PatientSessionToken>(
      where: where?.call(PatientSessionToken.t),
      orderBy: orderBy?.call(PatientSessionToken.t),
      orderByList: orderByList?.call(PatientSessionToken.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PatientSessionToken]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PatientSessionToken.t`.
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
  _ida.Stream<List<PatientSessionToken>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<PatientSessionTokenTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PatientSessionToken>(
      where: where?.call(PatientSessionToken.t),
      orderBy: orderBy?.call(PatientSessionToken.t),
      orderByList: orderByList?.call(PatientSessionToken.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PatientSessionToken] matching the given query parameters.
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
  Future<PatientSessionToken?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? where,
    int? offset,
    _is.OrderByBuilder<PatientSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<PatientSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PatientSessionToken>(
      where: where?.call(PatientSessionToken.t),
      orderBy: orderBy?.call(PatientSessionToken.t),
      orderByList: orderByList?.call(PatientSessionToken.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PatientSessionToken] by its [id] or null if no such row exists.
  Future<PatientSessionToken?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PatientSessionToken>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PatientSessionToken]s in the list and returns the inserted rows.
  ///
  /// The returned [PatientSessionToken]s will have their `id` fields set.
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
  Future<List<PatientSessionToken>> insert(
    _is.DatabaseSession session,
    List<PatientSessionToken> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PatientSessionToken>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PatientSessionToken] and returns the inserted row.
  ///
  /// The returned [PatientSessionToken] will have its `id` field set.
  Future<PatientSessionToken> insertRow(
    _is.DatabaseSession session,
    PatientSessionToken row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PatientSessionToken>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PatientSessionToken]s in the list and returns the resulting rows.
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
  /// The returned [PatientSessionToken]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientSessionToken>> upsert(
    _is.DatabaseSession session,
    List<PatientSessionToken> rows, {
    required _is.ColumnSelections<PatientSessionTokenTable> conflictColumns,
    _is.ColumnSelections<PatientSessionTokenTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PatientSessionToken>(
      rows,
      conflictColumns: conflictColumns(PatientSessionToken.t),
      updateColumns: updateColumns?.call(PatientSessionToken.t),
      updateWhere: updateWhere?.call(PatientSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PatientSessionToken] and returns the resulting row.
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
  /// The returned [PatientSessionToken] will have its `id` field set.
  Future<PatientSessionToken?> upsertRow(
    _is.DatabaseSession session,
    PatientSessionToken row, {
    required _is.ColumnSelections<PatientSessionTokenTable> conflictColumns,
    _is.ColumnSelections<PatientSessionTokenTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PatientSessionToken>(
      row,
      conflictColumns: conflictColumns(PatientSessionToken.t),
      updateColumns: updateColumns?.call(PatientSessionToken.t),
      updateWhere: updateWhere?.call(PatientSessionToken.t),
      transaction: transaction,
    );
  }

  /// Updates all [PatientSessionToken]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientSessionToken>> update(
    _is.DatabaseSession session,
    List<PatientSessionToken> rows, {
    _is.ColumnSelections<PatientSessionTokenTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PatientSessionToken>(
      rows,
      columns: columns?.call(PatientSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PatientSessionToken]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PatientSessionToken> updateRow(
    _is.DatabaseSession session,
    PatientSessionToken row, {
    _is.ColumnSelections<PatientSessionTokenTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PatientSessionToken>(
      row,
      columns: columns?.call(PatientSessionToken.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PatientSessionToken] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PatientSessionToken?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PatientSessionTokenUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PatientSessionToken>(
      id,
      columnValues: columnValues(PatientSessionToken.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PatientSessionToken]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientSessionToken>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PatientSessionTokenUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<PatientSessionTokenTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<PatientSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PatientSessionToken>(
      columnValues: columnValues(PatientSessionToken.t.updateTable),
      where: where(PatientSessionToken.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientSessionToken.t),
      orderByList: orderByList?.call(PatientSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PatientSessionToken]s in the list and returns the deleted rows.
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
  Future<List<PatientSessionToken>> delete(
    _is.DatabaseSession session,
    List<PatientSessionToken> rows, {
    _is.OrderByBuilder<PatientSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<PatientSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PatientSessionToken>(
      rows,
      orderBy: orderBy?.call(PatientSessionToken.t),
      orderByList: orderByList?.call(PatientSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PatientSessionToken].
  Future<PatientSessionToken> deleteRow(
    _is.DatabaseSession session,
    PatientSessionToken row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PatientSessionToken>(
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
  Future<List<PatientSessionToken>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientSessionTokenTable> where,
    _is.OrderByBuilder<PatientSessionTokenTable>? orderBy,
    _is.OrderByListBuilder<PatientSessionTokenTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PatientSessionToken>(
      where: where(PatientSessionToken.t),
      orderBy: orderBy?.call(PatientSessionToken.t),
      orderByList: orderByList?.call(PatientSessionToken.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientSessionTokenTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PatientSessionToken>(
      where: where?.call(PatientSessionToken.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PatientSessionToken] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientSessionTokenTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PatientSessionToken>(
      where: where(PatientSessionToken.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
