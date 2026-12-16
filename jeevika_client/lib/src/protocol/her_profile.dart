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
import 'package:jeevika_client/src/protocol/protocol.dart' as _inpqa4dz;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class HerProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      isPregnantOrLactating: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['isPregnantOrLactating'],
      ),
      hormonalContraception: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['hormonalContraception'],
      ),
      dietPreference: jsonSerialization['dietPreference'] as String,
      knownConditions: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['knownConditions'],
      ),
      mobilityRestrictions: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['mobilityRestrictions'],
      ),
      allergies: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['allergies'],
      ),
      lifestyleGoals: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['lifestyleGoals'],
      ),
      lastPeriodStartDate: jsonSerialization['lastPeriodStartDate'] as String?,
      typicalCycleDays: jsonSerialization['typicalCycleDays'] as int,
      typicalPeriodDays: jsonSerialization['typicalPeriodDays'] as int,
      cycleRegularity: jsonSerialization['cycleRegularity'] as String,
      primaryGoal: jsonSerialization['primaryGoal'] as String,
      pcodSymptoms: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['pcodSymptoms'],
      ),
      updatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['updatedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [HerProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
