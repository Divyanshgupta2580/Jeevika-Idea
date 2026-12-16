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

abstract class TriageEncounter
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TriageEncounter._({
    this.id,
    required this.encounterKey,
    required this.patientId,
    required this.patientName,
    required this.chiefComplaint,
    required this.systemType,
    required this.triageTier,
    required this.redFlagTriggered,
    required this.triggerSymptoms,
    required this.tokenNumber,
    required this.status,
    required this.createdAt,
  });

  factory TriageEncounter({
    int? id,
    required String encounterKey,
    required String patientId,
    required String patientName,
    required String chiefComplaint,
    required String systemType,
    required String triageTier,
    required bool redFlagTriggered,
    required List<String> triggerSymptoms,
    required String tokenNumber,
    required String status,
    required DateTime createdAt,
  }) = _TriageEncounterImpl;

  factory TriageEncounter.fromJson(Map<String, dynamic> jsonSerialization) {
    return TriageEncounter(
      id: jsonSerialization['id'] as int?,
      encounterKey: jsonSerialization['encounterKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      patientName: jsonSerialization['patientName'] as String,
      chiefComplaint: jsonSerialization['chiefComplaint'] as String,
      systemType: jsonSerialization['systemType'] as String,
      triageTier: jsonSerialization['triageTier'] as String,
      redFlagTriggered: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['redFlagTriggered'],
      ),
      triggerSymptoms: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['triggerSymptoms'],
      ),
      tokenNumber: jsonSerialization['tokenNumber'] as String,
      status: jsonSerialization['status'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String encounterKey;

  String patientId;

  String patientName;

  String chiefComplaint;

  String systemType;

  String triageTier;

  bool redFlagTriggered;

  List<String> triggerSymptoms;

  String tokenNumber;

  String status;

  DateTime createdAt;

  /// Returns a shallow copy of this [TriageEncounter]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TriageEncounter copyWith({
    int? id,
    String? encounterKey,
    String? patientId,
    String? patientName,
    String? chiefComplaint,
    String? systemType,
    String? triageTier,
    bool? redFlagTriggered,
    List<String>? triggerSymptoms,
    String? tokenNumber,
    String? status,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TriageEncounter',
      if (id != null) 'id': id,
      'encounterKey': encounterKey,
      'patientId': patientId,
      'patientName': patientName,
      'chiefComplaint': chiefComplaint,
      'systemType': systemType,
      'triageTier': triageTier,
      'redFlagTriggered': redFlagTriggered,
      'triggerSymptoms': triggerSymptoms.toJson(),
      'tokenNumber': tokenNumber,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TriageEncounter',
      if (id != null) 'id': id,
      'encounterKey': encounterKey,
      'patientId': patientId,
      'patientName': patientName,
      'chiefComplaint': chiefComplaint,
      'systemType': systemType,
      'triageTier': triageTier,
      'redFlagTriggered': redFlagTriggered,
      'triggerSymptoms': triggerSymptoms.toJson(),
      'tokenNumber': tokenNumber,
      'status': status,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TriageEncounterImpl extends TriageEncounter {
  _TriageEncounterImpl({
    int? id,
    required String encounterKey,
    required String patientId,
    required String patientName,
    required String chiefComplaint,
    required String systemType,
    required String triageTier,
    required bool redFlagTriggered,
    required List<String> triggerSymptoms,
    required String tokenNumber,
    required String status,
    required DateTime createdAt,
  }) : super._(
         id: id,
         encounterKey: encounterKey,
         patientId: patientId,
         patientName: patientName,
         chiefComplaint: chiefComplaint,
         systemType: systemType,
         triageTier: triageTier,
         redFlagTriggered: redFlagTriggered,
         triggerSymptoms: triggerSymptoms,
         tokenNumber: tokenNumber,
         status: status,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [TriageEncounter]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TriageEncounter copyWith({
    Object? id = _Undefined,
    String? encounterKey,
    String? patientId,
    String? patientName,
    String? chiefComplaint,
    String? systemType,
    String? triageTier,
    bool? redFlagTriggered,
    List<String>? triggerSymptoms,
    String? tokenNumber,
    String? status,
    DateTime? createdAt,
  }) {
    return TriageEncounter(
      id: id is int? ? id : this.id,
      encounterKey: encounterKey ?? this.encounterKey,
      patientId: patientId ?? this.patientId,
      patientName: patientName ?? this.patientName,
      chiefComplaint: chiefComplaint ?? this.chiefComplaint,
      systemType: systemType ?? this.systemType,
      triageTier: triageTier ?? this.triageTier,
      redFlagTriggered: redFlagTriggered ?? this.redFlagTriggered,
      triggerSymptoms:
          triggerSymptoms ?? this.triggerSymptoms.map((e0) => e0).toList(),
      tokenNumber: tokenNumber ?? this.tokenNumber,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
