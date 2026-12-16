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

abstract class CarePlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CarePlan._({
    this.id,
    required this.patientId,
    required this.rxId,
    required this.doctorName,
    required this.specialty,
    required this.hospital,
    required this.opdRoom,
    required this.prescriptionDate,
    required this.validTillDate,
    required this.dietRestrictions,
    required this.hydrationTarget,
    required this.followUpDate,
    required this.doctorNotes,
    required this.streakDays,
    required this.morningAlarm,
    required this.afternoonAlarm,
    required this.nightAlarm,
    required this.soundAlerts,
    required this.vibrationAlerts,
    required this.updatedAt,
  });

  factory CarePlan({
    int? id,
    required String patientId,
    required String rxId,
    required String doctorName,
    required String specialty,
    required String hospital,
    required String opdRoom,
    required String prescriptionDate,
    required String validTillDate,
    required List<String> dietRestrictions,
    required String hydrationTarget,
    required String followUpDate,
    required String doctorNotes,
    required int streakDays,
    required String morningAlarm,
    required String afternoonAlarm,
    required String nightAlarm,
    required bool soundAlerts,
    required bool vibrationAlerts,
    required DateTime updatedAt,
  }) = _CarePlanImpl;

  factory CarePlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return CarePlan(
      id: jsonSerialization['id'] as int?,
      patientId: jsonSerialization['patientId'] as String,
      rxId: jsonSerialization['rxId'] as String,
      doctorName: jsonSerialization['doctorName'] as String,
      specialty: jsonSerialization['specialty'] as String,
      hospital: jsonSerialization['hospital'] as String,
      opdRoom: jsonSerialization['opdRoom'] as String,
      prescriptionDate: jsonSerialization['prescriptionDate'] as String,
      validTillDate: jsonSerialization['validTillDate'] as String,
      dietRestrictions: _inpqa4dz.Protocol().deserialize<List<String>>(
        jsonSerialization['dietRestrictions'],
      ),
      hydrationTarget: jsonSerialization['hydrationTarget'] as String,
      followUpDate: jsonSerialization['followUpDate'] as String,
      doctorNotes: jsonSerialization['doctorNotes'] as String,
      streakDays: jsonSerialization['streakDays'] as int,
      morningAlarm: jsonSerialization['morningAlarm'] as String,
      afternoonAlarm: jsonSerialization['afternoonAlarm'] as String,
      nightAlarm: jsonSerialization['nightAlarm'] as String,
      soundAlerts: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['soundAlerts'],
      ),
      vibrationAlerts: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['vibrationAlerts'],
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

  String rxId;

  String doctorName;

  String specialty;

  String hospital;

  String opdRoom;

  String prescriptionDate;

  String validTillDate;

  List<String> dietRestrictions;

  String hydrationTarget;

  String followUpDate;

  String doctorNotes;

  int streakDays;

  String morningAlarm;

  String afternoonAlarm;

  String nightAlarm;

  bool soundAlerts;

  bool vibrationAlerts;

  DateTime updatedAt;

  /// Returns a shallow copy of this [CarePlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CarePlan copyWith({
    int? id,
    String? patientId,
    String? rxId,
    String? doctorName,
    String? specialty,
    String? hospital,
    String? opdRoom,
    String? prescriptionDate,
    String? validTillDate,
    List<String>? dietRestrictions,
    String? hydrationTarget,
    String? followUpDate,
    String? doctorNotes,
    int? streakDays,
    String? morningAlarm,
    String? afternoonAlarm,
    String? nightAlarm,
    bool? soundAlerts,
    bool? vibrationAlerts,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CarePlan',
      if (id != null) 'id': id,
      'patientId': patientId,
      'rxId': rxId,
      'doctorName': doctorName,
      'specialty': specialty,
      'hospital': hospital,
      'opdRoom': opdRoom,
      'prescriptionDate': prescriptionDate,
      'validTillDate': validTillDate,
      'dietRestrictions': dietRestrictions.toJson(),
      'hydrationTarget': hydrationTarget,
      'followUpDate': followUpDate,
      'doctorNotes': doctorNotes,
      'streakDays': streakDays,
      'morningAlarm': morningAlarm,
      'afternoonAlarm': afternoonAlarm,
      'nightAlarm': nightAlarm,
      'soundAlerts': soundAlerts,
      'vibrationAlerts': vibrationAlerts,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CarePlan',
      if (id != null) 'id': id,
      'patientId': patientId,
      'rxId': rxId,
      'doctorName': doctorName,
      'specialty': specialty,
      'hospital': hospital,
      'opdRoom': opdRoom,
      'prescriptionDate': prescriptionDate,
      'validTillDate': validTillDate,
      'dietRestrictions': dietRestrictions.toJson(),
      'hydrationTarget': hydrationTarget,
      'followUpDate': followUpDate,
      'doctorNotes': doctorNotes,
      'streakDays': streakDays,
      'morningAlarm': morningAlarm,
      'afternoonAlarm': afternoonAlarm,
      'nightAlarm': nightAlarm,
      'soundAlerts': soundAlerts,
      'vibrationAlerts': vibrationAlerts,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CarePlanImpl extends CarePlan {
  _CarePlanImpl({
    int? id,
    required String patientId,
    required String rxId,
    required String doctorName,
    required String specialty,
    required String hospital,
    required String opdRoom,
    required String prescriptionDate,
    required String validTillDate,
    required List<String> dietRestrictions,
    required String hydrationTarget,
    required String followUpDate,
    required String doctorNotes,
    required int streakDays,
    required String morningAlarm,
    required String afternoonAlarm,
    required String nightAlarm,
    required bool soundAlerts,
    required bool vibrationAlerts,
    required DateTime updatedAt,
  }) : super._(
         id: id,
         patientId: patientId,
         rxId: rxId,
         doctorName: doctorName,
         specialty: specialty,
         hospital: hospital,
         opdRoom: opdRoom,
         prescriptionDate: prescriptionDate,
         validTillDate: validTillDate,
         dietRestrictions: dietRestrictions,
         hydrationTarget: hydrationTarget,
         followUpDate: followUpDate,
         doctorNotes: doctorNotes,
         streakDays: streakDays,
         morningAlarm: morningAlarm,
         afternoonAlarm: afternoonAlarm,
         nightAlarm: nightAlarm,
         soundAlerts: soundAlerts,
         vibrationAlerts: vibrationAlerts,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [CarePlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CarePlan copyWith({
    Object? id = _Undefined,
    String? patientId,
    String? rxId,
    String? doctorName,
    String? specialty,
    String? hospital,
    String? opdRoom,
    String? prescriptionDate,
    String? validTillDate,
    List<String>? dietRestrictions,
    String? hydrationTarget,
    String? followUpDate,
    String? doctorNotes,
    int? streakDays,
    String? morningAlarm,
    String? afternoonAlarm,
    String? nightAlarm,
    bool? soundAlerts,
    bool? vibrationAlerts,
    DateTime? updatedAt,
  }) {
    return CarePlan(
      id: id is int? ? id : this.id,
      patientId: patientId ?? this.patientId,
      rxId: rxId ?? this.rxId,
      doctorName: doctorName ?? this.doctorName,
      specialty: specialty ?? this.specialty,
      hospital: hospital ?? this.hospital,
      opdRoom: opdRoom ?? this.opdRoom,
      prescriptionDate: prescriptionDate ?? this.prescriptionDate,
      validTillDate: validTillDate ?? this.validTillDate,
      dietRestrictions:
          dietRestrictions ?? this.dietRestrictions.map((e0) => e0).toList(),
      hydrationTarget: hydrationTarget ?? this.hydrationTarget,
      followUpDate: followUpDate ?? this.followUpDate,
      doctorNotes: doctorNotes ?? this.doctorNotes,
      streakDays: streakDays ?? this.streakDays,
      morningAlarm: morningAlarm ?? this.morningAlarm,
      afternoonAlarm: afternoonAlarm ?? this.afternoonAlarm,
      nightAlarm: nightAlarm ?? this.nightAlarm,
      soundAlerts: soundAlerts ?? this.soundAlerts,
      vibrationAlerts: vibrationAlerts ?? this.vibrationAlerts,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
