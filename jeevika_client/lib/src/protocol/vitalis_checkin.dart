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

abstract class VitalisCheckIn
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VitalisCheckIn._({
    this.id,
    required this.patientId,
    required this.weeklyActivityMinutes,
    required this.weeklyStrengthSessions,
    required this.averageSleepHours,
    required this.activityAdherencePercent,
    required this.fatigueRating,
    required this.symptomsDuringExercise,
    required this.hpiScore,
    required this.recordedAt,
  });

  factory VitalisCheckIn({
    int? id,
    required String patientId,
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
    required int hpiScore,
    required DateTime recordedAt,
  }) = _VitalisCheckInImpl;

  factory VitalisCheckIn.fromJson(Map<String, dynamic> jsonSerialization) {
    return VitalisCheckIn(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      weeklyActivityMinutes: (jsonSerialization['weeklyActivityMinutes'] as num)
          .toDouble(),
      weeklyStrengthSessions:
          jsonSerialization['weeklyStrengthSessions'] as int,
      averageSleepHours: (jsonSerialization['averageSleepHours'] as num)
          .toDouble(),
      activityAdherencePercent:
          (jsonSerialization['activityAdherencePercent'] as num).toDouble(),
      fatigueRating: jsonSerialization['fatigueRating'] as int,
      symptomsDuringExercise: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['symptomsDuringExercise'],
      ),
      hpiScore: jsonSerialization['hpiScore'] as int,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String patientId;

  double weeklyActivityMinutes;

  int weeklyStrengthSessions;

  double averageSleepHours;

  double activityAdherencePercent;

  int fatigueRating;

  bool symptomsDuringExercise;

  int hpiScore;

  DateTime recordedAt;

  /// Returns a shallow copy of this [VitalisCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VitalisCheckIn copyWith({
    int? id,
    String? patientId,
    double? weeklyActivityMinutes,
    int? weeklyStrengthSessions,
    double? averageSleepHours,
    double? activityAdherencePercent,
    int? fatigueRating,
    bool? symptomsDuringExercise,
    int? hpiScore,
    DateTime? recordedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VitalisCheckIn',
      if (id != null) 'id': id,
      'patientId': patientId,
      'weeklyActivityMinutes': weeklyActivityMinutes,
      'weeklyStrengthSessions': weeklyStrengthSessions,
      'averageSleepHours': averageSleepHours,
      'activityAdherencePercent': activityAdherencePercent,
      'fatigueRating': fatigueRating,
      'symptomsDuringExercise': symptomsDuringExercise,
      'hpiScore': hpiScore,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VitalisCheckIn',
      if (id != null) 'id': id,
      'patientId': patientId,
      'weeklyActivityMinutes': weeklyActivityMinutes,
      'weeklyStrengthSessions': weeklyStrengthSessions,
      'averageSleepHours': averageSleepHours,
      'activityAdherencePercent': activityAdherencePercent,
      'fatigueRating': fatigueRating,
      'symptomsDuringExercise': symptomsDuringExercise,
      'hpiScore': hpiScore,
      'recordedAt': recordedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VitalisCheckInImpl extends VitalisCheckIn {
  _VitalisCheckInImpl({
    int? id,
    required String patientId,
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
    required int hpiScore,
    required DateTime recordedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         weeklyActivityMinutes: weeklyActivityMinutes,
         weeklyStrengthSessions: weeklyStrengthSessions,
         averageSleepHours: averageSleepHours,
         activityAdherencePercent: activityAdherencePercent,
         fatigueRating: fatigueRating,
         symptomsDuringExercise: symptomsDuringExercise,
         hpiScore: hpiScore,
         recordedAt: recordedAt,
       );

  /// Returns a shallow copy of this [VitalisCheckIn]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VitalisCheckIn copyWith({
    Object? id = _Undefined,
    String? patientId,
    double? weeklyActivityMinutes,
    int? weeklyStrengthSessions,
    double? averageSleepHours,
    double? activityAdherencePercent,
    int? fatigueRating,
    bool? symptomsDuringExercise,
    int? hpiScore,
    DateTime? recordedAt,
  }) {
    return VitalisCheckIn(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      weeklyActivityMinutes:
          weeklyActivityMinutes ?? this.weeklyActivityMinutes,
      weeklyStrengthSessions:
          weeklyStrengthSessions ?? this.weeklyStrengthSessions,
      averageSleepHours: averageSleepHours ?? this.averageSleepHours,
      activityAdherencePercent:
          activityAdherencePercent ?? this.activityAdherencePercent,
      fatigueRating: fatigueRating ?? this.fatigueRating,
      symptomsDuringExercise:
          symptomsDuringExercise ?? this.symptomsDuringExercise,
      hpiScore: hpiScore ?? this.hpiScore,
      recordedAt: recordedAt ?? this.recordedAt,
    );
  }
}
