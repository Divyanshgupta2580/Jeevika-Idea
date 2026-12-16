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
import 'package:jeevika_server/src/generated/protocol.dart' as _iucxlajg;
import 'package:serverpod/serverpod.dart' as _is;

abstract class HerDoctorSummary
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HerDoctorSummary._({
    this.id,
    required this.summaryKey,
    required this.patientId,
    required this.generatedAt,
    required this.status,
    required this.periodSummary,
    required this.cycleRegularity,
    required this.redFlags,
    required this.clinicalNotes,
  });

  factory HerDoctorSummary({
    int? id,
    required String summaryKey,
    required String patientId,
    required String generatedAt,
    required String status,
    required String periodSummary,
    required String cycleRegularity,
    required List<String> redFlags,
    required String clinicalNotes,
  }) = _HerDoctorSummaryImpl;

  factory HerDoctorSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return HerDoctorSummary(
      id: jsonSerialization['id'] as int?,
      summaryKey: jsonSerialization['summaryKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      generatedAt: jsonSerialization['generatedAt'] as String,
      status: jsonSerialization['status'] as String,
      periodSummary: jsonSerialization['periodSummary'] as String,
      cycleRegularity: jsonSerialization['cycleRegularity'] as String,
      redFlags: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['redFlags'],
      ),
      clinicalNotes: jsonSerialization['clinicalNotes'] as String,
    );
  }

  static final t = HerDoctorSummaryTable();

  static const db = HerDoctorSummaryRepository._();

  @override
  int? id;

  String summaryKey;

  String patientId;

  String generatedAt;

  String status;

  String periodSummary;

  String cycleRegularity;

  List<String> redFlags;

  String clinicalNotes;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HerDoctorSummary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HerDoctorSummary copyWith({
    int? id,
    String? summaryKey,
    String? patientId,
    String? generatedAt,
    String? status,
    String? periodSummary,
    String? cycleRegularity,
    List<String>? redFlags,
    String? clinicalNotes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HerDoctorSummary',
      if (id != null) 'id': id,
      'summaryKey': summaryKey,
      'patientId': patientId,
      'generatedAt': generatedAt,
      'status': status,
      'periodSummary': periodSummary,
      'cycleRegularity': cycleRegularity,
      'redFlags': redFlags.toJson(),
      'clinicalNotes': clinicalNotes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HerDoctorSummary',
      if (id != null) 'id': id,
      'summaryKey': summaryKey,
      'patientId': patientId,
      'generatedAt': generatedAt,
      'status': status,
      'periodSummary': periodSummary,
      'cycleRegularity': cycleRegularity,
      'redFlags': redFlags.toJson(),
      'clinicalNotes': clinicalNotes,
    };
  }

  static HerDoctorSummaryInclude include() {
    return HerDoctorSummaryInclude._();
  }

  static HerDoctorSummaryIncludeList includeList({
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerDoctorSummaryTable>? orderBy,
    _is.OrderByListBuilder<HerDoctorSummaryTable>? orderByList,
    HerDoctorSummaryInclude? include,
  }) {
    return HerDoctorSummaryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerDoctorSummary.t),
      orderByList: orderByList?.call(HerDoctorSummary.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HerDoctorSummaryImpl extends HerDoctorSummary {
  _HerDoctorSummaryImpl({
    int? id,
    required String summaryKey,
    required String patientId,
    required String generatedAt,
    required String status,
    required String periodSummary,
    required String cycleRegularity,
    required List<String> redFlags,
    required String clinicalNotes,
  }) : super._(
         id: id,
         summaryKey: summaryKey,
         patientId: patientId,
         generatedAt: generatedAt,
         status: status,
         periodSummary: periodSummary,
         cycleRegularity: cycleRegularity,
         redFlags: redFlags,
         clinicalNotes: clinicalNotes,
       );

  /// Returns a shallow copy of this [HerDoctorSummary]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HerDoctorSummary copyWith({
    Object? id = _Undefined,
    String? summaryKey,
    String? patientId,
    String? generatedAt,
    String? status,
    String? periodSummary,
    String? cycleRegularity,
    List<String>? redFlags,
    String? clinicalNotes,
  }) {
    return HerDoctorSummary(
      id: id is int? ? id : this.id,
      summaryKey: summaryKey ?? this.summaryKey,
      patientId: patientId ?? this.patientId,
      generatedAt: generatedAt ?? this.generatedAt,
      status: status ?? this.status,
      periodSummary: periodSummary ?? this.periodSummary,
      cycleRegularity: cycleRegularity ?? this.cycleRegularity,
      redFlags: redFlags ?? this.redFlags.map((e0) => e0).toList(),
      clinicalNotes: clinicalNotes ?? this.clinicalNotes,
    );
  }
}

class HerDoctorSummaryUpdateTable
    extends _is.UpdateTable<HerDoctorSummaryTable> {
  HerDoctorSummaryUpdateTable(super.table);

  _is.ColumnValue<String, String> summaryKey(String value) => _is.ColumnValue(
    table.summaryKey,
    value,
  );

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> generatedAt(String value) => _is.ColumnValue(
    table.generatedAt,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<String, String> periodSummary(String value) =>
      _is.ColumnValue(
        table.periodSummary,
        value,
      );

  _is.ColumnValue<String, String> cycleRegularity(String value) =>
      _is.ColumnValue(
        table.cycleRegularity,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> redFlags(List<String> value) =>
      _is.ColumnValue(
        table.redFlags,
        value,
      );

  _is.ColumnValue<String, String> clinicalNotes(String value) =>
      _is.ColumnValue(
        table.clinicalNotes,
        value,
      );
}

class HerDoctorSummaryTable extends _is.Table<int?> {
  HerDoctorSummaryTable({super.tableRelation})
    : super(tableName: 'her_doctor_summary') {
    updateTable = HerDoctorSummaryUpdateTable(this);
    summaryKey = _is.ColumnString(
      'summaryKey',
      this,
    );
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    generatedAt = _is.ColumnString(
      'generatedAt',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    periodSummary = _is.ColumnString(
      'periodSummary',
      this,
    );
    cycleRegularity = _is.ColumnString(
      'cycleRegularity',
      this,
    );
    redFlags = _is.ColumnSerializable<List<String>>(
      'redFlags',
      this,
    );
    clinicalNotes = _is.ColumnString(
      'clinicalNotes',
      this,
    );
  }

  late final HerDoctorSummaryUpdateTable updateTable;

  late final _is.ColumnString summaryKey;

  late final _is.ColumnString patientId;

  late final _is.ColumnString generatedAt;

  late final _is.ColumnString status;

  late final _is.ColumnString periodSummary;

  late final _is.ColumnString cycleRegularity;

  late final _is.ColumnSerializable<List<String>> redFlags;

  late final _is.ColumnString clinicalNotes;

  @override
  List<_is.Column> get columns => [
    id,
    summaryKey,
    patientId,
    generatedAt,
    status,
    periodSummary,
    cycleRegularity,
    redFlags,
    clinicalNotes,
  ];
}

class HerDoctorSummaryInclude extends _is.IncludeObject {
  HerDoctorSummaryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HerDoctorSummary.t;
}

class HerDoctorSummaryIncludeList extends _is.IncludeList {
  HerDoctorSummaryIncludeList._({
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HerDoctorSummary.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HerDoctorSummary.t;
}

class HerDoctorSummaryRepository {
  const HerDoctorSummaryRepository._();

  /// Returns a list of [HerDoctorSummary]s matching the given query parameters.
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
  Future<List<HerDoctorSummary>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerDoctorSummaryTable>? orderBy,
    _is.OrderByListBuilder<HerDoctorSummaryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HerDoctorSummary>(
      where: where?.call(HerDoctorSummary.t),
      orderBy: orderBy?.call(HerDoctorSummary.t),
      orderByList: orderByList?.call(HerDoctorSummary.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HerDoctorSummary]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HerDoctorSummary.t`.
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
  _ida.Stream<List<HerDoctorSummary>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerDoctorSummaryTable>? orderBy,
    _is.OrderByListBuilder<HerDoctorSummaryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HerDoctorSummary>(
      where: where?.call(HerDoctorSummary.t),
      orderBy: orderBy?.call(HerDoctorSummary.t),
      orderByList: orderByList?.call(HerDoctorSummary.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HerDoctorSummary] matching the given query parameters.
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
  Future<HerDoctorSummary?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? where,
    int? offset,
    _is.OrderByBuilder<HerDoctorSummaryTable>? orderBy,
    _is.OrderByListBuilder<HerDoctorSummaryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HerDoctorSummary>(
      where: where?.call(HerDoctorSummary.t),
      orderBy: orderBy?.call(HerDoctorSummary.t),
      orderByList: orderByList?.call(HerDoctorSummary.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HerDoctorSummary] by its [id] or null if no such row exists.
  Future<HerDoctorSummary?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HerDoctorSummary>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HerDoctorSummary]s in the list and returns the inserted rows.
  ///
  /// The returned [HerDoctorSummary]s will have their `id` fields set.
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
  Future<List<HerDoctorSummary>> insert(
    _is.DatabaseSession session,
    List<HerDoctorSummary> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HerDoctorSummary>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HerDoctorSummary] and returns the inserted row.
  ///
  /// The returned [HerDoctorSummary] will have its `id` field set.
  Future<HerDoctorSummary> insertRow(
    _is.DatabaseSession session,
    HerDoctorSummary row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HerDoctorSummary>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HerDoctorSummary]s in the list and returns the resulting rows.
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
  /// The returned [HerDoctorSummary]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerDoctorSummary>> upsert(
    _is.DatabaseSession session,
    List<HerDoctorSummary> rows, {
    required _is.ColumnSelections<HerDoctorSummaryTable> conflictColumns,
    _is.ColumnSelections<HerDoctorSummaryTable>? updateColumns,
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HerDoctorSummary>(
      rows,
      conflictColumns: conflictColumns(HerDoctorSummary.t),
      updateColumns: updateColumns?.call(HerDoctorSummary.t),
      updateWhere: updateWhere?.call(HerDoctorSummary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HerDoctorSummary] and returns the resulting row.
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
  /// The returned [HerDoctorSummary] will have its `id` field set.
  Future<HerDoctorSummary?> upsertRow(
    _is.DatabaseSession session,
    HerDoctorSummary row, {
    required _is.ColumnSelections<HerDoctorSummaryTable> conflictColumns,
    _is.ColumnSelections<HerDoctorSummaryTable>? updateColumns,
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HerDoctorSummary>(
      row,
      conflictColumns: conflictColumns(HerDoctorSummary.t),
      updateColumns: updateColumns?.call(HerDoctorSummary.t),
      updateWhere: updateWhere?.call(HerDoctorSummary.t),
      transaction: transaction,
    );
  }

  /// Updates all [HerDoctorSummary]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerDoctorSummary>> update(
    _is.DatabaseSession session,
    List<HerDoctorSummary> rows, {
    _is.ColumnSelections<HerDoctorSummaryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HerDoctorSummary>(
      rows,
      columns: columns?.call(HerDoctorSummary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HerDoctorSummary]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HerDoctorSummary> updateRow(
    _is.DatabaseSession session,
    HerDoctorSummary row, {
    _is.ColumnSelections<HerDoctorSummaryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HerDoctorSummary>(
      row,
      columns: columns?.call(HerDoctorSummary.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HerDoctorSummary] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HerDoctorSummary?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HerDoctorSummaryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HerDoctorSummary>(
      id,
      columnValues: columnValues(HerDoctorSummary.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HerDoctorSummary]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerDoctorSummary>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HerDoctorSummaryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<HerDoctorSummaryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerDoctorSummaryTable>? orderBy,
    _is.OrderByListBuilder<HerDoctorSummaryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HerDoctorSummary>(
      columnValues: columnValues(HerDoctorSummary.t.updateTable),
      where: where(HerDoctorSummary.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerDoctorSummary.t),
      orderByList: orderByList?.call(HerDoctorSummary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HerDoctorSummary]s in the list and returns the deleted rows.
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
  Future<List<HerDoctorSummary>> delete(
    _is.DatabaseSession session,
    List<HerDoctorSummary> rows, {
    _is.OrderByBuilder<HerDoctorSummaryTable>? orderBy,
    _is.OrderByListBuilder<HerDoctorSummaryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HerDoctorSummary>(
      rows,
      orderBy: orderBy?.call(HerDoctorSummary.t),
      orderByList: orderByList?.call(HerDoctorSummary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HerDoctorSummary].
  Future<HerDoctorSummary> deleteRow(
    _is.DatabaseSession session,
    HerDoctorSummary row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HerDoctorSummary>(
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
  Future<List<HerDoctorSummary>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerDoctorSummaryTable> where,
    _is.OrderByBuilder<HerDoctorSummaryTable>? orderBy,
    _is.OrderByListBuilder<HerDoctorSummaryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HerDoctorSummary>(
      where: where(HerDoctorSummary.t),
      orderBy: orderBy?.call(HerDoctorSummary.t),
      orderByList: orderByList?.call(HerDoctorSummary.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerDoctorSummaryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HerDoctorSummary>(
      where: where?.call(HerDoctorSummary.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HerDoctorSummary] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerDoctorSummaryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HerDoctorSummary>(
      where: where(HerDoctorSummary.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
