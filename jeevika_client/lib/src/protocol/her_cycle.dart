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

abstract class HerCycle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  HerCycle._({
    this.id,
    required this.cycleKey,
    required this.patientId,
    required this.startDate,
    this.endDate,
    this.cycleLengthDays,
    this.periodLengthDays,
    required this.flowIntensity,
    required this.crampsSeverity,
    this.notes,
    required this.createdAt,
  });

  factory HerCycle({
    int? id,
    required String cycleKey,
    required String patientId,
    required String startDate,
    String? endDate,
    int? cycleLengthDays,
    int? periodLengthDays,
    required String flowIntensity,
    required int crampsSeverity,
    String? notes,
    required DateTime createdAt,
  }) = _HerCycleImpl;

  factory HerCycle.fromJson(Map<String, dynamic> jsonSerialization) {
    return HerCycle(
      id: jsonSerialization['id'] as int?,
      cycleKey: jsonSerialization['cycleKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      startDate: jsonSerialization['startDate'] as String,
      endDate: jsonSerialization['endDate'] as String?,
      cycleLengthDays: jsonSerialization['cycleLengthDays'] as int?,
      periodLengthDays: jsonSerialization['periodLengthDays'] as int?,
      flowIntensity: jsonSerialization['flowIntensity'] as String,
      crampsSeverity: jsonSerialization['crampsSeverity'] as int,
      notes: jsonSerialization['notes'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String cycleKey;

  String patientId;

  String startDate;

  String? endDate;

  int? cycleLengthDays;

  int? periodLengthDays;

  String flowIntensity;

  int crampsSeverity;

  String? notes;

  DateTime createdAt;

  /// Returns a shallow copy of this [HerCycle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  HerCycle copyWith({
    int? id,
    String? cycleKey,
    String? patientId,
    String? startDate,
    String? endDate,
    int? cycleLengthDays,
    int? periodLengthDays,
    String? flowIntensity,
    int? crampsSeverity,
    String? notes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'HerCycle',
      if (id != null) 'id': id,
      'cycleKey': cycleKey,
      'patientId': patientId,
      'startDate': startDate,
      if (endDate != null) 'endDate': endDate,
      if (cycleLengthDays != null) 'cycleLengthDays': cycleLengthDays,
      if (periodLengthDays != null) 'periodLengthDays': periodLengthDays,
      'flowIntensity': flowIntensity,
      'crampsSeverity': crampsSeverity,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'HerCycle',
      if (id != null) 'id': id,
      'cycleKey': cycleKey,
      'patientId': patientId,
      'startDate': startDate,
      if (endDate != null) 'endDate': endDate,
      if (cycleLengthDays != null) 'cycleLengthDays': cycleLengthDays,
      if (periodLengthDays != null) 'periodLengthDays': periodLengthDays,
      'flowIntensity': flowIntensity,
      'crampsSeverity': crampsSeverity,
      if (notes != null) 'notes': notes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _HerCycleImpl extends HerCycle {
  _HerCycleImpl({
    int? id,
    required String cycleKey,
    required String patientId,
    required String startDate,
    String? endDate,
    int? cycleLengthDays,
    int? periodLengthDays,
    required String flowIntensity,
    required int crampsSeverity,
    String? notes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cycleKey: cycleKey,
         patientId: patientId,
         startDate: startDate,
         endDate: endDate,
         cycleLengthDays: cycleLengthDays,
         periodLengthDays: periodLengthDays,
         flowIntensity: flowIntensity,
         crampsSeverity: crampsSeverity,
         notes: notes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [HerCycle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  HerCycle copyWith({
    Object? id = _Undefined,
    String? cycleKey,
    String? patientId,
    String? startDate,
    Object? endDate = _Undefined,
    Object? cycleLengthDays = _Undefined,
    Object? periodLengthDays = _Undefined,
    String? flowIntensity,
    int? crampsSeverity,
    Object? notes = _Undefined,
    DateTime? createdAt,
  }) {
    return HerCycle(
      id: id is int? ? id : this.id,
      cycleKey: cycleKey ?? this.cycleKey,
      patientId: patientId ?? this.patientId,
      startDate: startDate ?? this.startDate,
      endDate: endDate is String? ? endDate : this.endDate,
      cycleLengthDays: cycleLengthDays is int?
          ? cycleLengthDays
          : this.cycleLengthDays,
      periodLengthDays: periodLengthDays is int?
          ? periodLengthDays
          : this.periodLengthDays,
      flowIntensity: flowIntensity ?? this.flowIntensity,
      crampsSeverity: crampsSeverity ?? this.crampsSeverity,
      notes: notes is String? ? notes : this.notes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
