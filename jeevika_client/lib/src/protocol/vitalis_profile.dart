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

abstract class VitalisProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      diagnosedConditions: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['diagnosedConditions'],
      ),
      medications: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['medications'],
      ),
      allergies: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['allergies'],
      ),
      dietPreference: jsonSerialization['dietPreference'] as String,
      activityLimitations: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['activityLimitations'],
      ),
      goals: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['goals'],
      ),
      smokingStatus: jsonSerialization['smokingStatus'] as String,
      alcoholIntake: jsonSerialization['alcoholIntake'] as String,
      clinicianRestrictedExertion: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['clinicianRestrictedExertion'],
      ),
      onboardingVersion: jsonSerialization['onboardingVersion'] as String,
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

  /// Returns a shallow copy of this [VitalisProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
