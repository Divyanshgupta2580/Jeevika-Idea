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

abstract class CarePlan
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CarePlan._({
    this.id,
    required this.patientId,
    required this.rxId,
    required this.doctorName,
    required this.specialty,
    required this.hospital,
    required this.opdRoom,
    required this.prescriptionDate,
    required this.validTillDate,
    required this.dietRestrictions,
    required this.hydrationTarget,
    required this.followUpDate,
    required this.doctorNotes,
    required this.streakDays,
    required this.morningAlarm,
    required this.afternoonAlarm,
    required this.nightAlarm,
    required this.soundAlerts,
    required this.vibrationAlerts,
    required this.updatedAt,
  });

  factory CarePlan({
    int? id,
    required String patientId,
    required String rxId,
    required String doctorName,
    required String specialty,
    required String hospital,
    required String opdRoom,
    required String prescriptionDate,
    required String validTillDate,
    required List<String> dietRestrictions,
    required String hydrationTarget,
    required String followUpDate,
    required String doctorNotes,
    required int streakDays,
    required String morningAlarm,
    required String afternoonAlarm,
    required String nightAlarm,
    required bool soundAlerts,
    required bool vibrationAlerts,
    required DateTime updatedAt,
  }) = _CarePlanImpl;

  factory CarePlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return CarePlan(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      rxId: jsonSerialization['rxId'] as String,
      doctorName: jsonSerialization['doctorName'] as String,
      specialty: jsonSerialization['specialty'] as String,
      hospital: jsonSerialization['hospital'] as String,
      opdRoom: jsonSerialization['opdRoom'] as String,
      prescriptionDate: jsonSerialization['prescriptionDate'] as String,
      validTillDate: jsonSerialization['validTillDate'] as String,
      dietRestrictions: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['dietRestrictions'],
      ),
      hydrationTarget: jsonSerialization['hydrationTarget'] as String,
      followUpDate: jsonSerialization['followUpDate'] as String,
      doctorNotes: jsonSerialization['doctorNotes'] as String,
      streakDays: jsonSerialization['streakDays'] as int,
      morningAlarm: jsonSerialization['morningAlarm'] as String,
      afternoonAlarm: jsonSerialization['afternoonAlarm'] as String,
      nightAlarm: jsonSerialization['nightAlarm'] as String,
      soundAlerts: _is.BoolJsonExtension.fromJson(
        jsonSerialization['soundAlerts'],
      ),
      vibrationAlerts: _is.BoolJsonExtension.fromJson(
        jsonSerialization['vibrationAlerts'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = CarePlanTable();

  static const db = CarePlanRepository._();

  @override
  int? id;

  String patientId;

  String rxId;

  String doctorName;

  String specialty;

  String hospital;

  String opdRoom;

  String prescriptionDate;

  String validTillDate;

  List<String> dietRestrictions;

  String hydrationTarget;

  String followUpDate;

  String doctorNotes;

  int streakDays;

  String morningAlarm;

  String afternoonAlarm;

  String nightAlarm;

  bool soundAlerts;

  bool vibrationAlerts;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CarePlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CarePlan copyWith({
    int? id,
    String? patientId,
    String? rxId,
    String? doctorName,
    String? specialty,
    String? hospital,
    String? opdRoom,
    String? prescriptionDate,
    String? validTillDate,
    List<String>? dietRestrictions,
    String? hydrationTarget,
    String? followUpDate,
    String? doctorNotes,
    int? streakDays,
    String? morningAlarm,
    String? afternoonAlarm,
    String? nightAlarm,
    bool? soundAlerts,
    bool? vibrationAlerts,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CarePlan',
      if (id != null) 'id': id,
      'patientId': patientId,
      'rxId': rxId,
      'doctorName': doctorName,
      'specialty': specialty,
      'hospital': hospital,
      'opdRoom': opdRoom,
      'prescriptionDate': prescriptionDate,
      'validTillDate': validTillDate,
      'dietRestrictions': dietRestrictions.toJson(),
      'hydrationTarget': hydrationTarget,
      'followUpDate': followUpDate,
      'doctorNotes': doctorNotes,
      'streakDays': streakDays,
      'morningAlarm': morningAlarm,
      'afternoonAlarm': afternoonAlarm,
      'nightAlarm': nightAlarm,
      'soundAlerts': soundAlerts,
      'vibrationAlerts': vibrationAlerts,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CarePlan',
      if (id != null) 'id': id,
      'patientId': patientId,
      'rxId': rxId,
      'doctorName': doctorName,
      'specialty': specialty,
      'hospital': hospital,
      'opdRoom': opdRoom,
      'prescriptionDate': prescriptionDate,
      'validTillDate': validTillDate,
      'dietRestrictions': dietRestrictions.toJson(),
      'hydrationTarget': hydrationTarget,
      'followUpDate': followUpDate,
      'doctorNotes': doctorNotes,
      'streakDays': streakDays,
      'morningAlarm': morningAlarm,
      'afternoonAlarm': afternoonAlarm,
      'nightAlarm': nightAlarm,
      'soundAlerts': soundAlerts,
      'vibrationAlerts': vibrationAlerts,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static CarePlanInclude include() {
    return CarePlanInclude._();
  }

  static CarePlanIncludeList includeList({
    _is.WhereExpressionBuilder<CarePlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePlanTable>? orderBy,
    _is.OrderByListBuilder<CarePlanTable>? orderByList,
    CarePlanInclude? include,
  }) {
    return CarePlanIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CarePlan.t),
      orderByList: orderByList?.call(CarePlan.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CarePlanImpl extends CarePlan {
  _CarePlanImpl({
    int? id,
    required String patientId,
    required String rxId,
    required String doctorName,
    required String specialty,
    required String hospital,
    required String opdRoom,
    required String prescriptionDate,
    required String validTillDate,
    required List<String> dietRestrictions,
    required String hydrationTarget,
    required String followUpDate,
    required String doctorNotes,
    required int streakDays,
    required String morningAlarm,
    required String afternoonAlarm,
    required String nightAlarm,
    required bool soundAlerts,
    required bool vibrationAlerts,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         rxId: rxId,
         doctorName: doctorName,
         specialty: specialty,
         hospital: hospital,
         opdRoom: opdRoom,
         prescriptionDate: prescriptionDate,
         validTillDate: validTillDate,
         dietRestrictions: dietRestrictions,
         hydrationTarget: hydrationTarget,
         followUpDate: followUpDate,
         doctorNotes: doctorNotes,
         streakDays: streakDays,
         morningAlarm: morningAlarm,
         afternoonAlarm: afternoonAlarm,
         nightAlarm: nightAlarm,
         soundAlerts: soundAlerts,
         vibrationAlerts: vibrationAlerts,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CarePlan]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CarePlan copyWith({
    Object? id = _Undefined,
    String? patientId,
    String? rxId,
    String? doctorName,
    String? specialty,
    String? hospital,
    String? opdRoom,
    String? prescriptionDate,
    String? validTillDate,
    List<String>? dietRestrictions,
    String? hydrationTarget,
    String? followUpDate,
    String? doctorNotes,
    int? streakDays,
    String? morningAlarm,
    String? afternoonAlarm,
    String? nightAlarm,
    bool? soundAlerts,
    bool? vibrationAlerts,
    DateTime? updatedAt,
  }) {
    return CarePlan(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      rxId: rxId ?? this.rxId,
      doctorName: doctorName ?? this.doctorName,
      specialty: specialty ?? this.specialty,
      hospital: hospital ?? this.hospital,
      opdRoom: opdRoom ?? this.opdRoom,
      prescriptionDate: prescriptionDate ?? this.prescriptionDate,
      validTillDate: validTillDate ?? this.validTillDate,
      dietRestrictions:
          dietRestrictions ?? this.dietRestrictions.map((e0) => e0).toList(),
      hydrationTarget: hydrationTarget ?? this.hydrationTarget,
      followUpDate: followUpDate ?? this.followUpDate,
      doctorNotes: doctorNotes ?? this.doctorNotes,
      streakDays: streakDays ?? this.streakDays,
      morningAlarm: morningAlarm ?? this.morningAlarm,
      afternoonAlarm: afternoonAlarm ?? this.afternoonAlarm,
      nightAlarm: nightAlarm ?? this.nightAlarm,
      soundAlerts: soundAlerts ?? this.soundAlerts,
      vibrationAlerts: vibrationAlerts ?? this.vibrationAlerts,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CarePlanUpdateTable extends _is.UpdateTable<CarePlanTable> {
  CarePlanUpdateTable(super.table);

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> rxId(String value) => _is.ColumnValue(
    table.rxId,
    value,
  );

  _is.ColumnValue<String, String> doctorName(String value) => _is.ColumnValue(
    table.doctorName,
    value,
  );

  _is.ColumnValue<String, String> specialty(String value) => _is.ColumnValue(
    table.specialty,
    value,
  );

  _is.ColumnValue<String, String> hospital(String value) => _is.ColumnValue(
    table.hospital,
    value,
  );

  _is.ColumnValue<String, String> opdRoom(String value) => _is.ColumnValue(
    table.opdRoom,
    value,
  );

  _is.ColumnValue<String, String> prescriptionDate(String value) =>
      _is.ColumnValue(
        table.prescriptionDate,
        value,
      );

  _is.ColumnValue<String, String> validTillDate(String value) =>
      _is.ColumnValue(
        table.validTillDate,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> dietRestrictions(
    List<String> value,
  ) => _is.ColumnValue(
    table.dietRestrictions,
    value,
  );

  _is.ColumnValue<String, String> hydrationTarget(String value) =>
      _is.ColumnValue(
        table.hydrationTarget,
        value,
      );

  _is.ColumnValue<String, String> followUpDate(String value) => _is.ColumnValue(
    table.followUpDate,
    value,
  );

  _is.ColumnValue<String, String> doctorNotes(String value) => _is.ColumnValue(
    table.doctorNotes,
    value,
  );

  _is.ColumnValue<int, int> streakDays(int value) => _is.ColumnValue(
    table.streakDays,
    value,
  );

  _is.ColumnValue<String, String> morningAlarm(String value) => _is.ColumnValue(
    table.morningAlarm,
    value,
  );

  _is.ColumnValue<String, String> afternoonAlarm(String value) =>
      _is.ColumnValue(
        table.afternoonAlarm,
        value,
      );

  _is.ColumnValue<String, String> nightAlarm(String value) => _is.ColumnValue(
    table.nightAlarm,
    value,
  );

  _is.ColumnValue<bool, bool> soundAlerts(bool value) => _is.ColumnValue(
    table.soundAlerts,
    value,
  );

  _is.ColumnValue<bool, bool> vibrationAlerts(bool value) => _is.ColumnValue(
    table.vibrationAlerts,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class CarePlanTable extends _is.Table<int?> {
  CarePlanTable({super.tableRelation}) : super(tableName: 'care_plan') {
    updateTable = CarePlanUpdateTable(this);
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    rxId = _is.ColumnString(
      'rxId',
      this,
    );
    doctorName = _is.ColumnString(
      'doctorName',
      this,
    );
    specialty = _is.ColumnString(
      'specialty',
      this,
    );
    hospital = _is.ColumnString(
      'hospital',
      this,
    );
    opdRoom = _is.ColumnString(
      'opdRoom',
      this,
    );
    prescriptionDate = _is.ColumnString(
      'prescriptionDate',
      this,
    );
    validTillDate = _is.ColumnString(
      'validTillDate',
      this,
    );
    dietRestrictions = _is.ColumnSerializable<List<String>>(
      'dietRestrictions',
      this,
    );
    hydrationTarget = _is.ColumnString(
      'hydrationTarget',
      this,
    );
    followUpDate = _is.ColumnString(
      'followUpDate',
      this,
    );
    doctorNotes = _is.ColumnString(
      'doctorNotes',
      this,
    );
    streakDays = _is.ColumnInt(
      'streakDays',
      this,
    );
    morningAlarm = _is.ColumnString(
      'morningAlarm',
      this,
    );
    afternoonAlarm = _is.ColumnString(
      'afternoonAlarm',
      this,
    );
    nightAlarm = _is.ColumnString(
      'nightAlarm',
      this,
    );
    soundAlerts = _is.ColumnBool(
      'soundAlerts',
      this,
    );
    vibrationAlerts = _is.ColumnBool(
      'vibrationAlerts',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final CarePlanUpdateTable updateTable;

  late final _is.ColumnString patientId;

  late final _is.ColumnString rxId;

  late final _is.ColumnString doctorName;

  late final _is.ColumnString specialty;

  late final _is.ColumnString hospital;

  late final _is.ColumnString opdRoom;

  late final _is.ColumnString prescriptionDate;

  late final _is.ColumnString validTillDate;

  late final _is.ColumnSerializable<List<String>> dietRestrictions;

  late final _is.ColumnString hydrationTarget;

  late final _is.ColumnString followUpDate;

  late final _is.ColumnString doctorNotes;

  late final _is.ColumnInt streakDays;

  late final _is.ColumnString morningAlarm;

  late final _is.ColumnString afternoonAlarm;

  late final _is.ColumnString nightAlarm;

  late final _is.ColumnBool soundAlerts;

  late final _is.ColumnBool vibrationAlerts;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    rxId,
    doctorName,
    specialty,
    hospital,
    opdRoom,
    prescriptionDate,
    validTillDate,
    dietRestrictions,
    hydrationTarget,
    followUpDate,
    doctorNotes,
    streakDays,
    morningAlarm,
    afternoonAlarm,
    nightAlarm,
    soundAlerts,
    vibrationAlerts,
    updatedAt,
  ];
}

class CarePlanInclude extends _is.IncludeObject {
  CarePlanInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CarePlan.t;
}

class CarePlanIncludeList extends _is.IncludeList {
  CarePlanIncludeList._({
    _is.WhereExpressionBuilder<CarePlanTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CarePlan.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CarePlan.t;
}

class CarePlanRepository {
  const CarePlanRepository._();

  /// Returns a list of [CarePlan]s matching the given query parameters.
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
  Future<List<CarePlan>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePlanTable>? orderBy,
    _is.OrderByListBuilder<CarePlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CarePlan>(
      where: where?.call(CarePlan.t),
      orderBy: orderBy?.call(CarePlan.t),
      orderByList: orderByList?.call(CarePlan.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CarePlan]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CarePlan.t`.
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
  _ida.Stream<List<CarePlan>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePlanTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePlanTable>? orderBy,
    _is.OrderByListBuilder<CarePlanTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CarePlan>(
      where: where?.call(CarePlan.t),
      orderBy: orderBy?.call(CarePlan.t),
      orderByList: orderByList?.call(CarePlan.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CarePlan] matching the given query parameters.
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
  Future<CarePlan?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePlanTable>? where,
    int? offset,
    _is.OrderByBuilder<CarePlanTable>? orderBy,
    _is.OrderByListBuilder<CarePlanTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CarePlan>(
      where: where?.call(CarePlan.t),
      orderBy: orderBy?.call(CarePlan.t),
      orderByList: orderByList?.call(CarePlan.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CarePlan] by its [id] or null if no such row exists.
  Future<CarePlan?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CarePlan>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CarePlan]s in the list and returns the inserted rows.
  ///
  /// The returned [CarePlan]s will have their `id` fields set.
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
  Future<List<CarePlan>> insert(
    _is.DatabaseSession session,
    List<CarePlan> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CarePlan>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CarePlan] and returns the inserted row.
  ///
  /// The returned [CarePlan] will have its `id` field set.
  Future<CarePlan> insertRow(
    _is.DatabaseSession session,
    CarePlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CarePlan>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CarePlan]s in the list and returns the resulting rows.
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
  /// The returned [CarePlan]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CarePlan>> upsert(
    _is.DatabaseSession session,
    List<CarePlan> rows, {
    required _is.ColumnSelections<CarePlanTable> conflictColumns,
    _is.ColumnSelections<CarePlanTable>? updateColumns,
    _is.WhereExpressionBuilder<CarePlanTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CarePlan>(
      rows,
      conflictColumns: conflictColumns(CarePlan.t),
      updateColumns: updateColumns?.call(CarePlan.t),
      updateWhere: updateWhere?.call(CarePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CarePlan] and returns the resulting row.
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
  /// The returned [CarePlan] will have its `id` field set.
  Future<CarePlan?> upsertRow(
    _is.DatabaseSession session,
    CarePlan row, {
    required _is.ColumnSelections<CarePlanTable> conflictColumns,
    _is.ColumnSelections<CarePlanTable>? updateColumns,
    _is.WhereExpressionBuilder<CarePlanTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CarePlan>(
      row,
      conflictColumns: conflictColumns(CarePlan.t),
      updateColumns: updateColumns?.call(CarePlan.t),
      updateWhere: updateWhere?.call(CarePlan.t),
      transaction: transaction,
    );
  }

  /// Updates all [CarePlan]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CarePlan>> update(
    _is.DatabaseSession session,
    List<CarePlan> rows, {
    _is.ColumnSelections<CarePlanTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CarePlan>(
      rows,
      columns: columns?.call(CarePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CarePlan]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CarePlan> updateRow(
    _is.DatabaseSession session,
    CarePlan row, {
    _is.ColumnSelections<CarePlanTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CarePlan>(
      row,
      columns: columns?.call(CarePlan.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CarePlan] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CarePlan?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CarePlanUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CarePlan>(
      id,
      columnValues: columnValues(CarePlan.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CarePlan]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CarePlan>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CarePlanUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CarePlanTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CarePlanTable>? orderBy,
    _is.OrderByListBuilder<CarePlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CarePlan>(
      columnValues: columnValues(CarePlan.t.updateTable),
      where: where(CarePlan.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CarePlan.t),
      orderByList: orderByList?.call(CarePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CarePlan]s in the list and returns the deleted rows.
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
  Future<List<CarePlan>> delete(
    _is.DatabaseSession session,
    List<CarePlan> rows, {
    _is.OrderByBuilder<CarePlanTable>? orderBy,
    _is.OrderByListBuilder<CarePlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CarePlan>(
      rows,
      orderBy: orderBy?.call(CarePlan.t),
      orderByList: orderByList?.call(CarePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CarePlan].
  Future<CarePlan> deleteRow(
    _is.DatabaseSession session,
    CarePlan row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CarePlan>(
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
  Future<List<CarePlan>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CarePlanTable> where,
    _is.OrderByBuilder<CarePlanTable>? orderBy,
    _is.OrderByListBuilder<CarePlanTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CarePlan>(
      where: where(CarePlan.t),
      orderBy: orderBy?.call(CarePlan.t),
      orderByList: orderByList?.call(CarePlan.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CarePlanTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CarePlan>(
      where: where?.call(CarePlan.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CarePlan] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CarePlanTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CarePlan>(
      where: where(CarePlan.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
