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

abstract class MedicationSchedule
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  MedicationSchedule._({
    this.id,
    required this.itemKey,
    required this.patientId,
    required this.prescriptionId,
    required this.name,
    required this.dosageForm,
    required this.strength,
    required this.timeSlot,
    required this.scheduledTime,
    required this.instructions,
    required this.isTaken,
    required this.reminderEnabled,
    this.takenAt,
  });

  factory MedicationSchedule({
    int? id,
    required String itemKey,
    required String patientId,
    required String prescriptionId,
    required String name,
    required String dosageForm,
    required String strength,
    required String timeSlot,
    required String scheduledTime,
    required String instructions,
    required bool isTaken,
    required bool reminderEnabled,
    DateTime? takenAt,
  }) = _MedicationScheduleImpl;

  factory MedicationSchedule.fromJson(Map<String, dynamic> jsonSerialization) {
    return MedicationSchedule(
      id: jsonSerialization['id'] as int?,
      itemKey: jsonSerialization['itemKey'] as String,
      patientId: jsonSerialization['patientId'] as String,
      prescriptionId: jsonSerialization['prescriptionId'] as String,
      name: jsonSerialization['name'] as String,
      dosageForm: jsonSerialization['dosageForm'] as String,
      strength: jsonSerialization['strength'] as String,
      timeSlot: jsonSerialization['timeSlot'] as String,
      scheduledTime: jsonSerialization['scheduledTime'] as String,
      instructions: jsonSerialization['instructions'] as String,
      isTaken: _isc.BoolJsonExtension.fromJson(jsonSerialization['isTaken']),
      reminderEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['reminderEnabled'],
      ),
      takenAt: jsonSerialization['takenAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['takenAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String itemKey;

  String patientId;

  String prescriptionId;

  String name;

  String dosageForm;

  String strength;

  String timeSlot;

  String scheduledTime;

  String instructions;

  bool isTaken;

  bool reminderEnabled;

  DateTime? takenAt;

  /// Returns a shallow copy of this [MedicationSchedule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  MedicationSchedule copyWith({
    int? id,
    String? itemKey,
    String? patientId,
    String? prescriptionId,
    String? name,
    String? dosageForm,
    String? strength,
    String? timeSlot,
    String? scheduledTime,
    String? instructions,
    bool? isTaken,
    bool? reminderEnabled,
    DateTime? takenAt = const _isc.$UndefinedDateTime(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'MedicationSchedule',
      if (id != null) 'id': id,
      'itemKey': itemKey,
      'patientId': patientId,
      'prescriptionId': prescriptionId,
      'name': name,
      'dosageForm': dosageForm,
      'strength': strength,
      'timeSlot': timeSlot,
      'scheduledTime': scheduledTime,
      'instructions': instructions,
      'isTaken': isTaken,
      'reminderEnabled': reminderEnabled,
      if (takenAt != null) 'takenAt': takenAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'MedicationSchedule',
      if (id != null) 'id': id,
      'itemKey': itemKey,
      'patientId': patientId,
      'prescriptionId': prescriptionId,
      'name': name,
      'dosageForm': dosageForm,
      'strength': strength,
      'timeSlot': timeSlot,
      'scheduledTime': scheduledTime,
      'instructions': instructions,
      'isTaken': isTaken,
      'reminderEnabled': reminderEnabled,
      if (takenAt != null) 'takenAt': takenAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _MedicationScheduleImpl extends MedicationSchedule {
  _MedicationScheduleImpl({
    int? id,
    required String itemKey,
    required String patientId,
    required String prescriptionId,
    required String name,
    required String dosageForm,
    required String strength,
    required String timeSlot,
    required String scheduledTime,
    required String instructions,
    required bool isTaken,
    required bool reminderEnabled,
    DateTime? takenAt,
  }) : super._(
         id: id,
         itemKey: itemKey,
         patientId: patientId,
         prescriptionId: prescriptionId,
         name: name,
         dosageForm: dosageForm,
         strength: strength,
         timeSlot: timeSlot,
         scheduledTime: scheduledTime,
         instructions: instructions,
         isTaken: isTaken,
         reminderEnabled: reminderEnabled,
         takenAt: takenAt,
       );

  /// Returns a shallow copy of this [MedicationSchedule]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  MedicationSchedule copyWith({
    Object? id = _Undefined,
    String? itemKey,
    String? patientId,
    String? prescriptionId,
    String? name,
    String? dosageForm,
    String? strength,
    String? timeSlot,
    String? scheduledTime,
    String? instructions,
    bool? isTaken,
    bool? reminderEnabled,
    DateTime? takenAt = const _isc.$UndefinedDateTime(),
  }) {
    return MedicationSchedule(
      id: id is int? ? id : this.id,
      itemKey: itemKey ?? this.itemKey,
      patientId: patientId ?? this.patientId,
      prescriptionId: prescriptionId ?? this.prescriptionId,
      name: name ?? this.name,
      dosageForm: dosageForm ?? this.dosageForm,
      strength: strength ?? this.strength,
      timeSlot: timeSlot ?? this.timeSlot,
      scheduledTime: scheduledTime ?? this.scheduledTime,
      instructions: instructions ?? this.instructions,
      isTaken: isTaken ?? this.isTaken,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      takenAt: takenAt is _isc.UndefinedSentinel ? this.takenAt : takenAt,
    );
  }
}
