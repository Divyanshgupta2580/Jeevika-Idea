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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class PatientSessionDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PatientSessionDto._({
    required this.token,
    required this.patientId,
    required this.patientName,
    required this.phone,
    this.email,
    this.abhaNumber,
    required this.onboardingComplete,
    required this.expiresAt,
  });

  factory PatientSessionDto({
    required String token,
    required String patientId,
    required String patientName,
    required String phone,
    String? email,
    String? abhaNumber,
    required bool onboardingComplete,
    required DateTime expiresAt,
  }) = _PatientSessionDtoImpl;

  factory PatientSessionDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientSessionDto(
      token: jsonSerialization['token'] as String,
      patientId: jsonSerialization['patientId'] as String,
      patientName: jsonSerialization['patientName'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      abhaNumber: jsonSerialization['abhaNumber'] as String?,
      onboardingComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['onboardingComplete'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
    );
  }

  String token;

  String patientId;

  String patientName;

  String phone;

  String? email;

  String? abhaNumber;

  bool onboardingComplete;

  DateTime expiresAt;

  /// Returns a shallow copy of this [PatientSessionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PatientSessionDto copyWith({
    String? token,
    String? patientId,
    String? patientName,
    String? phone,
    String? email,
    String? abhaNumber,
    bool? onboardingComplete,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientSessionDto',
      'token': token,
      'patientId': patientId,
      'patientName': patientName,
      'phone': phone,
      if (email != null) 'email': email,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      'onboardingComplete': onboardingComplete,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientSessionDto',
      'token': token,
      'patientId': patientId,
      'patientName': patientName,
      'phone': phone,
      if (email != null) 'email': email,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      'onboardingComplete': onboardingComplete,
      'expiresAt': expiresAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientSessionDtoImpl extends PatientSessionDto {
  _PatientSessionDtoImpl({
    required String token,
    required String patientId,
    required String patientName,
    required String phone,
    String? email,
    String? abhaNumber,
    required bool onboardingComplete,
    required DateTime expiresAt,
  }) : super._(
         token: token,
         patientId: patientId,
         patientName: patientName,
         phone: phone,
         email: email,
         abhaNumber: abhaNumber,
         onboardingComplete: onboardingComplete,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [PatientSessionDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PatientSessionDto copyWith({
    String? token,
    String? patientId,
    String? patientName,
    String? phone,
    Object? email = _Undefined,
    Object? abhaNumber = _Undefined,
    bool? onboardingComplete,
    DateTime? expiresAt,
  }) {
    return PatientSessionDto(
      token: token ?? this.token,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      abhaNumber: abhaNumber is String? ? abhaNumber : this.abhaNumber,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }
}
