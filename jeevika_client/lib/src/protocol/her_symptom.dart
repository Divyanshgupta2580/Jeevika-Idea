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

abstract class HerSymptom
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HerSymptom._({
    this.id,
    required this.symptomKey,
    required this.patientId,
    required this.date,
    required this.symptomType,
    required this.severity,
    this.notes,
    required this.flagged,
    this.flagReason,
    required this.createdAt,
  });

  factory HerSymptom({
    int? id,
    required String symptomKey,
    required String patientId,
    required String date,
    required String symptomType,
    required int severity,
    String? notes,
    required bool flagged,
    String? flagReason,
    required DateTime createdAt,
  }) = _HerSymptomImpl;

  factory HerSymptom.fromJson(Map<String, dynamic> jsonSerialization) {
    return HerSymptom(
      id: jsonSerialization['id'] as int?,
      symptomKey: jsonSerialization['symptomKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      date: jsonSerialization['date'] as String,
      symptomType: jsonSerialization['symptomType'] as String,
      severity: jsonSerialization['severity'] as int,
      notes: jsonSerialization['notes'] as String?,
      flagged: _isc.BoolJsonExtension.fromJson(jsonSerialization['flagged']),
      flagReason: jsonSerialization['flagReason'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String symptomKey;

  String patientId;

  String date;

  String symptomType;

  int severity;

  String? notes;

  bool flagged;

  String? flagReason;

  DateTime createdAt;

  /// Returns a shallow copy of this [HerSymptom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HerSymptom copyWith({
    int? id,
    String? symptomKey,
    String? patientId,
    String? date,
    String? symptomType,
    int? severity,
    String? notes,
    bool? flagged,
    String? flagReason,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HerSymptom',
      if (id != null) 'id': id,
      'symptomKey': symptomKey,
      'patientId': patientId,
      'date': date,
      'symptomType': symptomType,
      'severity': severity,
      if (notes != null) 'notes': notes,
      'flagged': flagged,
      if (flagReason != null) 'flagReason': flagReason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HerSymptom',
      if (id != null) 'id': id,
      'symptomKey': symptomKey,
      'patientId': patientId,
      'date': date,
      'symptomType': symptomType,
      'severity': severity,
      if (notes != null) 'notes': notes,
      'flagged': flagged,
      if (flagReason != null) 'flagReason': flagReason,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HerSymptomImpl extends HerSymptom {
  _HerSymptomImpl({
    int? id,
    required String symptomKey,
    required String patientId,
    required String date,
    required String symptomType,
    required int severity,
    String? notes,
    required bool flagged,
    String? flagReason,
    required DateTime createdAt,
  }) : super._(
         id: id,
         symptomKey: symptomKey,
         patientId: patientId,
         date: date,
         symptomType: symptomType,
         severity: severity,
         notes: notes,
         flagged: flagged,
         flagReason: flagReason,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HerSymptom]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HerSymptom copyWith({
    Object? id = _Undefined,
    String? symptomKey,
    String? patientId,
    String? date,
    String? symptomType,
    int? severity,
    Object? notes = _Undefined,
    bool? flagged,
    Object? flagReason = _Undefined,
    DateTime? createdAt,
  }) {
    return HerSymptom(
      id: id is int? ? id : this.id,
      symptomKey: symptomKey ?? this.symptomKey,
      patientId: patientId ?? this.patientId,
      date: date ?? this.date,
      symptomType: symptomType ?? this.symptomType,
      severity: severity ?? this.severity,
      notes: notes is String? ? notes : this.notes,
      flagged: flagged ?? this.flagged,
      flagReason: flagReason is String? ? flagReason : this.flagReason,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
