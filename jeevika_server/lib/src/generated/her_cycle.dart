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

abstract class HerCycle
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HerCycle._({
    this.id,
    required this.cycleKey,
    required this.patientId,
    required this.startDate,
    this.endDate,
    this.cycleLengthDays,
    this.periodLengthDays,
    required this.flowIntensity,
    required this.crampsSeverity,
    this.notes,
    required this.createdAt,
  });

  factory HerCycle({
    int? id,
    required String cycleKey,
    required String patientId,
    required String startDate,
    String? endDate,
    int? cycleLengthDays,
    int? periodLengthDays,
    required String flowIntensity,
    required int crampsSeverity,
    String? notes,
    required DateTime createdAt,
  }) = _HerCycleImpl;

  factory HerCycle.fromJson(Map<String, dynamic> jsonSerialization) {
    return HerCycle(
      id: jsonSerialization['id'] as int?,
      cycleKey: jsonSerialization['cycleKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      startDate: jsonSerialization['startDate'] as String,
      endDate: jsonSerialization['endDate'] as String?,
      cycleLengthDays: jsonSerialization['cycleLengthDays'] as int?,
      periodLengthDays: jsonSerialization['periodLengthDays'] as int?,
      flowIntensity: jsonSerialization['flowIntensity'] as String,
      crampsSeverity: jsonSerialization['crampsSeverity'] as int,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = HerCycleTable();

  static const db = HerCycleRepository._();

  @override
  int? id;

  String cycleKey;

  String patientId;

  String startDate;

  String? endDate;

  int? cycleLengthDays;

  int? periodLengthDays;

  String flowIntensity;

  int crampsSeverity;

  String? notes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HerCycle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HerCycle copyWith({
    int? id,
    String? cycleKey,
    String? patientId,
    String? startDate,
    String? endDate,
    int? cycleLengthDays,
    int? periodLengthDays,
    String? flowIntensity,
    int? crampsSeverity,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HerCycle',
      if (id != null) 'id': id,
      'cycleKey': cycleKey,
      'patientId': patientId,
      'startDate': startDate,
      if (endDate != null) 'endDate': endDate,
      if (cycleLengthDays != null) 'cycleLengthDays': cycleLengthDays,
      if (periodLengthDays != null) 'periodLengthDays': periodLengthDays,
      'flowIntensity': flowIntensity,
      'crampsSeverity': crampsSeverity,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HerCycle',
      if (id != null) 'id': id,
      'cycleKey': cycleKey,
      'patientId': patientId,
      'startDate': startDate,
      if (endDate != null) 'endDate': endDate,
      if (cycleLengthDays != null) 'cycleLengthDays': cycleLengthDays,
      if (periodLengthDays != null) 'periodLengthDays': periodLengthDays,
      'flowIntensity': flowIntensity,
      'crampsSeverity': crampsSeverity,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  static HerCycleInclude include() {
    return HerCycleInclude._();
  }

  static HerCycleIncludeList includeList({
    _is.WhereExpressionBuilder<HerCycleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerCycleTable>? orderBy,
    _is.OrderByListBuilder<HerCycleTable>? orderByList,
    HerCycleInclude? include,
  }) {
    return HerCycleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerCycle.t),
      orderByList: orderByList?.call(HerCycle.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HerCycleImpl extends HerCycle {
  _HerCycleImpl({
    int? id,
    required String cycleKey,
    required String patientId,
    required String startDate,
    String? endDate,
    int? cycleLengthDays,
    int? periodLengthDays,
    required String flowIntensity,
    required int crampsSeverity,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cycleKey: cycleKey,
         patientId: patientId,
         startDate: startDate,
         endDate: endDate,
         cycleLengthDays: cycleLengthDays,
         periodLengthDays: periodLengthDays,
         flowIntensity: flowIntensity,
         crampsSeverity: crampsSeverity,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HerCycle]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HerCycle copyWith({
    Object? id = _Undefined,
    String? cycleKey,
    String? patientId,
    String? startDate,
    Object? endDate = _Undefined,
    Object? cycleLengthDays = _Undefined,
    Object? periodLengthDays = _Undefined,
    String? flowIntensity,
    int? crampsSeverity,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return HerCycle(
      id: id is int? ? id : this.id,
      cycleKey: cycleKey ?? this.cycleKey,
      patientId: patientId ?? this.patientId,
      startDate: startDate ?? this.startDate,
      endDate: endDate is String? ? endDate : this.endDate,
      cycleLengthDays: cycleLengthDays is int?
          ? cycleLengthDays
          : this.cycleLengthDays,
      periodLengthDays: periodLengthDays is int?
          ? periodLengthDays
          : this.periodLengthDays,
      flowIntensity: flowIntensity ?? this.flowIntensity,
      crampsSeverity: crampsSeverity ?? this.crampsSeverity,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class HerCycleUpdateTable extends _is.UpdateTable<HerCycleTable> {
  HerCycleUpdateTable(super.table);

  _is.ColumnValue<String, String> cycleKey(String value) => _is.ColumnValue(
    table.cycleKey,
    value,
  );

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> startDate(String value) => _is.ColumnValue(
    table.startDate,
    value,
  );

  _is.ColumnValue<String, String> endDate(String? value) => _is.ColumnValue(
    table.endDate,
    value,
  );

  _is.ColumnValue<int, int> cycleLengthDays(int? value) => _is.ColumnValue(
    table.cycleLengthDays,
    value,
  );

  _is.ColumnValue<int, int> periodLengthDays(int? value) => _is.ColumnValue(
    table.periodLengthDays,
    value,
  );

  _is.ColumnValue<String, String> flowIntensity(String value) =>
      _is.ColumnValue(
        table.flowIntensity,
        value,
      );

  _is.ColumnValue<int, int> crampsSeverity(int value) => _is.ColumnValue(
    table.crampsSeverity,
    value,
  );

  _is.ColumnValue<String, String> notes(String? value) => _is.ColumnValue(
    table.notes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class HerCycleTable extends _is.Table<int?> {
  HerCycleTable({super.tableRelation}) : super(tableName: 'her_cycle') {
    updateTable = HerCycleUpdateTable(this);
    cycleKey = _is.ColumnString(
      'cycleKey',
      this,
    );
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    startDate = _is.ColumnString(
      'startDate',
      this,
    );
    endDate = _is.ColumnString(
      'endDate',
      this,
    );
    cycleLengthDays = _is.ColumnInt(
      'cycleLengthDays',
      this,
    );
    periodLengthDays = _is.ColumnInt(
      'periodLengthDays',
      this,
    );
    flowIntensity = _is.ColumnString(
      'flowIntensity',
      this,
    );
    crampsSeverity = _is.ColumnInt(
      'crampsSeverity',
      this,
    );
    notes = _is.ColumnString(
      'notes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final HerCycleUpdateTable updateTable;

  late final _is.ColumnString cycleKey;

  late final _is.ColumnString patientId;

  late final _is.ColumnString startDate;

  late final _is.ColumnString endDate;

  late final _is.ColumnInt cycleLengthDays;

  late final _is.ColumnInt periodLengthDays;

  late final _is.ColumnString flowIntensity;

  late final _is.ColumnInt crampsSeverity;

  late final _is.ColumnString notes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    cycleKey,
    patientId,
    startDate,
    endDate,
    cycleLengthDays,
    periodLengthDays,
    flowIntensity,
    crampsSeverity,
    notes,
    createdAt,
  ];
}

class HerCycleInclude extends _is.IncludeObject {
  HerCycleInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HerCycle.t;
}

class HerCycleIncludeList extends _is.IncludeList {
  HerCycleIncludeList._({
    _is.WhereExpressionBuilder<HerCycleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HerCycle.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HerCycle.t;
}

class HerCycleRepository {
  const HerCycleRepository._();

  /// Returns a list of [HerCycle]s matching the given query parameters.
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
  Future<List<HerCycle>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerCycleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerCycleTable>? orderBy,
    _is.OrderByListBuilder<HerCycleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HerCycle>(
      where: where?.call(HerCycle.t),
      orderBy: orderBy?.call(HerCycle.t),
      orderByList: orderByList?.call(HerCycle.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HerCycle]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HerCycle.t`.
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
  _ida.Stream<List<HerCycle>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerCycleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerCycleTable>? orderBy,
    _is.OrderByListBuilder<HerCycleTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HerCycle>(
      where: where?.call(HerCycle.t),
      orderBy: orderBy?.call(HerCycle.t),
      orderByList: orderByList?.call(HerCycle.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HerCycle] matching the given query parameters.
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
  Future<HerCycle?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerCycleTable>? where,
    int? offset,
    _is.OrderByBuilder<HerCycleTable>? orderBy,
    _is.OrderByListBuilder<HerCycleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HerCycle>(
      where: where?.call(HerCycle.t),
      orderBy: orderBy?.call(HerCycle.t),
      orderByList: orderByList?.call(HerCycle.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HerCycle] by its [id] or null if no such row exists.
  Future<HerCycle?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HerCycle>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HerCycle]s in the list and returns the inserted rows.
  ///
  /// The returned [HerCycle]s will have their `id` fields set.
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
  Future<List<HerCycle>> insert(
    _is.DatabaseSession session,
    List<HerCycle> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HerCycle>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HerCycle] and returns the inserted row.
  ///
  /// The returned [HerCycle] will have its `id` field set.
  Future<HerCycle> insertRow(
    _is.DatabaseSession session,
    HerCycle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HerCycle>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HerCycle]s in the list and returns the resulting rows.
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
  /// The returned [HerCycle]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerCycle>> upsert(
    _is.DatabaseSession session,
    List<HerCycle> rows, {
    required _is.ColumnSelections<HerCycleTable> conflictColumns,
    _is.ColumnSelections<HerCycleTable>? updateColumns,
    _is.WhereExpressionBuilder<HerCycleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HerCycle>(
      rows,
      conflictColumns: conflictColumns(HerCycle.t),
      updateColumns: updateColumns?.call(HerCycle.t),
      updateWhere: updateWhere?.call(HerCycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HerCycle] and returns the resulting row.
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
  /// The returned [HerCycle] will have its `id` field set.
  Future<HerCycle?> upsertRow(
    _is.DatabaseSession session,
    HerCycle row, {
    required _is.ColumnSelections<HerCycleTable> conflictColumns,
    _is.ColumnSelections<HerCycleTable>? updateColumns,
    _is.WhereExpressionBuilder<HerCycleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HerCycle>(
      row,
      conflictColumns: conflictColumns(HerCycle.t),
      updateColumns: updateColumns?.call(HerCycle.t),
      updateWhere: updateWhere?.call(HerCycle.t),
      transaction: transaction,
    );
  }

  /// Updates all [HerCycle]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerCycle>> update(
    _is.DatabaseSession session,
    List<HerCycle> rows, {
    _is.ColumnSelections<HerCycleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HerCycle>(
      rows,
      columns: columns?.call(HerCycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HerCycle]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HerCycle> updateRow(
    _is.DatabaseSession session,
    HerCycle row, {
    _is.ColumnSelections<HerCycleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HerCycle>(
      row,
      columns: columns?.call(HerCycle.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HerCycle] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HerCycle?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HerCycleUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HerCycle>(
      id,
      columnValues: columnValues(HerCycle.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HerCycle]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerCycle>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HerCycleUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HerCycleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerCycleTable>? orderBy,
    _is.OrderByListBuilder<HerCycleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HerCycle>(
      columnValues: columnValues(HerCycle.t.updateTable),
      where: where(HerCycle.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerCycle.t),
      orderByList: orderByList?.call(HerCycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HerCycle]s in the list and returns the deleted rows.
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
  Future<List<HerCycle>> delete(
    _is.DatabaseSession session,
    List<HerCycle> rows, {
    _is.OrderByBuilder<HerCycleTable>? orderBy,
    _is.OrderByListBuilder<HerCycleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HerCycle>(
      rows,
      orderBy: orderBy?.call(HerCycle.t),
      orderByList: orderByList?.call(HerCycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HerCycle].
  Future<HerCycle> deleteRow(
    _is.DatabaseSession session,
    HerCycle row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HerCycle>(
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
  Future<List<HerCycle>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerCycleTable> where,
    _is.OrderByBuilder<HerCycleTable>? orderBy,
    _is.OrderByListBuilder<HerCycleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HerCycle>(
      where: where(HerCycle.t),
      orderBy: orderBy?.call(HerCycle.t),
      orderByList: orderByList?.call(HerCycle.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerCycleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HerCycle>(
      where: where?.call(HerCycle.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HerCycle] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerCycleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HerCycle>(
      where: where(HerCycle.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
