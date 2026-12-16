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

abstract class HerSymptom
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HerSymptom._({
    this.id,
    required this.symptomKey,
    required this.patientId,
    required this.date,
    required this.symptomType,
    required this.severity,
    this.notes,
    required this.flagged,
    this.flagReason,
    required this.createdAt,
  });

  factory HerSymptom({
    int? id,
    required String symptomKey,
    required String patientId,
    required String date,
    required String symptomType,
    required int severity,
    String? notes,
    required bool flagged,
    String? flagReason,
    required DateTime createdAt,
  }) = _HerSymptomImpl;

  factory HerSymptom.fromJson(Map<String, dynamic> jsonSerialization) {
    return HerSymptom(
      id: jsonSerialization['id'] as int?,
      symptomKey: jsonSerialization['symptomKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      date: jsonSerialization['date'] as String,
      symptomType: jsonSerialization['symptomType'] as String,
      severity: jsonSerialization['severity'] as int,
      notes: jsonSerialization['notes'] as String?,
      flagged: _is.BoolJsonExtension.fromJson(jsonSerialization['flagged']),
      flagReason: jsonSerialization['flagReason'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = HerSymptomTable();

  static const db = HerSymptomRepository._();

  @override
  int? id;

  String symptomKey;

  String patientId;

  String date;

  String symptomType;

  int severity;

  String? notes;

  bool flagged;

  String? flagReason;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HerSymptom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HerSymptom copyWith({
    int? id,
    String? symptomKey,
    String? patientId,
    String? date,
    String? symptomType,
    int? severity,
    String? notes,
    bool? flagged,
    String? flagReason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HerSymptom',
      if (id != null) 'id': id,
      'symptomKey': symptomKey,
      'patientId': patientId,
      'date': date,
      'symptomType': symptomType,
      'severity': severity,
      if (notes != null) 'notes': notes,
      'flagged': flagged,
      if (flagReason != null) 'flagReason': flagReason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HerSymptom',
      if (id != null) 'id': id,
      'symptomKey': symptomKey,
      'patientId': patientId,
      'date': date,
      'symptomType': symptomType,
      'severity': severity,
      if (notes != null) 'notes': notes,
      'flagged': flagged,
      if (flagReason != null) 'flagReason': flagReason,
      'createdAt': createdAt.toJson(),
    };
  }

  static HerSymptomInclude include() {
    return HerSymptomInclude._();
  }

  static HerSymptomIncludeList includeList({
    _is.WhereExpressionBuilder<HerSymptomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerSymptomTable>? orderBy,
    _is.OrderByListBuilder<HerSymptomTable>? orderByList,
    HerSymptomInclude? include,
  }) {
    return HerSymptomIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerSymptom.t),
      orderByList: orderByList?.call(HerSymptom.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HerSymptomImpl extends HerSymptom {
  _HerSymptomImpl({
    int? id,
    required String symptomKey,
    required String patientId,
    required String date,
    required String symptomType,
    required int severity,
    String? notes,
    required bool flagged,
    String? flagReason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         symptomKey: symptomKey,
         patientId: patientId,
         date: date,
         symptomType: symptomType,
         severity: severity,
         notes: notes,
         flagged: flagged,
         flagReason: flagReason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HerSymptom]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HerSymptom copyWith({
    Object? id = _Undefined,
    String? symptomKey,
    String? patientId,
    String? date,
    String? symptomType,
    int? severity,
    Object? notes = _Undefined,
    bool? flagged,
    Object? flagReason = _Undefined,
    DateTime? createdAt,
  }) {
    return HerSymptom(
      id: id is int? ? id : this.id,
      symptomKey: symptomKey ?? this.symptomKey,
      patientId: patientId ?? this.patientId,
      date: date ?? this.date,
      symptomType: symptomType ?? this.symptomType,
      severity: severity ?? this.severity,
      notes: notes is String? ? notes : this.notes,
      flagged: flagged ?? this.flagged,
      flagReason: flagReason is String? ? flagReason : this.flagReason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class HerSymptomUpdateTable extends _is.UpdateTable<HerSymptomTable> {
  HerSymptomUpdateTable(super.table);

  _is.ColumnValue<String, String> symptomKey(String value) => _is.ColumnValue(
    table.symptomKey,
    value,
  );

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> date(String value) => _is.ColumnValue(
    table.date,
    value,
  );

  _is.ColumnValue<String, String> symptomType(String value) => _is.ColumnValue(
    table.symptomType,
    value,
  );

  _is.ColumnValue<int, int> severity(int value) => _is.ColumnValue(
    table.severity,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<bool, bool> flagged(bool value) => _is.ColumnValue(
    table.flagged,
    value,
  );

  _is.ColumnValue<String, String> flagReason(String? value) => _is.ColumnValue(
    table.flagReason,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class HerSymptomTable extends _is.Table<int?> {
  HerSymptomTable({super.tableRelation}) : super(tableName: 'her_symptom') {
    updateTable = HerSymptomUpdateTable(this);
    symptomKey = _is.ColumnString(
      'symptomKey',
      this,
    );
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    date = _is.ColumnString(
      'date',
      this,
    );
    symptomType = _is.ColumnString(
      'symptomType',
      this,
    );
    severity = _is.ColumnInt(
      'severity',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    flagged = _is.ColumnBool(
      'flagged',
      this,
    );
    flagReason = _is.ColumnString(
      'flagReason',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final HerSymptomUpdateTable updateTable;

  late final _is.ColumnString symptomKey;

  late final _is.ColumnString patientId;

  late final _is.ColumnString date;

  late final _is.ColumnString symptomType;

  late final _is.ColumnInt severity;

  late final _is.ColumnString notes;

  late final _is.ColumnBool flagged;

  late final _is.ColumnString flagReason;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    symptomKey,
    patientId,
    date,
    symptomType,
    severity,
    notes,
    flagged,
    flagReason,
    createdAt,
  ];
}

class HerSymptomInclude extends _is.IncludeObject {
  HerSymptomInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HerSymptom.t;
}

class HerSymptomIncludeList extends _is.IncludeList {
  HerSymptomIncludeList._({
    _is.WhereExpressionBuilder<HerSymptomTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HerSymptom.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HerSymptom.t;
}

class HerSymptomRepository {
  const HerSymptomRepository._();

  /// Returns a list of [HerSymptom]s matching the given query parameters.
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
  Future<List<HerSymptom>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerSymptomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerSymptomTable>? orderBy,
    _is.OrderByListBuilder<HerSymptomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HerSymptom>(
      where: where?.call(HerSymptom.t),
      orderBy: orderBy?.call(HerSymptom.t),
      orderByList: orderByList?.call(HerSymptom.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HerSymptom]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HerSymptom.t`.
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
  _ida.Stream<List<HerSymptom>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerSymptomTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerSymptomTable>? orderBy,
    _is.OrderByListBuilder<HerSymptomTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HerSymptom>(
      where: where?.call(HerSymptom.t),
      orderBy: orderBy?.call(HerSymptom.t),
      orderByList: orderByList?.call(HerSymptom.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HerSymptom] matching the given query parameters.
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
  Future<HerSymptom?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerSymptomTable>? where,
    int? offset,
    _is.OrderByBuilder<HerSymptomTable>? orderBy,
    _is.OrderByListBuilder<HerSymptomTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HerSymptom>(
      where: where?.call(HerSymptom.t),
      orderBy: orderBy?.call(HerSymptom.t),
      orderByList: orderByList?.call(HerSymptom.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HerSymptom] by its [id] or null if no such row exists.
  Future<HerSymptom?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HerSymptom>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HerSymptom]s in the list and returns the inserted rows.
  ///
  /// The returned [HerSymptom]s will have their `id` fields set.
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
  Future<List<HerSymptom>> insert(
    _is.DatabaseSession session,
    List<HerSymptom> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HerSymptom>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HerSymptom] and returns the inserted row.
  ///
  /// The returned [HerSymptom] will have its `id` field set.
  Future<HerSymptom> insertRow(
    _is.DatabaseSession session,
    HerSymptom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HerSymptom>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HerSymptom]s in the list and returns the resulting rows.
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
  /// The returned [HerSymptom]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerSymptom>> upsert(
    _is.DatabaseSession session,
    List<HerSymptom> rows, {
    required _is.ColumnSelections<HerSymptomTable> conflictColumns,
    _is.ColumnSelections<HerSymptomTable>? updateColumns,
    _is.WhereExpressionBuilder<HerSymptomTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HerSymptom>(
      rows,
      conflictColumns: conflictColumns(HerSymptom.t),
      updateColumns: updateColumns?.call(HerSymptom.t),
      updateWhere: updateWhere?.call(HerSymptom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HerSymptom] and returns the resulting row.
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
  /// The returned [HerSymptom] will have its `id` field set.
  Future<HerSymptom?> upsertRow(
    _is.DatabaseSession session,
    HerSymptom row, {
    required _is.ColumnSelections<HerSymptomTable> conflictColumns,
    _is.ColumnSelections<HerSymptomTable>? updateColumns,
    _is.WhereExpressionBuilder<HerSymptomTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HerSymptom>(
      row,
      conflictColumns: conflictColumns(HerSymptom.t),
      updateColumns: updateColumns?.call(HerSymptom.t),
      updateWhere: updateWhere?.call(HerSymptom.t),
      transaction: transaction,
    );
  }

  /// Updates all [HerSymptom]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerSymptom>> update(
    _is.DatabaseSession session,
    List<HerSymptom> rows, {
    _is.ColumnSelections<HerSymptomTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HerSymptom>(
      rows,
      columns: columns?.call(HerSymptom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HerSymptom]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HerSymptom> updateRow(
    _is.DatabaseSession session,
    HerSymptom row, {
    _is.ColumnSelections<HerSymptomTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HerSymptom>(
      row,
      columns: columns?.call(HerSymptom.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HerSymptom] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HerSymptom?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HerSymptomUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HerSymptom>(
      id,
      columnValues: columnValues(HerSymptom.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HerSymptom]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerSymptom>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HerSymptomUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HerSymptomTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerSymptomTable>? orderBy,
    _is.OrderByListBuilder<HerSymptomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HerSymptom>(
      columnValues: columnValues(HerSymptom.t.updateTable),
      where: where(HerSymptom.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerSymptom.t),
      orderByList: orderByList?.call(HerSymptom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HerSymptom]s in the list and returns the deleted rows.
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
  Future<List<HerSymptom>> delete(
    _is.DatabaseSession session,
    List<HerSymptom> rows, {
    _is.OrderByBuilder<HerSymptomTable>? orderBy,
    _is.OrderByListBuilder<HerSymptomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HerSymptom>(
      rows,
      orderBy: orderBy?.call(HerSymptom.t),
      orderByList: orderByList?.call(HerSymptom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HerSymptom].
  Future<HerSymptom> deleteRow(
    _is.DatabaseSession session,
    HerSymptom row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HerSymptom>(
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
  Future<List<HerSymptom>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerSymptomTable> where,
    _is.OrderByBuilder<HerSymptomTable>? orderBy,
    _is.OrderByListBuilder<HerSymptomTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HerSymptom>(
      where: where(HerSymptom.t),
      orderBy: orderBy?.call(HerSymptom.t),
      orderByList: orderByList?.call(HerSymptom.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerSymptomTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HerSymptom>(
      where: where?.call(HerSymptom.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HerSymptom] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerSymptomTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HerSymptom>(
      where: where(HerSymptom.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
