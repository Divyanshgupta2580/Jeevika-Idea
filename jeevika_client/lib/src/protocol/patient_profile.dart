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

abstract class PatientProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      chronicConditions: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['chronicConditions'],
      ),
      allergies: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['allergies'],
      ),
      medications: _inpqa4dz.Protocol().deserialize<List<String>>(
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
      onboardingComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['onboardingComplete'],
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

  /// Returns a shallow copy of this [PatientProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
