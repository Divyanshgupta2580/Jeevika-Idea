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

abstract class HerDoctorSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HerDoctorSummary._({
    this.id,
    required this.summaryKey,
    required this.patientId,
    required this.generatedAt,
    required this.status,
    required this.periodSummary,
    required this.cycleRegularity,
    required this.redFlags,
    required this.clinicalNotes,
  });

  factory HerDoctorSummary({
    int? id,
    required String summaryKey,
    required String patientId,
    required String generatedAt,
    required String status,
    required String periodSummary,
    required String cycleRegularity,
    required List<String> redFlags,
    required String clinicalNotes,
  }) = _HerDoctorSummaryImpl;

  factory HerDoctorSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return HerDoctorSummary(
      id: jsonSerialization['id'] as int?,
      summaryKey: jsonSerialization['summaryKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      generatedAt: jsonSerialization['generatedAt'] as String,
      status: jsonSerialization['status'] as String,
      periodSummary: jsonSerialization['periodSummary'] as String,
      cycleRegularity: jsonSerialization['cycleRegularity'] as String,
      redFlags: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['redFlags'],
      ),
      clinicalNotes: jsonSerialization['clinicalNotes'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String summaryKey;

  String patientId;

  String generatedAt;

  String status;

  String periodSummary;

  String cycleRegularity;

  List<String> redFlags;

  String clinicalNotes;

  /// Returns a shallow copy of this [HerDoctorSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HerDoctorSummary copyWith({
    int? id,
    String? summaryKey,
    String? patientId,
    String? generatedAt,
    String? status,
    String? periodSummary,
    String? cycleRegularity,
    List<String>? redFlags,
    String? clinicalNotes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HerDoctorSummary',
      if (id != null) 'id': id,
      'summaryKey': summaryKey,
      'patientId': patientId,
      'generatedAt': generatedAt,
      'status': status,
      'periodSummary': periodSummary,
      'cycleRegularity': cycleRegularity,
      'redFlags': redFlags.toJson(),
      'clinicalNotes': clinicalNotes,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HerDoctorSummary',
      if (id != null) 'id': id,
      'summaryKey': summaryKey,
      'patientId': patientId,
      'generatedAt': generatedAt,
      'status': status,
      'periodSummary': periodSummary,
      'cycleRegularity': cycleRegularity,
      'redFlags': redFlags.toJson(),
      'clinicalNotes': clinicalNotes,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HerDoctorSummaryImpl extends HerDoctorSummary {
  _HerDoctorSummaryImpl({
    int? id,
    required String summaryKey,
    required String patientId,
    required String generatedAt,
    required String status,
    required String periodSummary,
    required String cycleRegularity,
    required List<String> redFlags,
    required String clinicalNotes,
  }) : super._(
         id: id,
         summaryKey: summaryKey,
         patientId: patientId,
         generatedAt: generatedAt,
         status: status,
         periodSummary: periodSummary,
         cycleRegularity: cycleRegularity,
         redFlags: redFlags,
         clinicalNotes: clinicalNotes,
       );

  /// Returns a shallow copy of this [HerDoctorSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HerDoctorSummary copyWith({
    Object? id = _Undefined,
    String? summaryKey,
    String? patientId,
    String? generatedAt,
    String? status,
    String? periodSummary,
    String? cycleRegularity,
    List<String>? redFlags,
    String? clinicalNotes,
  }) {
    return HerDoctorSummary(
      id: id is int? ? id : this.id,
      summaryKey: summaryKey ?? this.summaryKey,
      patientId: patientId ?? this.patientId,
      generatedAt: generatedAt ?? this.generatedAt,
      status: status ?? this.status,
      periodSummary: periodSummary ?? this.periodSummary,
      cycleRegularity: cycleRegularity ?? this.cycleRegularity,
      redFlags: redFlags ?? this.redFlags.map((e0) => e0).toList(),
      clinicalNotes: clinicalNotes ?? this.clinicalNotes,
    );
  }
}
