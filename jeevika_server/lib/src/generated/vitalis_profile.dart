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

abstract class VitalisProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  VitalisProfile._({
    this.id,
    required this.patientId,
    required this.yearOfBirth,
    required this.sex,
    this.heightCm,
    this.weightKg,
    this.waistCircumferenceCm,
    required this.diagnosedConditions,
    required this.medications,
    required this.allergies,
    required this.dietPreference,
    required this.activityLimitations,
    required this.goals,
    required this.smokingStatus,
    required this.alcoholIntake,
    required this.clinicianRestrictedExertion,
    required this.onboardingVersion,
    required this.updatedAt,
  });

  factory VitalisProfile({
    int? id,
    required String patientId,
    required int yearOfBirth,
    required String sex,
    double? heightCm,
    double? weightKg,
    double? waistCircumferenceCm,
    required List<String> diagnosedConditions,
    required List<String> medications,
    required List<String> allergies,
    required String dietPreference,
    required List<String> activityLimitations,
    required List<String> goals,
    required String smokingStatus,
    required String alcoholIntake,
    required bool clinicianRestrictedExertion,
    required String onboardingVersion,
    required DateTime updatedAt,
  }) = _VitalisProfileImpl;

  factory VitalisProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return VitalisProfile(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      yearOfBirth: jsonSerialization['yearOfBirth'] as int,
      sex: jsonSerialization['sex'] as String,
      heightCm: (jsonSerialization['heightCm'] as num?)?.toDouble(),
      weightKg: (jsonSerialization['weightKg'] as num?)?.toDouble(),
      waistCircumferenceCm: (jsonSerialization['waistCircumferenceCm'] as num?)
          ?.toDouble(),
      diagnosedConditions: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['diagnosedConditions'],
      ),
      medications: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['medications'],
      ),
      allergies: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['allergies'],
      ),
      dietPreference: jsonSerialization['dietPreference'] as String,
      activityLimitations: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['activityLimitations'],
      ),
      goals: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['goals'],
      ),
      smokingStatus: jsonSerialization['smokingStatus'] as String,
      alcoholIntake: jsonSerialization['alcoholIntake'] as String,
      clinicianRestrictedExertion: _is.BoolJsonExtension.fromJson(
        jsonSerialization['clinicianRestrictedExertion'],
      ),
      onboardingVersion: jsonSerialization['onboardingVersion'] as String,
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = VitalisProfileTable();

  static const db = VitalisProfileRepository._();

  @override
  int? id;

  String patientId;

  int yearOfBirth;

  String sex;

  double? heightCm;

  double? weightKg;

  double? waistCircumferenceCm;

  List<String> diagnosedConditions;

  List<String> medications;

  List<String> allergies;

  String dietPreference;

  List<String> activityLimitations;

  List<String> goals;

  String smokingStatus;

  String alcoholIntake;

  bool clinicianRestrictedExertion;

  String onboardingVersion;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [VitalisProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VitalisProfile copyWith({
    int? id,
    String? patientId,
    int? yearOfBirth,
    String? sex,
    double? heightCm,
    double? weightKg,
    double? waistCircumferenceCm,
    List<String>? diagnosedConditions,
    List<String>? medications,
    List<String>? allergies,
    String? dietPreference,
    List<String>? activityLimitations,
    List<String>? goals,
    String? smokingStatus,
    String? alcoholIntake,
    bool? clinicianRestrictedExertion,
    String? onboardingVersion,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VitalisProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'yearOfBirth': yearOfBirth,
      'sex': sex,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (waistCircumferenceCm != null)
        'waistCircumferenceCm': waistCircumferenceCm,
      'diagnosedConditions': diagnosedConditions.toJson(),
      'medications': medications.toJson(),
      'allergies': allergies.toJson(),
      'dietPreference': dietPreference,
      'activityLimitations': activityLimitations.toJson(),
      'goals': goals.toJson(),
      'smokingStatus': smokingStatus,
      'alcoholIntake': alcoholIntake,
      'clinicianRestrictedExertion': clinicianRestrictedExertion,
      'onboardingVersion': onboardingVersion,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VitalisProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'yearOfBirth': yearOfBirth,
      'sex': sex,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (waistCircumferenceCm != null)
        'waistCircumferenceCm': waistCircumferenceCm,
      'diagnosedConditions': diagnosedConditions.toJson(),
      'medications': medications.toJson(),
      'allergies': allergies.toJson(),
      'dietPreference': dietPreference,
      'activityLimitations': activityLimitations.toJson(),
      'goals': goals.toJson(),
      'smokingStatus': smokingStatus,
      'alcoholIntake': alcoholIntake,
      'clinicianRestrictedExertion': clinicianRestrictedExertion,
      'onboardingVersion': onboardingVersion,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static VitalisProfileInclude include() {
    return VitalisProfileInclude._();
  }

  static VitalisProfileIncludeList includeList({
    _is.WhereExpressionBuilder<VitalisProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisProfileTable>? orderBy,
    _is.OrderByListBuilder<VitalisProfileTable>? orderByList,
    VitalisProfileInclude? include,
  }) {
    return VitalisProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VitalisProfile.t),
      orderByList: orderByList?.call(VitalisProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VitalisProfileImpl extends VitalisProfile {
  _VitalisProfileImpl({
    int? id,
    required String patientId,
    required int yearOfBirth,
    required String sex,
    double? heightCm,
    double? weightKg,
    double? waistCircumferenceCm,
    required List<String> diagnosedConditions,
    required List<String> medications,
    required List<String> allergies,
    required String dietPreference,
    required List<String> activityLimitations,
    required List<String> goals,
    required String smokingStatus,
    required String alcoholIntake,
    required bool clinicianRestrictedExertion,
    required String onboardingVersion,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         yearOfBirth: yearOfBirth,
         sex: sex,
         heightCm: heightCm,
         weightKg: weightKg,
         waistCircumferenceCm: waistCircumferenceCm,
         diagnosedConditions: diagnosedConditions,
         medications: medications,
         allergies: allergies,
         dietPreference: dietPreference,
         activityLimitations: activityLimitations,
         goals: goals,
         smokingStatus: smokingStatus,
         alcoholIntake: alcoholIntake,
         clinicianRestrictedExertion: clinicianRestrictedExertion,
         onboardingVersion: onboardingVersion,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [VitalisProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  VitalisProfile copyWith({
    Object? id = _Undefined,
    String? patientId,
    int? yearOfBirth,
    String? sex,
    Object? heightCm = _Undefined,
    Object? weightKg = _Undefined,
    Object? waistCircumferenceCm = _Undefined,
    List<String>? diagnosedConditions,
    List<String>? medications,
    List<String>? allergies,
    String? dietPreference,
    List<String>? activityLimitations,
    List<String>? goals,
    String? smokingStatus,
    String? alcoholIntake,
    bool? clinicianRestrictedExertion,
    String? onboardingVersion,
    DateTime? updatedAt,
  }) {
    return VitalisProfile(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      yearOfBirth: yearOfBirth ?? this.yearOfBirth,
      sex: sex ?? this.sex,
      heightCm: heightCm is double? ? heightCm : this.heightCm,
      weightKg: weightKg is double? ? weightKg : this.weightKg,
      waistCircumferenceCm: waistCircumferenceCm is double?
          ? waistCircumferenceCm
          : this.waistCircumferenceCm,
      diagnosedConditions:
          diagnosedConditions ??
          this.diagnosedConditions.map((e0) => e0).toList(),
      medications: medications ?? this.medications.map((e0) => e0).toList(),
      allergies: allergies ?? this.allergies.map((e0) => e0).toList(),
      dietPreference: dietPreference ?? this.dietPreference,
      activityLimitations:
          activityLimitations ??
          this.activityLimitations.map((e0) => e0).toList(),
      goals: goals ?? this.goals.map((e0) => e0).toList(),
      smokingStatus: smokingStatus ?? this.smokingStatus,
      alcoholIntake: alcoholIntake ?? this.alcoholIntake,
      clinicianRestrictedExertion:
          clinicianRestrictedExertion ?? this.clinicianRestrictedExertion,
      onboardingVersion: onboardingVersion ?? this.onboardingVersion,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class VitalisProfileUpdateTable extends _is.UpdateTable<VitalisProfileTable> {
  VitalisProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<int, int> yearOfBirth(int value) => _is.ColumnValue(
    table.yearOfBirth,
    value,
  );

  _is.ColumnValue<String, String> sex(String value) => _is.ColumnValue(
    table.sex,
    value,
  );

  _is.ColumnValue<double, double> heightCm(double? value) => _is.ColumnValue(
    table.heightCm,
    value,
  );

  _is.ColumnValue<double, double> weightKg(double? value) => _is.ColumnValue(
    table.weightKg,
    value,
  );

  _is.ColumnValue<double, double> waistCircumferenceCm(double? value) =>
      _is.ColumnValue(
        table.waistCircumferenceCm,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> diagnosedConditions(
    List<String> value,
  ) => _is.ColumnValue(
    table.diagnosedConditions,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> medications(List<String> value) =>
      _is.ColumnValue(
        table.medications,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> allergies(List<String> value) =>
      _is.ColumnValue(
        table.allergies,
        value,
      );

  _is.ColumnValue<String, String> dietPreference(String value) =>
      _is.ColumnValue(
        table.dietPreference,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> activityLimitations(
    List<String> value,
  ) => _is.ColumnValue(
    table.activityLimitations,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> goals(List<String> value) =>
      _is.ColumnValue(
        table.goals,
        value,
      );

  _is.ColumnValue<String, String> smokingStatus(String value) =>
      _is.ColumnValue(
        table.smokingStatus,
        value,
      );

  _is.ColumnValue<String, String> alcoholIntake(String value) =>
      _is.ColumnValue(
        table.alcoholIntake,
        value,
      );

  _is.ColumnValue<bool, bool> clinicianRestrictedExertion(bool value) =>
      _is.ColumnValue(
        table.clinicianRestrictedExertion,
        value,
      );

  _is.ColumnValue<String, String> onboardingVersion(String value) =>
      _is.ColumnValue(
        table.onboardingVersion,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class VitalisProfileTable extends _is.Table<int?> {
  VitalisProfileTable({super.tableRelation})
    : super(tableName: 'vitalis_profile') {
    updateTable = VitalisProfileUpdateTable(this);
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    yearOfBirth = _is.ColumnInt(
      'yearOfBirth',
      this,
    );
    sex = _is.ColumnString(
      'sex',
      this,
    );
    heightCm = _is.ColumnDouble(
      'heightCm',
      this,
    );
    weightKg = _is.ColumnDouble(
      'weightKg',
      this,
    );
    waistCircumferenceCm = _is.ColumnDouble(
      'waistCircumferenceCm',
      this,
    );
    diagnosedConditions = _is.ColumnSerializable<List<String>>(
      'diagnosedConditions',
      this,
    );
    medications = _is.ColumnSerializable<List<String>>(
      'medications',
      this,
    );
    allergies = _is.ColumnSerializable<List<String>>(
      'allergies',
      this,
    );
    dietPreference = _is.ColumnString(
      'dietPreference',
      this,
    );
    activityLimitations = _is.ColumnSerializable<List<String>>(
      'activityLimitations',
      this,
    );
    goals = _is.ColumnSerializable<List<String>>(
      'goals',
      this,
    );
    smokingStatus = _is.ColumnString(
      'smokingStatus',
      this,
    );
    alcoholIntake = _is.ColumnString(
      'alcoholIntake',
      this,
    );
    clinicianRestrictedExertion = _is.ColumnBool(
      'clinicianRestrictedExertion',
      this,
    );
    onboardingVersion = _is.ColumnString(
      'onboardingVersion',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final VitalisProfileUpdateTable updateTable;

  late final _is.ColumnString patientId;

  late final _is.ColumnInt yearOfBirth;

  late final _is.ColumnString sex;

  late final _is.ColumnDouble heightCm;

  late final _is.ColumnDouble weightKg;

  late final _is.ColumnDouble waistCircumferenceCm;

  late final _is.ColumnSerializable<List<String>> diagnosedConditions;

  late final _is.ColumnSerializable<List<String>> medications;

  late final _is.ColumnSerializable<List<String>> allergies;

  late final _is.ColumnString dietPreference;

  late final _is.ColumnSerializable<List<String>> activityLimitations;

  late final _is.ColumnSerializable<List<String>> goals;

  late final _is.ColumnString smokingStatus;

  late final _is.ColumnString alcoholIntake;

  late final _is.ColumnBool clinicianRestrictedExertion;

  late final _is.ColumnString onboardingVersion;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    yearOfBirth,
    sex,
    heightCm,
    weightKg,
    waistCircumferenceCm,
    diagnosedConditions,
    medications,
    allergies,
    dietPreference,
    activityLimitations,
    goals,
    smokingStatus,
    alcoholIntake,
    clinicianRestrictedExertion,
    onboardingVersion,
    updatedAt,
  ];
}

class VitalisProfileInclude extends _is.IncludeObject {
  VitalisProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => VitalisProfile.t;
}

class VitalisProfileIncludeList extends _is.IncludeList {
  VitalisProfileIncludeList._({
    _is.WhereExpressionBuilder<VitalisProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VitalisProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => VitalisProfile.t;
}

class VitalisProfileRepository {
  const VitalisProfileRepository._();

  /// Returns a list of [VitalisProfile]s matching the given query parameters.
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
  Future<List<VitalisProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisProfileTable>? orderBy,
    _is.OrderByListBuilder<VitalisProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VitalisProfile>(
      where: where?.call(VitalisProfile.t),
      orderBy: orderBy?.call(VitalisProfile.t),
      orderByList: orderByList?.call(VitalisProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VitalisProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `VitalisProfile.t`.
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
  _ida.Stream<List<VitalisProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisProfileTable>? orderBy,
    _is.OrderByListBuilder<VitalisProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VitalisProfile>(
      where: where?.call(VitalisProfile.t),
      orderBy: orderBy?.call(VitalisProfile.t),
      orderByList: orderByList?.call(VitalisProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VitalisProfile] matching the given query parameters.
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
  Future<VitalisProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<VitalisProfileTable>? orderBy,
    _is.OrderByListBuilder<VitalisProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VitalisProfile>(
      where: where?.call(VitalisProfile.t),
      orderBy: orderBy?.call(VitalisProfile.t),
      orderByList: orderByList?.call(VitalisProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VitalisProfile] by its [id] or null if no such row exists.
  Future<VitalisProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VitalisProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VitalisProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [VitalisProfile]s will have their `id` fields set.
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
  Future<List<VitalisProfile>> insert(
    _is.DatabaseSession session,
    List<VitalisProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VitalisProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VitalisProfile] and returns the inserted row.
  ///
  /// The returned [VitalisProfile] will have its `id` field set.
  Future<VitalisProfile> insertRow(
    _is.DatabaseSession session,
    VitalisProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VitalisProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VitalisProfile]s in the list and returns the resulting rows.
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
  /// The returned [VitalisProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VitalisProfile>> upsert(
    _is.DatabaseSession session,
    List<VitalisProfile> rows, {
    required _is.ColumnSelections<VitalisProfileTable> conflictColumns,
    _is.ColumnSelections<VitalisProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<VitalisProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VitalisProfile>(
      rows,
      conflictColumns: conflictColumns(VitalisProfile.t),
      updateColumns: updateColumns?.call(VitalisProfile.t),
      updateWhere: updateWhere?.call(VitalisProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VitalisProfile] and returns the resulting row.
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
  /// The returned [VitalisProfile] will have its `id` field set.
  Future<VitalisProfile?> upsertRow(
    _is.DatabaseSession session,
    VitalisProfile row, {
    required _is.ColumnSelections<VitalisProfileTable> conflictColumns,
    _is.ColumnSelections<VitalisProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<VitalisProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VitalisProfile>(
      row,
      conflictColumns: conflictColumns(VitalisProfile.t),
      updateColumns: updateColumns?.call(VitalisProfile.t),
      updateWhere: updateWhere?.call(VitalisProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [VitalisProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VitalisProfile>> update(
    _is.DatabaseSession session,
    List<VitalisProfile> rows, {
    _is.ColumnSelections<VitalisProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VitalisProfile>(
      rows,
      columns: columns?.call(VitalisProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VitalisProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VitalisProfile> updateRow(
    _is.DatabaseSession session,
    VitalisProfile row, {
    _is.ColumnSelections<VitalisProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VitalisProfile>(
      row,
      columns: columns?.call(VitalisProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VitalisProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VitalisProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<VitalisProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VitalisProfile>(
      id,
      columnValues: columnValues(VitalisProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VitalisProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VitalisProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VitalisProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VitalisProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VitalisProfileTable>? orderBy,
    _is.OrderByListBuilder<VitalisProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VitalisProfile>(
      columnValues: columnValues(VitalisProfile.t.updateTable),
      where: where(VitalisProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VitalisProfile.t),
      orderByList: orderByList?.call(VitalisProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VitalisProfile]s in the list and returns the deleted rows.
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
  Future<List<VitalisProfile>> delete(
    _is.DatabaseSession session,
    List<VitalisProfile> rows, {
    _is.OrderByBuilder<VitalisProfileTable>? orderBy,
    _is.OrderByListBuilder<VitalisProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VitalisProfile>(
      rows,
      orderBy: orderBy?.call(VitalisProfile.t),
      orderByList: orderByList?.call(VitalisProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VitalisProfile].
  Future<VitalisProfile> deleteRow(
    _is.DatabaseSession session,
    VitalisProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VitalisProfile>(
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
  Future<List<VitalisProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VitalisProfileTable> where,
    _is.OrderByBuilder<VitalisProfileTable>? orderBy,
    _is.OrderByListBuilder<VitalisProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VitalisProfile>(
      where: where(VitalisProfile.t),
      orderBy: orderBy?.call(VitalisProfile.t),
      orderByList: orderByList?.call(VitalisProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VitalisProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VitalisProfile>(
      where: where?.call(VitalisProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VitalisProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VitalisProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VitalisProfile>(
      where: where(VitalisProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
