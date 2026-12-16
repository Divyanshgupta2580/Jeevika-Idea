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

abstract class TriageEncounter
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  TriageEncounter._({
    this.id,
    required this.encounterKey,
    required this.patientId,
    required this.patientName,
    required this.chiefComplaint,
    required this.systemType,
    required this.triageTier,
    required this.redFlagTriggered,
    required this.triggerSymptoms,
    required this.tokenNumber,
    required this.status,
    required this.createdAt,
  });

  factory TriageEncounter({
    int? id,
    required String encounterKey,
    required String patientId,
    required String patientName,
    required String chiefComplaint,
    required String systemType,
    required String triageTier,
    required bool redFlagTriggered,
    required List<String> triggerSymptoms,
    required String tokenNumber,
    required String status,
    required DateTime createdAt,
  }) = _TriageEncounterImpl;

  factory TriageEncounter.fromJson(Map<String, dynamic> jsonSerialization) {
    return TriageEncounter(
      id: jsonSerialization['id'] as int?,
      encounterKey: jsonSerialization['encounterKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      patientName: jsonSerialization['patientName'] as String,
      chiefComplaint: jsonSerialization['chiefComplaint'] as String,
      systemType: jsonSerialization['systemType'] as String,
      triageTier: jsonSerialization['triageTier'] as String,
      redFlagTriggered: _is.BoolJsonExtension.fromJson(
        jsonSerialization['redFlagTriggered'],
      ),
      triggerSymptoms: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['triggerSymptoms'],
      ),
      tokenNumber: jsonSerialization['tokenNumber'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = TriageEncounterTable();

  static const db = TriageEncounterRepository._();

  @override
  int? id;

  String encounterKey;

  String patientId;

  String patientName;

  String chiefComplaint;

  String systemType;

  String triageTier;

  bool redFlagTriggered;

  List<String> triggerSymptoms;

  String tokenNumber;

  String status;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [TriageEncounter]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TriageEncounter copyWith({
    int? id,
    String? encounterKey,
    String? patientId,
    String? patientName,
    String? chiefComplaint,
    String? systemType,
    String? triageTier,
    bool? redFlagTriggered,
    List<String>? triggerSymptoms,
    String? tokenNumber,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TriageEncounter',
      if (id != null) 'id': id,
      'encounterKey': encounterKey,
      'patientId': patientId,
      'patientName': patientName,
      'chiefComplaint': chiefComplaint,
      'systemType': systemType,
      'triageTier': triageTier,
      'redFlagTriggered': redFlagTriggered,
      'triggerSymptoms': triggerSymptoms.toJson(),
      'tokenNumber': tokenNumber,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TriageEncounter',
      if (id != null) 'id': id,
      'encounterKey': encounterKey,
      'patientId': patientId,
      'patientName': patientName,
      'chiefComplaint': chiefComplaint,
      'systemType': systemType,
      'triageTier': triageTier,
      'redFlagTriggered': redFlagTriggered,
      'triggerSymptoms': triggerSymptoms.toJson(),
      'tokenNumber': tokenNumber,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  static TriageEncounterInclude include() {
    return TriageEncounterInclude._();
  }

  static TriageEncounterIncludeList includeList({
    _is.WhereExpressionBuilder<TriageEncounterTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TriageEncounterTable>? orderBy,
    _is.OrderByListBuilder<TriageEncounterTable>? orderByList,
    TriageEncounterInclude? include,
  }) {
    return TriageEncounterIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TriageEncounter.t),
      orderByList: orderByList?.call(TriageEncounter.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TriageEncounterImpl extends TriageEncounter {
  _TriageEncounterImpl({
    int? id,
    required String encounterKey,
    required String patientId,
    required String patientName,
    required String chiefComplaint,
    required String systemType,
    required String triageTier,
    required bool redFlagTriggered,
    required List<String> triggerSymptoms,
    required String tokenNumber,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         encounterKey: encounterKey,
         patientId: patientId,
         patientName: patientName,
         chiefComplaint: chiefComplaint,
         systemType: systemType,
         triageTier: triageTier,
         redFlagTriggered: redFlagTriggered,
         triggerSymptoms: triggerSymptoms,
         tokenNumber: tokenNumber,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TriageEncounter]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TriageEncounter copyWith({
    Object? id = _Undefined,
    String? encounterKey,
    String? patientId,
    String? patientName,
    String? chiefComplaint,
    String? systemType,
    String? triageTier,
    bool? redFlagTriggered,
    List<String>? triggerSymptoms,
    String? tokenNumber,
    String? status,
    DateTime? createdAt,
  }) {
    return TriageEncounter(
      id: id is int? ? id : this.id,
      encounterKey: encounterKey ?? this.encounterKey,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      chiefComplaint: chiefComplaint ?? this.chiefComplaint,
      systemType: systemType ?? this.systemType,
      triageTier: triageTier ?? this.triageTier,
      redFlagTriggered: redFlagTriggered ?? this.redFlagTriggered,
      triggerSymptoms:
          triggerSymptoms ?? this.triggerSymptoms.map((e0) => e0).toList(),
      tokenNumber: tokenNumber ?? this.tokenNumber,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class TriageEncounterUpdateTable extends _is.UpdateTable<TriageEncounterTable> {
  TriageEncounterUpdateTable(super.table);

  _is.ColumnValue<String, String> encounterKey(String value) => _is.ColumnValue(
    table.encounterKey,
    value,
  );

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> patientName(String value) => _is.ColumnValue(
    table.patientName,
    value,
  );

  _is.ColumnValue<String, String> chiefComplaint(String value) =>
      _is.ColumnValue(
        table.chiefComplaint,
        value,
      );

  _is.ColumnValue<String, String> systemType(String value) => _is.ColumnValue(
    table.systemType,
    value,
  );

  _is.ColumnValue<String, String> triageTier(String value) => _is.ColumnValue(
    table.triageTier,
    value,
  );

  _is.ColumnValue<bool, bool> redFlagTriggered(bool value) => _is.ColumnValue(
    table.redFlagTriggered,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> triggerSymptoms(
    List<String> value,
  ) => _is.ColumnValue(
    table.triggerSymptoms,
    value,
  );

  _is.ColumnValue<String, String> tokenNumber(String value) => _is.ColumnValue(
    table.tokenNumber,
    value,
  );

  _is.ColumnValue<String, String> status(String value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class TriageEncounterTable extends _is.Table<int?> {
  TriageEncounterTable({super.tableRelation})
    : super(tableName: 'triage_encounter') {
    updateTable = TriageEncounterUpdateTable(this);
    encounterKey = _is.ColumnString(
      'encounterKey',
      this,
    );
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    patientName = _is.ColumnString(
      'patientName',
      this,
    );
    chiefComplaint = _is.ColumnString(
      'chiefComplaint',
      this,
    );
    systemType = _is.ColumnString(
      'systemType',
      this,
    );
    triageTier = _is.ColumnString(
      'triageTier',
      this,
    );
    redFlagTriggered = _is.ColumnBool(
      'redFlagTriggered',
      this,
    );
    triggerSymptoms = _is.ColumnSerializable<List<String>>(
      'triggerSymptoms',
      this,
    );
    tokenNumber = _is.ColumnString(
      'tokenNumber',
      this,
    );
    status = _is.ColumnString(
      'status',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final TriageEncounterUpdateTable updateTable;

  late final _is.ColumnString encounterKey;

  late final _is.ColumnString patientId;

  late final _is.ColumnString patientName;

  late final _is.ColumnString chiefComplaint;

  late final _is.ColumnString systemType;

  late final _is.ColumnString triageTier;

  late final _is.ColumnBool redFlagTriggered;

  late final _is.ColumnSerializable<List<String>> triggerSymptoms;

  late final _is.ColumnString tokenNumber;

  late final _is.ColumnString status;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    encounterKey,
    patientId,
    patientName,
    chiefComplaint,
    systemType,
    triageTier,
    redFlagTriggered,
    triggerSymptoms,
    tokenNumber,
    status,
    createdAt,
  ];
}

class TriageEncounterInclude extends _is.IncludeObject {
  TriageEncounterInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => TriageEncounter.t;
}

class TriageEncounterIncludeList extends _is.IncludeList {
  TriageEncounterIncludeList._({
    _is.WhereExpressionBuilder<TriageEncounterTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TriageEncounter.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => TriageEncounter.t;
}

class TriageEncounterRepository {
  const TriageEncounterRepository._();

  /// Returns a list of [TriageEncounter]s matching the given query parameters.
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
  Future<List<TriageEncounter>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TriageEncounterTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TriageEncounterTable>? orderBy,
    _is.OrderByListBuilder<TriageEncounterTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TriageEncounter>(
      where: where?.call(TriageEncounter.t),
      orderBy: orderBy?.call(TriageEncounter.t),
      orderByList: orderByList?.call(TriageEncounter.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [TriageEncounter]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `TriageEncounter.t`.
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
  _ida.Stream<List<TriageEncounter>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TriageEncounterTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TriageEncounterTable>? orderBy,
    _is.OrderByListBuilder<TriageEncounterTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<TriageEncounter>(
      where: where?.call(TriageEncounter.t),
      orderBy: orderBy?.call(TriageEncounter.t),
      orderByList: orderByList?.call(TriageEncounter.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [TriageEncounter] matching the given query parameters.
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
  Future<TriageEncounter?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TriageEncounterTable>? where,
    int? offset,
    _is.OrderByBuilder<TriageEncounterTable>? orderBy,
    _is.OrderByListBuilder<TriageEncounterTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TriageEncounter>(
      where: where?.call(TriageEncounter.t),
      orderBy: orderBy?.call(TriageEncounter.t),
      orderByList: orderByList?.call(TriageEncounter.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TriageEncounter] by its [id] or null if no such row exists.
  Future<TriageEncounter?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TriageEncounter>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TriageEncounter]s in the list and returns the inserted rows.
  ///
  /// The returned [TriageEncounter]s will have their `id` fields set.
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
  Future<List<TriageEncounter>> insert(
    _is.DatabaseSession session,
    List<TriageEncounter> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<TriageEncounter>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [TriageEncounter] and returns the inserted row.
  ///
  /// The returned [TriageEncounter] will have its `id` field set.
  Future<TriageEncounter> insertRow(
    _is.DatabaseSession session,
    TriageEncounter row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<TriageEncounter>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [TriageEncounter]s in the list and returns the resulting rows.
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
  /// The returned [TriageEncounter]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TriageEncounter>> upsert(
    _is.DatabaseSession session,
    List<TriageEncounter> rows, {
    required _is.ColumnSelections<TriageEncounterTable> conflictColumns,
    _is.ColumnSelections<TriageEncounterTable>? updateColumns,
    _is.WhereExpressionBuilder<TriageEncounterTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<TriageEncounter>(
      rows,
      conflictColumns: conflictColumns(TriageEncounter.t),
      updateColumns: updateColumns?.call(TriageEncounter.t),
      updateWhere: updateWhere?.call(TriageEncounter.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [TriageEncounter] and returns the resulting row.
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
  /// The returned [TriageEncounter] will have its `id` field set.
  Future<TriageEncounter?> upsertRow(
    _is.DatabaseSession session,
    TriageEncounter row, {
    required _is.ColumnSelections<TriageEncounterTable> conflictColumns,
    _is.ColumnSelections<TriageEncounterTable>? updateColumns,
    _is.WhereExpressionBuilder<TriageEncounterTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<TriageEncounter>(
      row,
      conflictColumns: conflictColumns(TriageEncounter.t),
      updateColumns: updateColumns?.call(TriageEncounter.t),
      updateWhere: updateWhere?.call(TriageEncounter.t),
      transaction: transaction,
    );
  }

  /// Updates all [TriageEncounter]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TriageEncounter>> update(
    _is.DatabaseSession session,
    List<TriageEncounter> rows, {
    _is.ColumnSelections<TriageEncounterTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<TriageEncounter>(
      rows,
      columns: columns?.call(TriageEncounter.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [TriageEncounter]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TriageEncounter> updateRow(
    _is.DatabaseSession session,
    TriageEncounter row, {
    _is.ColumnSelections<TriageEncounterTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<TriageEncounter>(
      row,
      columns: columns?.call(TriageEncounter.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TriageEncounter] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TriageEncounter?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<TriageEncounterUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<TriageEncounter>(
      id,
      columnValues: columnValues(TriageEncounter.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TriageEncounter]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<TriageEncounter>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<TriageEncounterUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<TriageEncounterTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<TriageEncounterTable>? orderBy,
    _is.OrderByListBuilder<TriageEncounterTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<TriageEncounter>(
      columnValues: columnValues(TriageEncounter.t.updateTable),
      where: where(TriageEncounter.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TriageEncounter.t),
      orderByList: orderByList?.call(TriageEncounter.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [TriageEncounter]s in the list and returns the deleted rows.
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
  Future<List<TriageEncounter>> delete(
    _is.DatabaseSession session,
    List<TriageEncounter> rows, {
    _is.OrderByBuilder<TriageEncounterTable>? orderBy,
    _is.OrderByListBuilder<TriageEncounterTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<TriageEncounter>(
      rows,
      orderBy: orderBy?.call(TriageEncounter.t),
      orderByList: orderByList?.call(TriageEncounter.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [TriageEncounter].
  Future<TriageEncounter> deleteRow(
    _is.DatabaseSession session,
    TriageEncounter row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TriageEncounter>(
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
  Future<List<TriageEncounter>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TriageEncounterTable> where,
    _is.OrderByBuilder<TriageEncounterTable>? orderBy,
    _is.OrderByListBuilder<TriageEncounterTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<TriageEncounter>(
      where: where(TriageEncounter.t),
      orderBy: orderBy?.call(TriageEncounter.t),
      orderByList: orderByList?.call(TriageEncounter.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<TriageEncounterTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<TriageEncounter>(
      where: where?.call(TriageEncounter.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TriageEncounter] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<TriageEncounterTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TriageEncounter>(
      where: where(TriageEncounter.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
