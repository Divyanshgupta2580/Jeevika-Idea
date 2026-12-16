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

abstract class PatientSessionToken
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PatientSessionToken._({
    this.id,
    required this.tokenHash,
    required this.patientId,
    required this.expiresAt,
    required this.createdAt,
  });

  factory PatientSessionToken({
    int? id,
    required String tokenHash,
    required String patientId,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) = _PatientSessionTokenImpl;

  factory PatientSessionToken.fromJson(Map<String, dynamic> jsonSerialization) {
    return PatientSessionToken(
      id: jsonSerialization['id'] as int?,
      tokenHash: jsonSerialization['tokenHash'] as String,
      patientId: jsonSerialization['patientId'] as String,
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String tokenHash;

  String patientId;

  DateTime expiresAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [PatientSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PatientSessionToken copyWith({
    int? id,
    String? tokenHash,
    String? patientId,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PatientSessionToken',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'patientId': patientId,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PatientSessionToken',
      if (id != null) 'id': id,
      'tokenHash': tokenHash,
      'patientId': patientId,
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PatientSessionTokenImpl extends PatientSessionToken {
  _PatientSessionTokenImpl({
    int? id,
    required String tokenHash,
    required String patientId,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         tokenHash: tokenHash,
         patientId: patientId,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [PatientSessionToken]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PatientSessionToken copyWith({
    Object? id = _Undefined,
    String? tokenHash,
    String? patientId,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return PatientSessionToken(
      id: id is int? ? id : this.id,
      tokenHash: tokenHash ?? this.tokenHash,
      patientId: patientId ?? this.patientId,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
