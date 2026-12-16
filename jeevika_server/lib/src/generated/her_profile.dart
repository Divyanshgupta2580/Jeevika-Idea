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

abstract class HerProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  HerProfile._({
    this.id,
    required this.patientId,
    required this.yearOfBirth,
    this.menarcheAge,
    required this.isPregnantOrLactating,
    required this.hormonalContraception,
    required this.dietPreference,
    required this.knownConditions,
    required this.mobilityRestrictions,
    required this.allergies,
    required this.lifestyleGoals,
    this.lastPeriodStartDate,
    required this.typicalCycleDays,
    required this.typicalPeriodDays,
    required this.cycleRegularity,
    required this.primaryGoal,
    required this.pcodSymptoms,
    required this.updatedAt,
  });

  factory HerProfile({
    int? id,
    required String patientId,
    required int yearOfBirth,
    int? menarcheAge,
    required bool isPregnantOrLactating,
    required bool hormonalContraception,
    required String dietPreference,
    required List<String> knownConditions,
    required List<String> mobilityRestrictions,
    required List<String> allergies,
    required List<String> lifestyleGoals,
    String? lastPeriodStartDate,
    required int typicalCycleDays,
    required int typicalPeriodDays,
    required String cycleRegularity,
    required String primaryGoal,
    required List<String> pcodSymptoms,
    required DateTime updatedAt,
  }) = _HerProfileImpl;

  factory HerProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return HerProfile(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      yearOfBirth: jsonSerialization['yearOfBirth'] as int,
      menarcheAge: jsonSerialization['menarcheAge'] as int?,
      isPregnantOrLactating: _is.BoolJsonExtension.fromJson(
        jsonSerialization['isPregnantOrLactating'],
      ),
      hormonalContraception: _is.BoolJsonExtension.fromJson(
        jsonSerialization['hormonalContraception'],
      ),
      dietPreference: jsonSerialization['dietPreference'] as String,
      knownConditions: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['knownConditions'],
      ),
      mobilityRestrictions: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['mobilityRestrictions'],
      ),
      allergies: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['allergies'],
      ),
      lifestyleGoals: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['lifestyleGoals'],
      ),
      lastPeriodStartDate: jsonSerialization['lastPeriodStartDate'] as String?,
      typicalCycleDays: jsonSerialization['typicalCycleDays'] as int,
      typicalPeriodDays: jsonSerialization['typicalPeriodDays'] as int,
      cycleRegularity: jsonSerialization['cycleRegularity'] as String,
      primaryGoal: jsonSerialization['primaryGoal'] as String,
      pcodSymptoms: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['pcodSymptoms'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = HerProfileTable();

  static const db = HerProfileRepository._();

  @override
  int? id;

  String patientId;

  int yearOfBirth;

  int? menarcheAge;

  bool isPregnantOrLactating;

  bool hormonalContraception;

  String dietPreference;

  List<String> knownConditions;

  List<String> mobilityRestrictions;

  List<String> allergies;

  List<String> lifestyleGoals;

  String? lastPeriodStartDate;

  int typicalCycleDays;

  int typicalPeriodDays;

  String cycleRegularity;

  String primaryGoal;

  List<String> pcodSymptoms;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [HerProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  HerProfile copyWith({
    int? id,
    String? patientId,
    int? yearOfBirth,
    int? menarcheAge,
    bool? isPregnantOrLactating,
    bool? hormonalContraception,
    String? dietPreference,
    List<String>? knownConditions,
    List<String>? mobilityRestrictions,
    List<String>? allergies,
    List<String>? lifestyleGoals,
    String? lastPeriodStartDate,
    int? typicalCycleDays,
    int? typicalPeriodDays,
    String? cycleRegularity,
    String? primaryGoal,
    List<String>? pcodSymptoms,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HerProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'yearOfBirth': yearOfBirth,
      if (menarcheAge != null) 'menarcheAge': menarcheAge,
      'isPregnantOrLactating': isPregnantOrLactating,
      'hormonalContraception': hormonalContraception,
      'dietPreference': dietPreference,
      'knownConditions': knownConditions.toJson(),
      'mobilityRestrictions': mobilityRestrictions.toJson(),
      'allergies': allergies.toJson(),
      'lifestyleGoals': lifestyleGoals.toJson(),
      if (lastPeriodStartDate != null)
        'lastPeriodStartDate': lastPeriodStartDate,
      'typicalCycleDays': typicalCycleDays,
      'typicalPeriodDays': typicalPeriodDays,
      'cycleRegularity': cycleRegularity,
      'primaryGoal': primaryGoal,
      'pcodSymptoms': pcodSymptoms.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HerProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'yearOfBirth': yearOfBirth,
      if (menarcheAge != null) 'menarcheAge': menarcheAge,
      'isPregnantOrLactating': isPregnantOrLactating,
      'hormonalContraception': hormonalContraception,
      'dietPreference': dietPreference,
      'knownConditions': knownConditions.toJson(),
      'mobilityRestrictions': mobilityRestrictions.toJson(),
      'allergies': allergies.toJson(),
      'lifestyleGoals': lifestyleGoals.toJson(),
      if (lastPeriodStartDate != null)
        'lastPeriodStartDate': lastPeriodStartDate,
      'typicalCycleDays': typicalCycleDays,
      'typicalPeriodDays': typicalPeriodDays,
      'cycleRegularity': cycleRegularity,
      'primaryGoal': primaryGoal,
      'pcodSymptoms': pcodSymptoms.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  static HerProfileInclude include() {
    return HerProfileInclude._();
  }

  static HerProfileIncludeList includeList({
    _is.WhereExpressionBuilder<HerProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerProfileTable>? orderBy,
    _is.OrderByListBuilder<HerProfileTable>? orderByList,
    HerProfileInclude? include,
  }) {
    return HerProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerProfile.t),
      orderByList: orderByList?.call(HerProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HerProfileImpl extends HerProfile {
  _HerProfileImpl({
    int? id,
    required String patientId,
    required int yearOfBirth,
    int? menarcheAge,
    required bool isPregnantOrLactating,
    required bool hormonalContraception,
    required String dietPreference,
    required List<String> knownConditions,
    required List<String> mobilityRestrictions,
    required List<String> allergies,
    required List<String> lifestyleGoals,
    String? lastPeriodStartDate,
    required int typicalCycleDays,
    required int typicalPeriodDays,
    required String cycleRegularity,
    required String primaryGoal,
    required List<String> pcodSymptoms,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         yearOfBirth: yearOfBirth,
         menarcheAge: menarcheAge,
         isPregnantOrLactating: isPregnantOrLactating,
         hormonalContraception: hormonalContraception,
         dietPreference: dietPreference,
         knownConditions: knownConditions,
         mobilityRestrictions: mobilityRestrictions,
         allergies: allergies,
         lifestyleGoals: lifestyleGoals,
         lastPeriodStartDate: lastPeriodStartDate,
         typicalCycleDays: typicalCycleDays,
         typicalPeriodDays: typicalPeriodDays,
         cycleRegularity: cycleRegularity,
         primaryGoal: primaryGoal,
         pcodSymptoms: pcodSymptoms,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [HerProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  HerProfile copyWith({
    Object? id = _Undefined,
    String? patientId,
    int? yearOfBirth,
    Object? menarcheAge = _Undefined,
    bool? isPregnantOrLactating,
    bool? hormonalContraception,
    String? dietPreference,
    List<String>? knownConditions,
    List<String>? mobilityRestrictions,
    List<String>? allergies,
    List<String>? lifestyleGoals,
    Object? lastPeriodStartDate = _Undefined,
    int? typicalCycleDays,
    int? typicalPeriodDays,
    String? cycleRegularity,
    String? primaryGoal,
    List<String>? pcodSymptoms,
    DateTime? updatedAt,
  }) {
    return HerProfile(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      yearOfBirth: yearOfBirth ?? this.yearOfBirth,
      menarcheAge: menarcheAge is int? ? menarcheAge : this.menarcheAge,
      isPregnantOrLactating:
          isPregnantOrLactating ?? this.isPregnantOrLactating,
      hormonalContraception:
          hormonalContraception ?? this.hormonalContraception,
      dietPreference: dietPreference ?? this.dietPreference,
      knownConditions:
          knownConditions ?? this.knownConditions.map((e0) => e0).toList(),
      mobilityRestrictions:
          mobilityRestrictions ??
          this.mobilityRestrictions.map((e0) => e0).toList(),
      allergies: allergies ?? this.allergies.map((e0) => e0).toList(),
      lifestyleGoals:
          lifestyleGoals ?? this.lifestyleGoals.map((e0) => e0).toList(),
      lastPeriodStartDate: lastPeriodStartDate is String?
          ? lastPeriodStartDate
          : this.lastPeriodStartDate,
      typicalCycleDays: typicalCycleDays ?? this.typicalCycleDays,
      typicalPeriodDays: typicalPeriodDays ?? this.typicalPeriodDays,
      cycleRegularity: cycleRegularity ?? this.cycleRegularity,
      primaryGoal: primaryGoal ?? this.primaryGoal,
      pcodSymptoms: pcodSymptoms ?? this.pcodSymptoms.map((e0) => e0).toList(),
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class HerProfileUpdateTable extends _is.UpdateTable<HerProfileTable> {
  HerProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<int, int> yearOfBirth(int value) => _is.ColumnValue(
    table.yearOfBirth,
    value,
  );

  _is.ColumnValue<int, int> menarcheAge(int? value) => _is.ColumnValue(
    table.menarcheAge,
    value,
  );

  _is.ColumnValue<bool, bool> isPregnantOrLactating(bool value) =>
      _is.ColumnValue(
        table.isPregnantOrLactating,
        value,
      );

  _is.ColumnValue<bool, bool> hormonalContraception(bool value) =>
      _is.ColumnValue(
        table.hormonalContraception,
        value,
      );

  _is.ColumnValue<String, String> dietPreference(String value) =>
      _is.ColumnValue(
        table.dietPreference,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> knownConditions(
    List<String> value,
  ) => _is.ColumnValue(
    table.knownConditions,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> mobilityRestrictions(
    List<String> value,
  ) => _is.ColumnValue(
    table.mobilityRestrictions,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> allergies(List<String> value) =>
      _is.ColumnValue(
        table.allergies,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> lifestyleGoals(
    List<String> value,
  ) => _is.ColumnValue(
    table.lifestyleGoals,
    value,
  );

  _is.ColumnValue<String, String> lastPeriodStartDate(String? value) =>
      _is.ColumnValue(
        table.lastPeriodStartDate,
        value,
      );

  _is.ColumnValue<int, int> typicalCycleDays(int value) => _is.ColumnValue(
    table.typicalCycleDays,
    value,
  );

  _is.ColumnValue<int, int> typicalPeriodDays(int value) => _is.ColumnValue(
    table.typicalPeriodDays,
    value,
  );

  _is.ColumnValue<String, String> cycleRegularity(String value) =>
      _is.ColumnValue(
        table.cycleRegularity,
        value,
      );

  _is.ColumnValue<String, String> primaryGoal(String value) => _is.ColumnValue(
    table.primaryGoal,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> pcodSymptoms(
    List<String> value,
  ) => _is.ColumnValue(
    table.pcodSymptoms,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class HerProfileTable extends _is.Table<int?> {
  HerProfileTable({super.tableRelation}) : super(tableName: 'her_profile') {
    updateTable = HerProfileUpdateTable(this);
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    yearOfBirth = _is.ColumnInt(
      'yearOfBirth',
      this,
    );
    menarcheAge = _is.ColumnInt(
      'menarcheAge',
      this,
    );
    isPregnantOrLactating = _is.ColumnBool(
      'isPregnantOrLactating',
      this,
    );
    hormonalContraception = _is.ColumnBool(
      'hormonalContraception',
      this,
    );
    dietPreference = _is.ColumnString(
      'dietPreference',
      this,
    );
    knownConditions = _is.ColumnSerializable<List<String>>(
      'knownConditions',
      this,
    );
    mobilityRestrictions = _is.ColumnSerializable<List<String>>(
      'mobilityRestrictions',
      this,
    );
    allergies = _is.ColumnSerializable<List<String>>(
      'allergies',
      this,
    );
    lifestyleGoals = _is.ColumnSerializable<List<String>>(
      'lifestyleGoals',
      this,
    );
    lastPeriodStartDate = _is.ColumnString(
      'lastPeriodStartDate',
      this,
    );
    typicalCycleDays = _is.ColumnInt(
      'typicalCycleDays',
      this,
    );
    typicalPeriodDays = _is.ColumnInt(
      'typicalPeriodDays',
      this,
    );
    cycleRegularity = _is.ColumnString(
      'cycleRegularity',
      this,
    );
    primaryGoal = _is.ColumnString(
      'primaryGoal',
      this,
    );
    pcodSymptoms = _is.ColumnSerializable<List<String>>(
      'pcodSymptoms',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final HerProfileUpdateTable updateTable;

  late final _is.ColumnString patientId;

  late final _is.ColumnInt yearOfBirth;

  late final _is.ColumnInt menarcheAge;

  late final _is.ColumnBool isPregnantOrLactating;

  late final _is.ColumnBool hormonalContraception;

  late final _is.ColumnString dietPreference;

  late final _is.ColumnSerializable<List<String>> knownConditions;

  late final _is.ColumnSerializable<List<String>> mobilityRestrictions;

  late final _is.ColumnSerializable<List<String>> allergies;

  late final _is.ColumnSerializable<List<String>> lifestyleGoals;

  late final _is.ColumnString lastPeriodStartDate;

  late final _is.ColumnInt typicalCycleDays;

  late final _is.ColumnInt typicalPeriodDays;

  late final _is.ColumnString cycleRegularity;

  late final _is.ColumnString primaryGoal;

  late final _is.ColumnSerializable<List<String>> pcodSymptoms;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    yearOfBirth,
    menarcheAge,
    isPregnantOrLactating,
    hormonalContraception,
    dietPreference,
    knownConditions,
    mobilityRestrictions,
    allergies,
    lifestyleGoals,
    lastPeriodStartDate,
    typicalCycleDays,
    typicalPeriodDays,
    cycleRegularity,
    primaryGoal,
    pcodSymptoms,
    updatedAt,
  ];
}

class HerProfileInclude extends _is.IncludeObject {
  HerProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => HerProfile.t;
}

class HerProfileIncludeList extends _is.IncludeList {
  HerProfileIncludeList._({
    _is.WhereExpressionBuilder<HerProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(HerProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => HerProfile.t;
}

class HerProfileRepository {
  const HerProfileRepository._();

  /// Returns a list of [HerProfile]s matching the given query parameters.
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
  Future<List<HerProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerProfileTable>? orderBy,
    _is.OrderByListBuilder<HerProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<HerProfile>(
      where: where?.call(HerProfile.t),
      orderBy: orderBy?.call(HerProfile.t),
      orderByList: orderByList?.call(HerProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [HerProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `HerProfile.t`.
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
  _ida.Stream<List<HerProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerProfileTable>? orderBy,
    _is.OrderByListBuilder<HerProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<HerProfile>(
      where: where?.call(HerProfile.t),
      orderBy: orderBy?.call(HerProfile.t),
      orderByList: orderByList?.call(HerProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [HerProfile] matching the given query parameters.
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
  Future<HerProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<HerProfileTable>? orderBy,
    _is.OrderByListBuilder<HerProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<HerProfile>(
      where: where?.call(HerProfile.t),
      orderBy: orderBy?.call(HerProfile.t),
      orderByList: orderByList?.call(HerProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [HerProfile] by its [id] or null if no such row exists.
  Future<HerProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<HerProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [HerProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [HerProfile]s will have their `id` fields set.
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
  Future<List<HerProfile>> insert(
    _is.DatabaseSession session,
    List<HerProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<HerProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [HerProfile] and returns the inserted row.
  ///
  /// The returned [HerProfile] will have its `id` field set.
  Future<HerProfile> insertRow(
    _is.DatabaseSession session,
    HerProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<HerProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [HerProfile]s in the list and returns the resulting rows.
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
  /// The returned [HerProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerProfile>> upsert(
    _is.DatabaseSession session,
    List<HerProfile> rows, {
    required _is.ColumnSelections<HerProfileTable> conflictColumns,
    _is.ColumnSelections<HerProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<HerProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<HerProfile>(
      rows,
      conflictColumns: conflictColumns(HerProfile.t),
      updateColumns: updateColumns?.call(HerProfile.t),
      updateWhere: updateWhere?.call(HerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [HerProfile] and returns the resulting row.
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
  /// The returned [HerProfile] will have its `id` field set.
  Future<HerProfile?> upsertRow(
    _is.DatabaseSession session,
    HerProfile row, {
    required _is.ColumnSelections<HerProfileTable> conflictColumns,
    _is.ColumnSelections<HerProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<HerProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<HerProfile>(
      row,
      conflictColumns: conflictColumns(HerProfile.t),
      updateColumns: updateColumns?.call(HerProfile.t),
      updateWhere: updateWhere?.call(HerProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [HerProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerProfile>> update(
    _is.DatabaseSession session,
    List<HerProfile> rows, {
    _is.ColumnSelections<HerProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<HerProfile>(
      rows,
      columns: columns?.call(HerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [HerProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<HerProfile> updateRow(
    _is.DatabaseSession session,
    HerProfile row, {
    _is.ColumnSelections<HerProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<HerProfile>(
      row,
      columns: columns?.call(HerProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [HerProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<HerProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<HerProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<HerProfile>(
      id,
      columnValues: columnValues(HerProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [HerProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<HerProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<HerProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<HerProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<HerProfileTable>? orderBy,
    _is.OrderByListBuilder<HerProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<HerProfile>(
      columnValues: columnValues(HerProfile.t.updateTable),
      where: where(HerProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(HerProfile.t),
      orderByList: orderByList?.call(HerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [HerProfile]s in the list and returns the deleted rows.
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
  Future<List<HerProfile>> delete(
    _is.DatabaseSession session,
    List<HerProfile> rows, {
    _is.OrderByBuilder<HerProfileTable>? orderBy,
    _is.OrderByListBuilder<HerProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<HerProfile>(
      rows,
      orderBy: orderBy?.call(HerProfile.t),
      orderByList: orderByList?.call(HerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [HerProfile].
  Future<HerProfile> deleteRow(
    _is.DatabaseSession session,
    HerProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<HerProfile>(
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
  Future<List<HerProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerProfileTable> where,
    _is.OrderByBuilder<HerProfileTable>? orderBy,
    _is.OrderByListBuilder<HerProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<HerProfile>(
      where: where(HerProfile.t),
      orderBy: orderBy?.call(HerProfile.t),
      orderByList: orderByList?.call(HerProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<HerProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<HerProfile>(
      where: where?.call(HerProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [HerProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<HerProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<HerProfile>(
      where: where(HerProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
