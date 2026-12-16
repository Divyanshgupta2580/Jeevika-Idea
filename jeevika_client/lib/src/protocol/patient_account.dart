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

abstract class PatientAccount
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PatientAccount._({
    this.id,
    required this.patientId,
    required this.name,
    required this.phone,
    this.email,
    this.abhaNumber,
    required this.passwordHash,
    required this.onboardingComplete,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PatientAccount({
    int? id,
    required String patientId,
    required String name,
    required String phone,
    String? email,
    String? abhaNumber,
    required String passwordHash,
    required bool onboardingComplete,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PatientAccountImpl;

  factory PatientAccount.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientAccount(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      name: jsonSerialization['name'] as String,
      phone: jsonSerialization['phone'] as String,
      email: jsonSerialization['email'] as String?,
      abhaNumber: jsonSerialization['abhaNumber'] as String?,
      passwordHash: jsonSerialization['passwordHash'] as String,
      onboardingComplete: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['onboardingComplete'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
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

  String? abhaNumber;

  String passwordHash;

  bool onboardingComplete;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [PatientAccount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PatientAccount copyWith({
    int? id,
    String? patientId,
    String? name,
    String? phone,
    String? email,
    String? abhaNumber,
    String? passwordHash,
    bool? onboardingComplete,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientAccount',
      if (id != null) 'id': id,
      'patientId': patientId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      'passwordHash': passwordHash,
      'onboardingComplete': onboardingComplete,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientAccount',
      if (id != null) 'id': id,
      'patientId': patientId,
      'name': name,
      'phone': phone,
      if (email != null) 'email': email,
      if (abhaNumber != null) 'abhaNumber': abhaNumber,
      'passwordHash': passwordHash,
      'onboardingComplete': onboardingComplete,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientAccountImpl extends PatientAccount {
  _PatientAccountImpl({
    int? id,
    required String patientId,
    required String name,
    required String phone,
    String? email,
    String? abhaNumber,
    required String passwordHash,
    required bool onboardingComplete,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         name: name,
         phone: phone,
         email: email,
         abhaNumber: abhaNumber,
         passwordHash: passwordHash,
         onboardingComplete: onboardingComplete,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [PatientAccount]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PatientAccount copyWith({
    Object? id = _Undefined,
    String? patientId,
    String? name,
    String? phone,
    Object? email = _Undefined,
    Object? abhaNumber = _Undefined,
    String? passwordHash,
    bool? onboardingComplete,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PatientAccount(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email is String? ? email : this.email,
      abhaNumber: abhaNumber is String? ? abhaNumber : this.abhaNumber,
      passwordHash: passwordHash ?? this.passwordHash,
      onboardingComplete: onboardingComplete ?? this.onboardingComplete,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
