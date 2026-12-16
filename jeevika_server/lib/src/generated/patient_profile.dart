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

abstract class PatientProfile
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  PatientProfile._({
    this.id,
    required this.patientId,
    required this.name,
    required this.phone,
    this.email,
    required this.dob,
    required this.sex,
    this.bloodGroup,
    this.heightCm,
    this.weightKg,
    this.waistCircumferenceCm,
    this.abhaNumber,
    this.emergencyContact,
    this.address,
    required this.chronicConditions,
    required this.allergies,
    required this.medications,
    required this.primaryDosha,
    required this.secondaryDosha,
    required this.prakritiSummary,
    required this.agniType,
    required this.dietPreference,
    required this.sleepHours,
    required this.stressLevel,
    required this.primaryFocus,
    required this.themeMode,
    required this.language,
    required this.onboardingComplete,
    required this.updatedAt,
  });

  factory PatientProfile({
    int? id,
    required String patientId,
    required String name,
    required String phone,
    String? email,
    required String dob,
    required String sex,
    String? bloodGroup,
    double? heightCm,
    double? weightKg,
    double? waistCircumferenceCm,
    String? abhaNumber,
    String? emergencyContact,
    String? address,
    required List<String> chronicConditions,
    required List<String> allergies,
    required List<String> medications,
    required String primaryDosha,
    required String secondaryDosha,
    required String prakritiSummary,
    required String agniType,
    required String dietPreference,
    required double sleepHours,
    required int stressLevel,
    required String primaryFocus,
    required String themeMode,
    required String language,
    required bool onboardingComplete,
    required DateTime updatedAt,
  }) = _PatientProfileImpl;

  factory PatientProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientProfile(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      dob: jsonSerialization['dob'] as String,
      sex: jsonSerialization['sex'] as String,
      bloodGroup: jsonSerialization['bloodGroup'] as String?,
      heightCm: (jsonSerialization['heightCm'] as num?)?.toDouble(),
      weightKg: (jsonSerialization['weightKg'] as num?)?.toDouble(),
      waistCircumferenceCm: (jsonSerialization['waistCircumferenceCm'] as num?)
          ?.toDouble(),
      abhaNumber: jsonSerialization['abhaNumber'] as String?,
      emergencyContact: jsonSerialization['emergencyContact'] as String?,
      address: jsonSerialization['address'] as String?,
      chronicConditions: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['chronicConditions'],
      ),
      allergies: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['allergies'],
      ),
      medications: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['medications'],
      ),
      primaryDosha: jsonSerialization['primaryDosha'] as String,
      secondaryDosha: jsonSerialization['secondaryDosha'] as String,
      prakritiSummary: jsonSerialization['prakritiSummary'] as String,
      agniType: jsonSerialization['agniType'] as String,
      dietPreference: jsonSerialization['dietPreference'] as String,
      sleepHours: (jsonSerialization['sleepHours'] as num).toDouble(),
      stressLevel: jsonSerialization['stressLevel'] as int,
      primaryFocus: jsonSerialization['primaryFocus'] as String,
      themeMode: jsonSerialization['themeMode'] as String,
      language: jsonSerialization['language'] as String,
      onboardingComplete: _is.BoolJsonExtension.fromJson(
        jsonSerialization['onboardingComplete'],
      ),
      updatedAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  static final t = PatientProfileTable();

  static const db = PatientProfileRepository._();

  @override
  int? id;

  String patientId;

  String name;

  String phone;

  String? email;

  String dob;

  String sex;

  String? bloodGroup;

  double? heightCm;

  double? weightKg;

  double? waistCircumferenceCm;

  String? abhaNumber;

  String? emergencyContact;

  String? address;

  List<String> chronicConditions;

  List<String> allergies;

  List<String> medications;

  String primaryDosha;

  String secondaryDosha;

  String prakritiSummary;

  String agniType;

  String dietPreference;

  double sleepHours;

  int stressLevel;

  String primaryFocus;

  String themeMode;

  String language;

  bool onboardingComplete;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [PatientProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  PatientProfile copyWith({
    int? id,
    String? patientId,
    String? name,
    String? phone,
    String? email,
    String? dob,
    String? sex,
    String? bloodGroup,
    double? heightCm,
    double? weightKg,
    double? waistCircumferenceCm,
    String? abhaNumber,
    String? emergencyContact,
    String? address,
    List<String>? chronicConditions,
    List<String>? allergies,
    List<String>? medications,
    String? primaryDosha,
    String? secondaryDosha,
    String? prakritiSummary,
    String? agniType,
    String? dietPreference,
    double? sleepHours,
    int? stressLevel,
    String? primaryFocus,
    String? themeMode,
    String? language,
    bool? onboardingComplete,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      'dob': dob,
      'sex': sex,
      if (bloodGroup != null) 'bloodGroup': bloodGroup,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (waistCircumferenceCm != null)
        'waistCircumferenceCm': waistCircumferenceCm,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      if (emergencyContact != null) 'emergencyContact': emergencyContact,
      if (address != null) 'address': address,
      'chronicConditions': chronicConditions.toJson(),
      'allergies': allergies.toJson(),
      'medications': medications.toJson(),
      'primaryDosha': primaryDosha,
      'secondaryDosha': secondaryDosha,
      'prakritiSummary': prakritiSummary,
      'agniType': agniType,
      'dietPreference': dietPreference,
      'sleepHours': sleepHours,
      'stressLevel': stressLevel,
      'primaryFocus': primaryFocus,
      'themeMode': themeMode,
      'language': language,
      'onboardingComplete': onboardingComplete,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientProfile',
      if (id != null) 'id': id,
      'patientId': patientId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      'dob': dob,
      'sex': sex,
      if (bloodGroup != null) 'bloodGroup': bloodGroup,
      if (heightCm != null) 'heightCm': heightCm,
      if (weightKg != null) 'weightKg': weightKg,
      if (waistCircumferenceCm != null)
        'waistCircumferenceCm': waistCircumferenceCm,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      if (emergencyContact != null) 'emergencyContact': emergencyContact,
      if (address != null) 'address': address,
      'chronicConditions': chronicConditions.toJson(),
      'allergies': allergies.toJson(),
      'medications': medications.toJson(),
      'primaryDosha': primaryDosha,
      'secondaryDosha': secondaryDosha,
      'prakritiSummary': prakritiSummary,
      'agniType': agniType,
      'dietPreference': dietPreference,
      'sleepHours': sleepHours,
      'stressLevel': stressLevel,
      'primaryFocus': primaryFocus,
      'themeMode': themeMode,
      'language': language,
      'onboardingComplete': onboardingComplete,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static PatientProfileInclude include() {
    return PatientProfileInclude._();
  }

  static PatientProfileIncludeList includeList({
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    PatientProfileInclude? include,
  }) {
    return PatientProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientProfileImpl extends PatientProfile {
  _PatientProfileImpl({
    int? id,
    required String patientId,
    required String name,
    required String phone,
    String? email,
    required String dob,
    required String sex,
    String? bloodGroup,
    double? heightCm,
    double? weightKg,
    double? waistCircumferenceCm,
    String? abhaNumber,
    String? emergencyContact,
    String? address,
    required List<String> chronicConditions,
    required List<String> allergies,
    required List<String> medications,
    required String primaryDosha,
    required String secondaryDosha,
    required String prakritiSummary,
    required String agniType,
    required String dietPreference,
    required double sleepHours,
    required int stressLevel,
    required String primaryFocus,
    required String themeMode,
    required String language,
    required bool onboardingComplete,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         name: name,
         phone: phone,
         email: email,
         dob: dob,
         sex: sex,
         bloodGroup: bloodGroup,
         heightCm: heightCm,
         weightKg: weightKg,
         waistCircumferenceCm: waistCircumferenceCm,
         abhaNumber: abhaNumber,
         emergencyContact: emergencyContact,
         address: address,
         chronicConditions: chronicConditions,
         allergies: allergies,
         medications: medications,
         primaryDosha: primaryDosha,
         secondaryDosha: secondaryDosha,
         prakritiSummary: prakritiSummary,
         agniType: agniType,
         dietPreference: dietPreference,
         sleepHours: sleepHours,
         stressLevel: stressLevel,
         primaryFocus: primaryFocus,
         themeMode: themeMode,
         language: language,
         onboardingComplete: onboardingComplete,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PatientProfile]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  PatientProfile copyWith({
    Object? id = _Undefined,
    String? patientId,
    String? name,
    String? phone,
    Object? email = _Undefined,
    String? dob,
    String? sex,
    Object? bloodGroup = _Undefined,
    Object? heightCm = _Undefined,
    Object? weightKg = _Undefined,
    Object? waistCircumferenceCm = _Undefined,
    Object? abhaNumber = _Undefined,
    Object? emergencyContact = _Undefined,
    Object? address = _Undefined,
    List<String>? chronicConditions,
    List<String>? allergies,
    List<String>? medications,
    String? primaryDosha,
    String? secondaryDosha,
    String? prakritiSummary,
    String? agniType,
    String? dietPreference,
    double? sleepHours,
    int? stressLevel,
    String? primaryFocus,
    String? themeMode,
    String? language,
    bool? onboardingComplete,
    DateTime? updatedAt,
  }) {
    return PatientProfile(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      dob: dob ?? this.dob,
      sex: sex ?? this.sex,
      bloodGroup: bloodGroup is String? ? bloodGroup : this.bloodGroup,
      heightCm: heightCm is double? ? heightCm : this.heightCm,
      weightKg: weightKg is double? ? weightKg : this.weightKg,
      waistCircumferenceCm: waistCircumferenceCm is double?
          ? waistCircumferenceCm
          : this.waistCircumferenceCm,
      abhaNumber: abhaNumber is String? ? abhaNumber : this.abhaNumber,
      emergencyContact: emergencyContact is String?
          ? emergencyContact
          : this.emergencyContact,
      address: address is String? ? address : this.address,
      chronicConditions:
          chronicConditions ?? this.chronicConditions.map((e0) => e0).toList(),
      allergies: allergies ?? this.allergies.map((e0) => e0).toList(),
      medications: medications ?? this.medications.map((e0) => e0).toList(),
      primaryDosha: primaryDosha ?? this.primaryDosha,
      secondaryDosha: secondaryDosha ?? this.secondaryDosha,
      prakritiSummary: prakritiSummary ?? this.prakritiSummary,
      agniType: agniType ?? this.agniType,
      dietPreference: dietPreference ?? this.dietPreference,
      sleepHours: sleepHours ?? this.sleepHours,
      stressLevel: stressLevel ?? this.stressLevel,
      primaryFocus: primaryFocus ?? this.primaryFocus,
      themeMode: themeMode ?? this.themeMode,
      language: language ?? this.language,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PatientProfileUpdateTable extends _is.UpdateTable<PatientProfileTable> {
  PatientProfileUpdateTable(super.table);

  _is.ColumnValue<String, String> patientId(String value) => _is.ColumnValue(
    table.patientId,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> phone(String value) => _is.ColumnValue(
    table.phone,
    value,
  );

  _is.ColumnValue<String, String> email(String? value) => _is.ColumnValue(
    table.email,
    value,
  );

  _is.ColumnValue<String, String> dob(String value) => _is.ColumnValue(
    table.dob,
    value,
  );

  _is.ColumnValue<String, String> sex(String value) => _is.ColumnValue(
    table.sex,
    value,
  );

  _is.ColumnValue<String, String> bloodGroup(String? value) => _is.ColumnValue(
    table.bloodGroup,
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

  _is.ColumnValue<String, String> abhaNumber(String? value) => _is.ColumnValue(
    table.abhaNumber,
    value,
  );

  _is.ColumnValue<String, String> emergencyContact(String? value) =>
      _is.ColumnValue(
        table.emergencyContact,
        value,
      );

  _is.ColumnValue<String, String> address(String? value) => _is.ColumnValue(
    table.address,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> chronicConditions(
    List<String> value,
  ) => _is.ColumnValue(
    table.chronicConditions,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> allergies(List<String> value) =>
      _is.ColumnValue(
        table.allergies,
        value,
      );

  _is.ColumnValue<List<String>, List<String>> medications(List<String> value) =>
      _is.ColumnValue(
        table.medications,
        value,
      );

  _is.ColumnValue<String, String> primaryDosha(String value) => _is.ColumnValue(
    table.primaryDosha,
    value,
  );

  _is.ColumnValue<String, String> secondaryDosha(String value) =>
      _is.ColumnValue(
        table.secondaryDosha,
        value,
      );

  _is.ColumnValue<String, String> prakritiSummary(String value) =>
      _is.ColumnValue(
        table.prakritiSummary,
        value,
      );

  _is.ColumnValue<String, String> agniType(String value) => _is.ColumnValue(
    table.agniType,
    value,
  );

  _is.ColumnValue<String, String> dietPreference(String value) =>
      _is.ColumnValue(
        table.dietPreference,
        value,
      );

  _is.ColumnValue<double, double> sleepHours(double value) => _is.ColumnValue(
    table.sleepHours,
    value,
  );

  _is.ColumnValue<int, int> stressLevel(int value) => _is.ColumnValue(
    table.stressLevel,
    value,
  );

  _is.ColumnValue<String, String> primaryFocus(String value) => _is.ColumnValue(
    table.primaryFocus,
    value,
  );

  _is.ColumnValue<String, String> themeMode(String value) => _is.ColumnValue(
    table.themeMode,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<bool, bool> onboardingComplete(bool value) => _is.ColumnValue(
    table.onboardingComplete,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class PatientProfileTable extends _is.Table<int?> {
  PatientProfileTable({super.tableRelation})
    : super(tableName: 'patient_profile') {
    updateTable = PatientProfileUpdateTable(this);
    patientId = _is.ColumnString(
      'patientId',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    phone = _is.ColumnString(
      'phone',
      this,
    );
    email = _is.ColumnString(
      'email',
      this,
    );
    dob = _is.ColumnString(
      'dob',
      this,
    );
    sex = _is.ColumnString(
      'sex',
      this,
    );
    bloodGroup = _is.ColumnString(
      'bloodGroup',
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
    abhaNumber = _is.ColumnString(
      'abhaNumber',
      this,
    );
    emergencyContact = _is.ColumnString(
      'emergencyContact',
      this,
    );
    address = _is.ColumnString(
      'address',
      this,
    );
    chronicConditions = _is.ColumnSerializable<List<String>>(
      'chronicConditions',
      this,
    );
    allergies = _is.ColumnSerializable<List<String>>(
      'allergies',
      this,
    );
    medications = _is.ColumnSerializable<List<String>>(
      'medications',
      this,
    );
    primaryDosha = _is.ColumnString(
      'primaryDosha',
      this,
    );
    secondaryDosha = _is.ColumnString(
      'secondaryDosha',
      this,
    );
    prakritiSummary = _is.ColumnString(
      'prakritiSummary',
      this,
    );
    agniType = _is.ColumnString(
      'agniType',
      this,
    );
    dietPreference = _is.ColumnString(
      'dietPreference',
      this,
    );
    sleepHours = _is.ColumnDouble(
      'sleepHours',
      this,
    );
    stressLevel = _is.ColumnInt(
      'stressLevel',
      this,
    );
    primaryFocus = _is.ColumnString(
      'primaryFocus',
      this,
    );
    themeMode = _is.ColumnString(
      'themeMode',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    onboardingComplete = _is.ColumnBool(
      'onboardingComplete',
      this,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
    );
  }

  late final PatientProfileUpdateTable updateTable;

  late final _is.ColumnString patientId;

  late final _is.ColumnString name;

  late final _is.ColumnString phone;

  late final _is.ColumnString email;

  late final _is.ColumnString dob;

  late final _is.ColumnString sex;

  late final _is.ColumnString bloodGroup;

  late final _is.ColumnDouble heightCm;

  late final _is.ColumnDouble weightKg;

  late final _is.ColumnDouble waistCircumferenceCm;

  late final _is.ColumnString abhaNumber;

  late final _is.ColumnString emergencyContact;

  late final _is.ColumnString address;

  late final _is.ColumnSerializable<List<String>> chronicConditions;

  late final _is.ColumnSerializable<List<String>> allergies;

  late final _is.ColumnSerializable<List<String>> medications;

  late final _is.ColumnString primaryDosha;

  late final _is.ColumnString secondaryDosha;

  late final _is.ColumnString prakritiSummary;

  late final _is.ColumnString agniType;

  late final _is.ColumnString dietPreference;

  late final _is.ColumnDouble sleepHours;

  late final _is.ColumnInt stressLevel;

  late final _is.ColumnString primaryFocus;

  late final _is.ColumnString themeMode;

  late final _is.ColumnString language;

  late final _is.ColumnBool onboardingComplete;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    patientId,
    name,
    phone,
    email,
    dob,
    sex,
    bloodGroup,
    heightCm,
    weightKg,
    waistCircumferenceCm,
    abhaNumber,
    emergencyContact,
    address,
    chronicConditions,
    allergies,
    medications,
    primaryDosha,
    secondaryDosha,
    prakritiSummary,
    agniType,
    dietPreference,
    sleepHours,
    stressLevel,
    primaryFocus,
    themeMode,
    language,
    onboardingComplete,
    updatedAt,
  ];
}

class PatientProfileInclude extends _is.IncludeObject {
  PatientProfileInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => PatientProfile.t;
}

class PatientProfileIncludeList extends _is.IncludeList {
  PatientProfileIncludeList._({
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(PatientProfile.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => PatientProfile.t;
}

class PatientProfileRepository {
  const PatientProfileRepository._();

  /// Returns a list of [PatientProfile]s matching the given query parameters.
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
  Future<List<PatientProfile>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<PatientProfile>(
      where: where?.call(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [PatientProfile]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `PatientProfile.t`.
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
  _ida.Stream<List<PatientProfile>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<PatientProfile>(
      where: where?.call(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [PatientProfile] matching the given query parameters.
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
  Future<PatientProfile?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<PatientProfile>(
      where: where?.call(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [PatientProfile] by its [id] or null if no such row exists.
  Future<PatientProfile?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<PatientProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [PatientProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [PatientProfile]s will have their `id` fields set.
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
  Future<List<PatientProfile>> insert(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<PatientProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [PatientProfile] and returns the inserted row.
  ///
  /// The returned [PatientProfile] will have its `id` field set.
  Future<PatientProfile> insertRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<PatientProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [PatientProfile]s in the list and returns the resulting rows.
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
  /// The returned [PatientProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientProfile>> upsert(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    required _is.ColumnSelections<PatientProfileTable> conflictColumns,
    _is.ColumnSelections<PatientProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientProfileTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<PatientProfile>(
      rows,
      conflictColumns: conflictColumns(PatientProfile.t),
      updateColumns: updateColumns?.call(PatientProfile.t),
      updateWhere: updateWhere?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [PatientProfile] and returns the resulting row.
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
  /// The returned [PatientProfile] will have its `id` field set.
  Future<PatientProfile?> upsertRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    required _is.ColumnSelections<PatientProfileTable> conflictColumns,
    _is.ColumnSelections<PatientProfileTable>? updateColumns,
    _is.WhereExpressionBuilder<PatientProfileTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<PatientProfile>(
      row,
      conflictColumns: conflictColumns(PatientProfile.t),
      updateColumns: updateColumns?.call(PatientProfile.t),
      updateWhere: updateWhere?.call(PatientProfile.t),
      transaction: transaction,
    );
  }

  /// Updates all [PatientProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientProfile>> update(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    _is.ColumnSelections<PatientProfileTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<PatientProfile>(
      rows,
      columns: columns?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [PatientProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<PatientProfile> updateRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    _is.ColumnSelections<PatientProfileTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<PatientProfile>(
      row,
      columns: columns?.call(PatientProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [PatientProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<PatientProfile?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<PatientProfileUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<PatientProfile>(
      id,
      columnValues: columnValues(PatientProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [PatientProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<PatientProfile>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<PatientProfileUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<PatientProfileTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<PatientProfile>(
      columnValues: columnValues(PatientProfile.t.updateTable),
      where: where(PatientProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [PatientProfile]s in the list and returns the deleted rows.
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
  Future<List<PatientProfile>> delete(
    _is.DatabaseSession session,
    List<PatientProfile> rows, {
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<PatientProfile>(
      rows,
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [PatientProfile].
  Future<PatientProfile> deleteRow(
    _is.DatabaseSession session,
    PatientProfile row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<PatientProfile>(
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
  Future<List<PatientProfile>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientProfileTable> where,
    _is.OrderByBuilder<PatientProfileTable>? orderBy,
    _is.OrderByListBuilder<PatientProfileTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<PatientProfile>(
      where: where(PatientProfile.t),
      orderBy: orderBy?.call(PatientProfile.t),
      orderByList: orderByList?.call(PatientProfile.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<PatientProfileTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<PatientProfile>(
      where: where?.call(PatientProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [PatientProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<PatientProfileTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<PatientProfile>(
      where: where(PatientProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
