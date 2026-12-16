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

abstract class VitalisCheckIn
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VitalisCheckIn._({
    this.id,
    required this.patientId,
    required this.weeklyActivityMinutes,
    required this.weeklyStrengthSessions,
    required this.averageSleepHours,
    required this.activityAdherencePercent,
    required this.fatigueRating,
    required this.symptomsDuringExercise,
    required this.hpiScore,
    required this.recordedAt,
  });

  factory VitalisCheckIn({
    int? id,
    required String patientId,
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
    required int hpiScore,
    required DateTime recordedAt,
  }) = _VitalisCheckInImpl;

  factory VitalisCheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return VitalisCheckIn(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      weeklyActivityMinutes: (jsonSerialization['weeklyActivityMinutes'] as num)
          .toDouble(),
      weeklyStrengthSessions:
          jsonSerialization['weeklyStrengthSessions'] as int,
      averageSleepHours: (jsonSerialization['averageSleepHours'] as num)
          .toDouble(),
      activityAdherencePercent:
          (jsonSerialization['activityAdherencePercent'] as num).toDouble(),
      fatigueRating: jsonSerialization['fatigueRating'] as int,
      symptomsDuringExercise: _is.BoolJsonExtension.fromJson(
        jsonSerialization['symptomsDuringExercise'],
      ),
      hpiScore: jsonSerialization['hpiScore'] as int,
      recordedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  static final t = VitalisCheckInTable();

  static const db = VitalisCheckInRepository._();

  @override
  int? id;

  String patientId;

  double weeklyActivityMinutes;

  int weeklyStrengthSessions;

  double averageSleepHours;

  double activityAdherencePercent;

  int fatigueRating;

  bool symptomsDuringExercise;

  int hpiScore;

  DateTime recordedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VitalisCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VitalisCheckIn copyWith({
    int? id,
    String? patientId,
    double? weeklyActivityMinutes,
    int? weeklyStrengthSessions,
    double? averageSleepHours,
    double? activityAdherencePercent,
    int? fatigueRating,
    bool? symptomsDuringExercise,
    int? hpiScore,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VitalisCheckIn',
      if (id != null) 'id': id,
      'patientId': patientId,
      'weeklyActivityMinutes': weeklyActivityMinutes,
      'weeklyStrengthSessions': weeklyStrengthSessions,
      'averageSleepHours': averageSleepHours,
      'activityAdherencePercent': activityAdherencePercent,
      'fatigueRating': fatigueRating,
      'symptomsDuringExercise': symptomsDuringExercise,
      'hpiScore': hpiScore,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VitalisCheckIn',
      if (id != null) 'id': id,
      'patientId': patientId,
      'weeklyActivityMinutes': weeklyActivityMinutes,
      'weeklyStrengthSessions': weeklyStrengthSessions,
      'averageSleepHours': averageSleepHours,
      'activityAdherencePercent': activityAdherencePercent,
      'fatigueRating': fatigueRating,
      'symptomsDuringExercise': symptomsDuringExercise,
      'hpiScore': hpiScore,
      'recordedAt': recordedAt.toJson(),
    };
  }

  static VitalisCheckInInclude include() {
    return VitalisCheckInInclude._();
  }

  static VitalisCheckInIncludeList includeList({
    _is.WhereExpressionBuilder<VitalisCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisCheckInTable>? orderBy,
    _is.OrderByListBuilder<VitalisCheckInTable>? orderByList,
    VitalisCheckInInclude? include,
  }) {
    return VitalisCheckInIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VitalisCheckIn.t),
      orderByList: orderByList?.call(VitalisCheckIn.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VitalisCheckInImpl extends VitalisCheckIn {
  _VitalisCheckInImpl({
    int? id,
    required String patientId,
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
    required int hpiScore,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         weeklyActivityMinutes: weeklyActivityMinutes,
         weeklyStrengthSessions: weeklyStrengthSessions,
         averageSleepHours: averageSleepHours,
         activityAdherencePercent: activityAdherencePercent,
         fatigueRating: fatigueRating,
         symptomsDuringExercise: symptomsDuringExercise,
         hpiScore: hpiScore,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [VitalisCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VitalisCheckIn copyWith({
    Object? id = _Undefined,
    String? patientId,
    double? weeklyActivityMinutes,
    int? weeklyStrengthSessions,
    double? averageSleepHours,
    double? activityAdherencePercent,
    int? fatigueRating,
    bool? symptomsDuringExercise,
    int? hpiScore,
    DateTime? recordedAt,
  }) {
    return VitalisCheckIn(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      weeklyActivityMinutes:
          weeklyActivityMinutes ?? this.weeklyActivityMinutes,
      weeklyStrengthSessions:
          weeklyStrengthSessions ?? this.weeklyStrengthSessions,
      averageSleepHours: averageSleepHours ?? this.averageSleepHours,
      activityAdherencePercent:
          activityAdherencePercent ?? this.activityAdherencePercent,
      fatigueRating: fatigueRating ?? this.fatigueRating,
      symptomsDuringExercise:
          symptomsDuringExercise ?? this.symptomsDuringExercise,
      hpiScore: hpiScore ?? this.hpiScore,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}

class VitalisCheckInUpdateTable extends _is.UpdateTable<VitalisCheckInTable> {
  VitalisCheckInUpdateTable(super.table);

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<double, double> weeklyActivityMinutes(double value) =>
      _is.ColumnValue(
        table.weeklyActivityMinutes,
        value,
      );

  _is.ColumnValue<int, int> weeklyStrengthSessions(int value) =>
      _is.ColumnValue(
        table.weeklyStrengthSessions,
        value,
      );

  _is.ColumnValue<double, double> averageSleepHours(double value) =>
      _is.ColumnValue(
        table.averageSleepHours,
        value,
      );

  _is.ColumnValue<double, double> activityAdherencePercent(double value) =>
      _is.ColumnValue(
        table.activityAdherencePercent,
        value,
      );

  _is.ColumnValue<int, int> fatigueRating(int value) => _is.ColumnValue(
    table.fatigueRating,
    value,
  );

  _is.ColumnValue<bool, bool> symptomsDuringExercise(bool value) =>
      _is.ColumnValue(
        table.symptomsDuringExercise,
        value,
      );

  _is.ColumnValue<int, int> hpiScore(int value) => _is.ColumnValue(
    table.hpiScore,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> recordedAt(DateTime value) =>
      _is.ColumnValue(
        table.recordedAt,
        value,
      );
}

class VitalisCheckInTable extends _is.Table<int?> {
  VitalisCheckInTable({super.tableRelation})
    : super(tableName: 'vitalis_checkin') {
    updateTable = VitalisCheckInUpdateTable(this);
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    weeklyActivityMinutes = _is.ColumnDouble(
      'weeklyActivityMinutes',
      this,
    );
    weeklyStrengthSessions = _is.ColumnInt(
      'weeklyStrengthSessions',
      this,
    );
    averageSleepHours = _is.ColumnDouble(
      'averageSleepHours',
      this,
    );
    activityAdherencePercent = _is.ColumnDouble(
      'activityAdherencePercent',
      this,
    );
    fatigueRating = _is.ColumnInt(
      'fatigueRating',
      this,
    );
    symptomsDuringExercise = _is.ColumnBool(
      'symptomsDuringExercise',
      this,
    );
    hpiScore = _is.ColumnInt(
      'hpiScore',
      this,
    );
    recordedAt = _is.ColumnDateTime(
      'recordedAt',
      this,
    );
  }

  late final VitalisCheckInUpdateTable updateTable;

  late final _is.ColumnString patientId;

  late final _is.ColumnDouble weeklyActivityMinutes;

  late final _is.ColumnInt weeklyStrengthSessions;

  late final _is.ColumnDouble averageSleepHours;

  late final _is.ColumnDouble activityAdherencePercent;

  late final _is.ColumnInt fatigueRating;

  late final _is.ColumnBool symptomsDuringExercise;

  late final _is.ColumnInt hpiScore;

  late final _is.ColumnDateTime recordedAt;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    weeklyActivityMinutes,
    weeklyStrengthSessions,
    averageSleepHours,
    activityAdherencePercent,
    fatigueRating,
    symptomsDuringExercise,
    hpiScore,
    recordedAt,
  ];
}

class VitalisCheckInInclude extends _is.IncludeObject {
  VitalisCheckInInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VitalisCheckIn.t;
}

class VitalisCheckInIncludeList extends _is.IncludeList {
  VitalisCheckInIncludeList._({
    _is.WhereExpressionBuilder<VitalisCheckInTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VitalisCheckIn.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VitalisCheckIn.t;
}

class VitalisCheckInRepository {
  const VitalisCheckInRepository._();

  /// Returns a list of [VitalisCheckIn]s matching the given query parameters.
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
  Future<List<VitalisCheckIn>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisCheckInTable>? orderBy,
    _is.OrderByListBuilder<VitalisCheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VitalisCheckIn>(
      where: where?.call(VitalisCheckIn.t),
      orderBy: orderBy?.call(VitalisCheckIn.t),
      orderByList: orderByList?.call(VitalisCheckIn.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VitalisCheckIn]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VitalisCheckIn.t`.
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
  _ida.Stream<List<VitalisCheckIn>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisCheckInTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisCheckInTable>? orderBy,
    _is.OrderByListBuilder<VitalisCheckInTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VitalisCheckIn>(
      where: where?.call(VitalisCheckIn.t),
      orderBy: orderBy?.call(VitalisCheckIn.t),
      orderByList: orderByList?.call(VitalisCheckIn.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VitalisCheckIn] matching the given query parameters.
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
  Future<VitalisCheckIn?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisCheckInTable>? where,
    int? offset,
    _is.OrderByBuilder<VitalisCheckInTable>? orderBy,
    _is.OrderByListBuilder<VitalisCheckInTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VitalisCheckIn>(
      where: where?.call(VitalisCheckIn.t),
      orderBy: orderBy?.call(VitalisCheckIn.t),
      orderByList: orderByList?.call(VitalisCheckIn.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VitalisCheckIn] by its [id] or null if no such row exists.
  Future<VitalisCheckIn?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VitalisCheckIn>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VitalisCheckIn]s in the list and returns the inserted rows.
  ///
  /// The returned [VitalisCheckIn]s will have their `id` fields set.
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
  Future<List<VitalisCheckIn>> insert(
    _is.DatabaseSession session,
    List<VitalisCheckIn> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VitalisCheckIn>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VitalisCheckIn] and returns the inserted row.
  ///
  /// The returned [VitalisCheckIn] will have its `id` field set.
  Future<VitalisCheckIn> insertRow(
    _is.DatabaseSession session,
    VitalisCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VitalisCheckIn>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VitalisCheckIn]s in the list and returns the resulting rows.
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
  /// The returned [VitalisCheckIn]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VitalisCheckIn>> upsert(
    _is.DatabaseSession session,
    List<VitalisCheckIn> rows, {
    required _is.ColumnSelections<VitalisCheckInTable> conflictColumns,
    _is.ColumnSelections<VitalisCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<VitalisCheckInTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VitalisCheckIn>(
      rows,
      conflictColumns: conflictColumns(VitalisCheckIn.t),
      updateColumns: updateColumns?.call(VitalisCheckIn.t),
      updateWhere: updateWhere?.call(VitalisCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VitalisCheckIn] and returns the resulting row.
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
  /// The returned [VitalisCheckIn] will have its `id` field set.
  Future<VitalisCheckIn?> upsertRow(
    _is.DatabaseSession session,
    VitalisCheckIn row, {
    required _is.ColumnSelections<VitalisCheckInTable> conflictColumns,
    _is.ColumnSelections<VitalisCheckInTable>? updateColumns,
    _is.WhereExpressionBuilder<VitalisCheckInTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VitalisCheckIn>(
      row,
      conflictColumns: conflictColumns(VitalisCheckIn.t),
      updateColumns: updateColumns?.call(VitalisCheckIn.t),
      updateWhere: updateWhere?.call(VitalisCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates all [VitalisCheckIn]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VitalisCheckIn>> update(
    _is.DatabaseSession session,
    List<VitalisCheckIn> rows, {
    _is.ColumnSelections<VitalisCheckInTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VitalisCheckIn>(
      rows,
      columns: columns?.call(VitalisCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VitalisCheckIn]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VitalisCheckIn> updateRow(
    _is.DatabaseSession session,
    VitalisCheckIn row, {
    _is.ColumnSelections<VitalisCheckInTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VitalisCheckIn>(
      row,
      columns: columns?.call(VitalisCheckIn.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VitalisCheckIn] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VitalisCheckIn?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VitalisCheckInUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VitalisCheckIn>(
      id,
      columnValues: columnValues(VitalisCheckIn.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VitalisCheckIn]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VitalisCheckIn>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VitalisCheckInUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VitalisCheckInTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisCheckInTable>? orderBy,
    _is.OrderByListBuilder<VitalisCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VitalisCheckIn>(
      columnValues: columnValues(VitalisCheckIn.t.updateTable),
      where: where(VitalisCheckIn.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VitalisCheckIn.t),
      orderByList: orderByList?.call(VitalisCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VitalisCheckIn]s in the list and returns the deleted rows.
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
  Future<List<VitalisCheckIn>> delete(
    _is.DatabaseSession session,
    List<VitalisCheckIn> rows, {
    _is.OrderByBuilder<VitalisCheckInTable>? orderBy,
    _is.OrderByListBuilder<VitalisCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VitalisCheckIn>(
      rows,
      orderBy: orderBy?.call(VitalisCheckIn.t),
      orderByList: orderByList?.call(VitalisCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VitalisCheckIn].
  Future<VitalisCheckIn> deleteRow(
    _is.DatabaseSession session,
    VitalisCheckIn row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VitalisCheckIn>(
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
  Future<List<VitalisCheckIn>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VitalisCheckInTable> where,
    _is.OrderByBuilder<VitalisCheckInTable>? orderBy,
    _is.OrderByListBuilder<VitalisCheckInTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VitalisCheckIn>(
      where: where(VitalisCheckIn.t),
      orderBy: orderBy?.call(VitalisCheckIn.t),
      orderByList: orderByList?.call(VitalisCheckIn.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisCheckInTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VitalisCheckIn>(
      where: where?.call(VitalisCheckIn.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VitalisCheckIn] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VitalisCheckInTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VitalisCheckIn>(
      where: where(VitalisCheckIn.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
