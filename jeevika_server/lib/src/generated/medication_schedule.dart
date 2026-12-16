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

abstract class MedicationSchedule
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  MedicationSchedule._({
    this.id,
    required this.itemKey,
    required this.patientId,
    required this.prescriptionId,
    required this.name,
    required this.dosageForm,
    required this.strength,
    required this.timeSlot,
    required this.scheduledTime,
    required this.instructions,
    required this.isTaken,
    required this.reminderEnabled,
    this.takenAt,
  });

  factory MedicationSchedule({
    int? id,
    required String itemKey,
    required String patientId,
    required String prescriptionId,
    required String name,
    required String dosageForm,
    required String strength,
    required String timeSlot,
    required String scheduledTime,
    required String instructions,
    required bool isTaken,
    required bool reminderEnabled,
    DateTime? takenAt,
  }) = _MedicationScheduleImpl;

  factory MedicationSchedule.fromJson(Map<String, dynamic> jsonSerialization) {
    return MedicationSchedule(
      id: jsonSerialization['id'] as int?,
      itemKey: jsonSerialization['itemKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      prescriptionId: jsonSerialization['prescriptionId'] as String,
      name: jsonSerialization['name'] as String,
      dosageForm: jsonSerialization['dosageForm'] as String,
      strength: jsonSerialization['strength'] as String,
      timeSlot: jsonSerialization['timeSlot'] as String,
      scheduledTime: jsonSerialization['scheduledTime'] as String,
      instructions: jsonSerialization['instructions'] as String,
      isTaken: _is.BoolJsonExtension.fromJson(jsonSerialization['isTaken']),
      reminderEnabled: _is.BoolJsonExtension.fromJson(
        jsonSerialization['reminderEnabled'],
      ),
      takenAt: jsonSerialization['takenAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['takenAt']),
    );
  }

  static final t = MedicationScheduleTable();

  static const db = MedicationScheduleRepository._();

  @override
  int? id;

  String itemKey;

  String patientId;

  String prescriptionId;

  String name;

  String dosageForm;

  String strength;

  String timeSlot;

  String scheduledTime;

  String instructions;

  bool isTaken;

  bool reminderEnabled;

  DateTime? takenAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [MedicationSchedule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  MedicationSchedule copyWith({
    int? id,
    String? itemKey,
    String? patientId,
    String? prescriptionId,
    String? name,
    String? dosageForm,
    String? strength,
    String? timeSlot,
    String? scheduledTime,
    String? instructions,
    bool? isTaken,
    bool? reminderEnabled,
    DateTime? takenAt = const _is.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MedicationSchedule',
      if (id != null) 'id': id,
      'itemKey': itemKey,
      'patientId': patientId,
      'prescriptionId': prescriptionId,
      'name': name,
      'dosageForm': dosageForm,
      'strength': strength,
      'timeSlot': timeSlot,
      'scheduledTime': scheduledTime,
      'instructions': instructions,
      'isTaken': isTaken,
      'reminderEnabled': reminderEnabled,
      if (takenAt != null) 'takenAt': takenAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MedicationSchedule',
      if (id != null) 'id': id,
      'itemKey': itemKey,
      'patientId': patientId,
      'prescriptionId': prescriptionId,
      'name': name,
      'dosageForm': dosageForm,
      'strength': strength,
      'timeSlot': timeSlot,
      'scheduledTime': scheduledTime,
      'instructions': instructions,
      'isTaken': isTaken,
      'reminderEnabled': reminderEnabled,
      if (takenAt != null) 'takenAt': takenAt?.toJson(),
    };
  }

  static MedicationScheduleInclude include() {
    return MedicationScheduleInclude._();
  }

  static MedicationScheduleIncludeList includeList({
    _is.WhereExpressionBuilder<MedicationScheduleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicationScheduleTable>? orderBy,
    _is.OrderByListBuilder<MedicationScheduleTable>? orderByList,
    MedicationScheduleInclude? include,
  }) {
    return MedicationScheduleIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MedicationSchedule.t),
      orderByList: orderByList?.call(MedicationSchedule.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MedicationScheduleImpl extends MedicationSchedule {
  _MedicationScheduleImpl({
    int? id,
    required String itemKey,
    required String patientId,
    required String prescriptionId,
    required String name,
    required String dosageForm,
    required String strength,
    required String timeSlot,
    required String scheduledTime,
    required String instructions,
    required bool isTaken,
    required bool reminderEnabled,
    DateTime? takenAt,
  }) : super._(
         id: id,
         itemKey: itemKey,
         patientId: patientId,
         prescriptionId: prescriptionId,
         name: name,
         dosageForm: dosageForm,
         strength: strength,
         timeSlot: timeSlot,
         scheduledTime: scheduledTime,
         instructions: instructions,
         isTaken: isTaken,
         reminderEnabled: reminderEnabled,
         takenAt: takenAt,
       );

  /// Returns a shallow copy of this [MedicationSchedule]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  MedicationSchedule copyWith({
    Object? id = _Undefined,
    String? itemKey,
    String? patientId,
    String? prescriptionId,
    String? name,
    String? dosageForm,
    String? strength,
    String? timeSlot,
    String? scheduledTime,
    String? instructions,
    bool? isTaken,
    bool? reminderEnabled,
    DateTime? takenAt = const _is.$UndefinedDateTime(),
  }) {
    return MedicationSchedule(
      id: id is int? ? id : this.id,
      itemKey: itemKey ?? this.itemKey,
      patientId: patientId ?? this.patientId,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      name: name ?? this.name,
      dosageForm: dosageForm ?? this.dosageForm,
      strength: strength ?? this.strength,
      timeSlot: timeSlot ?? this.timeSlot,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      instructions: instructions ?? this.instructions,
      isTaken: isTaken ?? this.isTaken,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      takenAt: takenAt is _is.UndefinedSentinel ? this.takenAt : takenAt,
    );
  }
}

class MedicationScheduleUpdateTable
    extends _is.UpdateTable<MedicationScheduleTable> {
  MedicationScheduleUpdateTable(super.table);

  _is.ColumnValue<String, String> itemKey(String value) => _is.ColumnValue(
    table.itemKey,
    value,
  );

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> prescriptionId(String value) =>
      _is.ColumnValue(
        table.prescriptionId,
        value,
      );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> dosageForm(String value) => _is.ColumnValue(
    table.dosageForm,
    value,
  );

  _is.ColumnValue<String, String> strength(String value) => _is.ColumnValue(
    table.strength,
    value,
  );

  _is.ColumnValue<String, String> timeSlot(String value) => _is.ColumnValue(
    table.timeSlot,
    value,
  );

  _is.ColumnValue<String, String> scheduledTime(String value) =>
      _is.ColumnValue(
        table.scheduledTime,
        value,
      );

  _is.ColumnValue<String, String> instructions(String value) => _is.ColumnValue(
    table.instructions,
    value,
  );

  _is.ColumnValue<bool, bool> isTaken(bool value) => _is.ColumnValue(
    table.isTaken,
    value,
  );

  _is.ColumnValue<bool, bool> reminderEnabled(bool value) => _is.ColumnValue(
    table.reminderEnabled,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> takenAt(DateTime? value) =>
      _is.ColumnValue(
        table.takenAt,
        value,
      );
}

class MedicationScheduleTable extends _is.Table<int?> {
  MedicationScheduleTable({super.tableRelation})
    : super(tableName: 'medication_schedule') {
    updateTable = MedicationScheduleUpdateTable(this);
    itemKey = _is.ColumnString(
      'itemKey',
      this,
    );
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    prescriptionId = _is.ColumnString(
      'prescriptionId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    dosageForm = _is.ColumnString(
      'dosageForm',
      this,
    );
    strength = _is.ColumnString(
      'strength',
      this,
    );
    timeSlot = _is.ColumnString(
      'timeSlot',
      this,
    );
    scheduledTime = _is.ColumnString(
      'scheduledTime',
      this,
    );
    instructions = _is.ColumnString(
      'instructions',
      this,
    );
    isTaken = _is.ColumnBool(
      'isTaken',
      this,
    );
    reminderEnabled = _is.ColumnBool(
      'reminderEnabled',
      this,
    );
    takenAt = _is.ColumnDateTime(
      'takenAt',
      this,
    );
  }

  late final MedicationScheduleUpdateTable updateTable;

  late final _is.ColumnString itemKey;

  late final _is.ColumnString patientId;

  late final _is.ColumnString prescriptionId;

  late final _is.ColumnString name;

  late final _is.ColumnString dosageForm;

  late final _is.ColumnString strength;

  late final _is.ColumnString timeSlot;

  late final _is.ColumnString scheduledTime;

  late final _is.ColumnString instructions;

  late final _is.ColumnBool isTaken;

  late final _is.ColumnBool reminderEnabled;

  late final _is.ColumnDateTime takenAt;

  @override
  List<_is.Column> get columns => [
    id,
    itemKey,
    patientId,
    prescriptionId,
    name,
    dosageForm,
    strength,
    timeSlot,
    scheduledTime,
    instructions,
    isTaken,
    reminderEnabled,
    takenAt,
  ];
}

class MedicationScheduleInclude extends _is.IncludeObject {
  MedicationScheduleInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => MedicationSchedule.t;
}

class MedicationScheduleIncludeList extends _is.IncludeList {
  MedicationScheduleIncludeList._({
    _is.WhereExpressionBuilder<MedicationScheduleTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(MedicationSchedule.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => MedicationSchedule.t;
}

class MedicationScheduleRepository {
  const MedicationScheduleRepository._();

  /// Returns a list of [MedicationSchedule]s matching the given query parameters.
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
  Future<List<MedicationSchedule>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicationScheduleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicationScheduleTable>? orderBy,
    _is.OrderByListBuilder<MedicationScheduleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<MedicationSchedule>(
      where: where?.call(MedicationSchedule.t),
      orderBy: orderBy?.call(MedicationSchedule.t),
      orderByList: orderByList?.call(MedicationSchedule.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [MedicationSchedule]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `MedicationSchedule.t`.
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
  _ida.Stream<List<MedicationSchedule>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicationScheduleTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicationScheduleTable>? orderBy,
    _is.OrderByListBuilder<MedicationScheduleTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<MedicationSchedule>(
      where: where?.call(MedicationSchedule.t),
      orderBy: orderBy?.call(MedicationSchedule.t),
      orderByList: orderByList?.call(MedicationSchedule.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [MedicationSchedule] matching the given query parameters.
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
  Future<MedicationSchedule?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicationScheduleTable>? where,
    int? offset,
    _is.OrderByBuilder<MedicationScheduleTable>? orderBy,
    _is.OrderByListBuilder<MedicationScheduleTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<MedicationSchedule>(
      where: where?.call(MedicationSchedule.t),
      orderBy: orderBy?.call(MedicationSchedule.t),
      orderByList: orderByList?.call(MedicationSchedule.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [MedicationSchedule] by its [id] or null if no such row exists.
  Future<MedicationSchedule?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<MedicationSchedule>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [MedicationSchedule]s in the list and returns the inserted rows.
  ///
  /// The returned [MedicationSchedule]s will have their `id` fields set.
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
  Future<List<MedicationSchedule>> insert(
    _is.DatabaseSession session,
    List<MedicationSchedule> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<MedicationSchedule>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [MedicationSchedule] and returns the inserted row.
  ///
  /// The returned [MedicationSchedule] will have its `id` field set.
  Future<MedicationSchedule> insertRow(
    _is.DatabaseSession session,
    MedicationSchedule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<MedicationSchedule>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [MedicationSchedule]s in the list and returns the resulting rows.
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
  /// The returned [MedicationSchedule]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicationSchedule>> upsert(
    _is.DatabaseSession session,
    List<MedicationSchedule> rows, {
    required _is.ColumnSelections<MedicationScheduleTable> conflictColumns,
    _is.ColumnSelections<MedicationScheduleTable>? updateColumns,
    _is.WhereExpressionBuilder<MedicationScheduleTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<MedicationSchedule>(
      rows,
      conflictColumns: conflictColumns(MedicationSchedule.t),
      updateColumns: updateColumns?.call(MedicationSchedule.t),
      updateWhere: updateWhere?.call(MedicationSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [MedicationSchedule] and returns the resulting row.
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
  /// The returned [MedicationSchedule] will have its `id` field set.
  Future<MedicationSchedule?> upsertRow(
    _is.DatabaseSession session,
    MedicationSchedule row, {
    required _is.ColumnSelections<MedicationScheduleTable> conflictColumns,
    _is.ColumnSelections<MedicationScheduleTable>? updateColumns,
    _is.WhereExpressionBuilder<MedicationScheduleTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<MedicationSchedule>(
      row,
      conflictColumns: conflictColumns(MedicationSchedule.t),
      updateColumns: updateColumns?.call(MedicationSchedule.t),
      updateWhere: updateWhere?.call(MedicationSchedule.t),
      transaction: transaction,
    );
  }

  /// Updates all [MedicationSchedule]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicationSchedule>> update(
    _is.DatabaseSession session,
    List<MedicationSchedule> rows, {
    _is.ColumnSelections<MedicationScheduleTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<MedicationSchedule>(
      rows,
      columns: columns?.call(MedicationSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [MedicationSchedule]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<MedicationSchedule> updateRow(
    _is.DatabaseSession session,
    MedicationSchedule row, {
    _is.ColumnSelections<MedicationScheduleTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<MedicationSchedule>(
      row,
      columns: columns?.call(MedicationSchedule.t),
      transaction: transaction,
    );
  }

  /// Updates a single [MedicationSchedule] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<MedicationSchedule?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<MedicationScheduleUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<MedicationSchedule>(
      id,
      columnValues: columnValues(MedicationSchedule.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [MedicationSchedule]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<MedicationSchedule>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<MedicationScheduleUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<MedicationScheduleTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<MedicationScheduleTable>? orderBy,
    _is.OrderByListBuilder<MedicationScheduleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<MedicationSchedule>(
      columnValues: columnValues(MedicationSchedule.t.updateTable),
      where: where(MedicationSchedule.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(MedicationSchedule.t),
      orderByList: orderByList?.call(MedicationSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [MedicationSchedule]s in the list and returns the deleted rows.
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
  Future<List<MedicationSchedule>> delete(
    _is.DatabaseSession session,
    List<MedicationSchedule> rows, {
    _is.OrderByBuilder<MedicationScheduleTable>? orderBy,
    _is.OrderByListBuilder<MedicationScheduleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<MedicationSchedule>(
      rows,
      orderBy: orderBy?.call(MedicationSchedule.t),
      orderByList: orderByList?.call(MedicationSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [MedicationSchedule].
  Future<MedicationSchedule> deleteRow(
    _is.DatabaseSession session,
    MedicationSchedule row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<MedicationSchedule>(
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
  Future<List<MedicationSchedule>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MedicationScheduleTable> where,
    _is.OrderByBuilder<MedicationScheduleTable>? orderBy,
    _is.OrderByListBuilder<MedicationScheduleTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<MedicationSchedule>(
      where: where(MedicationSchedule.t),
      orderBy: orderBy?.call(MedicationSchedule.t),
      orderByList: orderByList?.call(MedicationSchedule.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<MedicationScheduleTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<MedicationSchedule>(
      where: where?.call(MedicationSchedule.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [MedicationSchedule] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<MedicationScheduleTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<MedicationSchedule>(
      where: where(MedicationSchedule.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
