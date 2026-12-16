/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:jeevika_client/src/protocol/her_symptom.dart' as _iehnuazk;
import 'package:jeevika_client/src/protocol/triage_encounter.dart' as _izbufesv;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'care_plan.dart' as _i9y2gpe3;
import 'care_plan_bundle.dart' as _ieknd002;
import 'her_cycle.dart' as _i8ydazd3;
import 'her_doctor_summary.dart' as _imwz1igh;
import 'her_profile.dart' as _ie77bh0x;
import 'her_symptom.dart' as _if5nfbz7;
import 'json_payload_dto.dart' as _imnxb26u;
import 'medication_schedule.dart' as _iqz5yyjw;
import 'patient_account.dart' as _i5yj55fn;
import 'patient_profile.dart' as _i0hjmjfd;
import 'patient_session_dto.dart' as _i2dt5h8o;
import 'patient_session_token.dart' as _izzw3xgo;
import 'triage_encounter.dart' as _iqyuz204;
import 'triage_reply_dto.dart' as _ioamfie0;
import 'vitalis_checkin.dart' as _ic68tfe6;
import 'vitalis_profile.dart' as _idj1bptt;
export 'care_plan.dart';
export 'care_plan_bundle.dart';
export 'her_cycle.dart';
export 'her_doctor_summary.dart';
export 'her_profile.dart';
export 'her_symptom.dart';
export 'json_payload_dto.dart';
export 'medication_schedule.dart';
export 'patient_account.dart';
export 'patient_profile.dart';
export 'patient_session_dto.dart';
export 'patient_session_token.dart';
export 'triage_encounter.dart';
export 'triage_reply_dto.dart';
export 'vitalis_checkin.dart';
export 'vitalis_profile.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i9y2gpe3.CarePlan>,
          _isc.getType<_ieknd002.CarePlanBundle>,
          _isc.getType<_i8ydazd3.HerCycle>,
          _isc.getType<_imwz1igh.HerDoctorSummary>,
          _isc.getType<_ie77bh0x.HerProfile>,
          _isc.getType<_if5nfbz7.HerSymptom>,
          _isc.getType<_imnxb26u.JsonPayloadDto>,
          _isc.getType<_iqz5yyjw.MedicationSchedule>,
          _isc.getType<_i5yj55fn.PatientAccount>,
          _isc.getType<_i0hjmjfd.PatientProfile>,
          _isc.getType<_i2dt5h8o.PatientSessionDto>,
          _isc.getType<_izzw3xgo.PatientSessionToken>,
          _isc.getType<_iqyuz204.TriageEncounter>,
          _isc.getType<_ioamfie0.TriageReplyDto>,
          _isc.getType<_ic68tfe6.VitalisCheckIn>,
          _isc.getType<_idj1bptt.VitalisProfile>,
          _isc.getType<_i9y2gpe3.CarePlan?>,
          _isc.getType<_ieknd002.CarePlanBundle?>,
          _isc.getType<_i8ydazd3.HerCycle?>,
          _isc.getType<_imwz1igh.HerDoctorSummary?>,
          _isc.getType<_ie77bh0x.HerProfile?>,
          _isc.getType<_if5nfbz7.HerSymptom?>,
          _isc.getType<_imnxb26u.JsonPayloadDto?>,
          _isc.getType<_iqz5yyjw.MedicationSchedule?>,
          _isc.getType<_i5yj55fn.PatientAccount?>,
          _isc.getType<_i0hjmjfd.PatientProfile?>,
          _isc.getType<_i2dt5h8o.PatientSessionDto?>,
          _isc.getType<_izzw3xgo.PatientSessionToken?>,
          _isc.getType<_iqyuz204.TriageEncounter?>,
          _isc.getType<_ioamfie0.TriageReplyDto?>,
          _isc.getType<_ic68tfe6.VitalisCheckIn?>,
          _isc.getType<_idj1bptt.VitalisProfile?>,
          _isc.getType<List<String>>,
          _isc.getType<List<_iqz5yyjw.MedicationSchedule>>,
          _isc.getType<List<_iehnuazk.HerSymptom>>,
          _isc.getType<Map<String, String>>,
          _isc.getType<List<_izbufesv.TriageEncounter>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'CarePlan',
          'CarePlanBundle',
          'HerCycle',
          'HerDoctorSummary',
          'HerProfile',
          'HerSymptom',
          'JsonPayloadDto',
          'MedicationSchedule',
          'PatientAccount',
          'PatientProfile',
          'PatientSessionDto',
          'PatientSessionToken',
          'TriageEncounter',
          'TriageReplyDto',
          'VitalisCheckIn',
          'VitalisProfile',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i9y2gpe3.CarePlan) {
      return _i9y2gpe3.CarePlan.fromJson(data) as T;
    }
    if (t == _ieknd002.CarePlanBundle) {
      return _ieknd002.CarePlanBundle.fromJson(data) as T;
    }
    if (t == _i8ydazd3.HerCycle) {
      return _i8ydazd3.HerCycle.fromJson(data) as T;
    }
    if (t == _imwz1igh.HerDoctorSummary) {
      return _imwz1igh.HerDoctorSummary.fromJson(data) as T;
    }
    if (t == _ie77bh0x.HerProfile) {
      return _ie77bh0x.HerProfile.fromJson(data) as T;
    }
    if (t == _if5nfbz7.HerSymptom) {
      return _if5nfbz7.HerSymptom.fromJson(data) as T;
    }
    if (t == _imnxb26u.JsonPayloadDto) {
      return _imnxb26u.JsonPayloadDto.fromJson(data) as T;
    }
    if (t == _iqz5yyjw.MedicationSchedule) {
      return _iqz5yyjw.MedicationSchedule.fromJson(data) as T;
    }
    if (t == _i5yj55fn.PatientAccount) {
      return _i5yj55fn.PatientAccount.fromJson(data) as T;
    }
    if (t == _i0hjmjfd.PatientProfile) {
      return _i0hjmjfd.PatientProfile.fromJson(data) as T;
    }
    if (t == _i2dt5h8o.PatientSessionDto) {
      return _i2dt5h8o.PatientSessionDto.fromJson(data) as T;
    }
    if (t == _izzw3xgo.PatientSessionToken) {
      return _izzw3xgo.PatientSessionToken.fromJson(data) as T;
    }
    if (t == _iqyuz204.TriageEncounter) {
      return _iqyuz204.TriageEncounter.fromJson(data) as T;
    }
    if (t == _ioamfie0.TriageReplyDto) {
      return _ioamfie0.TriageReplyDto.fromJson(data) as T;
    }
    if (t == _ic68tfe6.VitalisCheckIn) {
      return _ic68tfe6.VitalisCheckIn.fromJson(data) as T;
    }
    if (t == _idj1bptt.VitalisProfile) {
      return _idj1bptt.VitalisProfile.fromJson(data) as T;
    }
    if (t == _isc.getType<_i9y2gpe3.CarePlan?>()) {
      return (data != null ? _i9y2gpe3.CarePlan.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ieknd002.CarePlanBundle?>()) {
      return (data != null ? _ieknd002.CarePlanBundle.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i8ydazd3.HerCycle?>()) {
      return (data != null ? _i8ydazd3.HerCycle.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imwz1igh.HerDoctorSummary?>()) {
      return (data != null ? _imwz1igh.HerDoctorSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ie77bh0x.HerProfile?>()) {
      return (data != null ? _ie77bh0x.HerProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_if5nfbz7.HerSymptom?>()) {
      return (data != null ? _if5nfbz7.HerSymptom.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imnxb26u.JsonPayloadDto?>()) {
      return (data != null ? _imnxb26u.JsonPayloadDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iqz5yyjw.MedicationSchedule?>()) {
      return (data != null ? _iqz5yyjw.MedicationSchedule.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i5yj55fn.PatientAccount?>()) {
      return (data != null ? _i5yj55fn.PatientAccount.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0hjmjfd.PatientProfile?>()) {
      return (data != null ? _i0hjmjfd.PatientProfile.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i2dt5h8o.PatientSessionDto?>()) {
      return (data != null ? _i2dt5h8o.PatientSessionDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izzw3xgo.PatientSessionToken?>()) {
      return (data != null
              ? _izzw3xgo.PatientSessionToken.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_iqyuz204.TriageEncounter?>()) {
      return (data != null ? _iqyuz204.TriageEncounter.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ioamfie0.TriageReplyDto?>()) {
      return (data != null ? _ioamfie0.TriageReplyDto.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ic68tfe6.VitalisCheckIn?>()) {
      return (data != null ? _ic68tfe6.VitalisCheckIn.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idj1bptt.VitalisProfile?>()) {
      return (data != null ? _idj1bptt.VitalisProfile.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_iqz5yyjw.MedicationSchedule>) {
      return (data as List)
              .map((e) => deserialize<_iqz5yyjw.MedicationSchedule>(e))
              .toList()
          as T;
    }
    if (t == List<_iehnuazk.HerSymptom>) {
      return (data as List)
              .map((e) => deserialize<_iehnuazk.HerSymptom>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_izbufesv.TriageEncounter>) {
      return (data as List)
              .map((e) => deserialize<_izbufesv.TriageEncounter>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i9y2gpe3.CarePlan => 'CarePlan',
      _ieknd002.CarePlanBundle => 'CarePlanBundle',
      _i8ydazd3.HerCycle => 'HerCycle',
      _imwz1igh.HerDoctorSummary => 'HerDoctorSummary',
      _ie77bh0x.HerProfile => 'HerProfile',
      _if5nfbz7.HerSymptom => 'HerSymptom',
      _imnxb26u.JsonPayloadDto => 'JsonPayloadDto',
      _iqz5yyjw.MedicationSchedule => 'MedicationSchedule',
      _i5yj55fn.PatientAccount => 'PatientAccount',
      _i0hjmjfd.PatientProfile => 'PatientProfile',
      _i2dt5h8o.PatientSessionDto => 'PatientSessionDto',
      _izzw3xgo.PatientSessionToken => 'PatientSessionToken',
      _iqyuz204.TriageEncounter => 'TriageEncounter',
      _ioamfie0.TriageReplyDto => 'TriageReplyDto',
      _ic68tfe6.VitalisCheckIn => 'VitalisCheckIn',
      _idj1bptt.VitalisProfile => 'VitalisProfile',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('jeevika.', '');
    }

    switch (data) {
      case _i9y2gpe3.CarePlan():
        return 'CarePlan';
      case _ieknd002.CarePlanBundle():
        return 'CarePlanBundle';
      case _i8ydazd3.HerCycle():
        return 'HerCycle';
      case _imwz1igh.HerDoctorSummary():
        return 'HerDoctorSummary';
      case _ie77bh0x.HerProfile():
        return 'HerProfile';
      case _if5nfbz7.HerSymptom():
        return 'HerSymptom';
      case _imnxb26u.JsonPayloadDto():
        return 'JsonPayloadDto';
      case _iqz5yyjw.MedicationSchedule():
        return 'MedicationSchedule';
      case _i5yj55fn.PatientAccount():
        return 'PatientAccount';
      case _i0hjmjfd.PatientProfile():
        return 'PatientProfile';
      case _i2dt5h8o.PatientSessionDto():
        return 'PatientSessionDto';
      case _izzw3xgo.PatientSessionToken():
        return 'PatientSessionToken';
      case _iqyuz204.TriageEncounter():
        return 'TriageEncounter';
      case _ioamfie0.TriageReplyDto():
        return 'TriageReplyDto';
      case _ic68tfe6.VitalisCheckIn():
        return 'VitalisCheckIn';
      case _idj1bptt.VitalisProfile():
        return 'VitalisProfile';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'CarePlan') {
      return deserialize<_i9y2gpe3.CarePlan>(data['data']);
    }
    if (dataClassName == 'CarePlanBundle') {
      return deserialize<_ieknd002.CarePlanBundle>(data['data']);
    }
    if (dataClassName == 'HerCycle') {
      return deserialize<_i8ydazd3.HerCycle>(data['data']);
    }
    if (dataClassName == 'HerDoctorSummary') {
      return deserialize<_imwz1igh.HerDoctorSummary>(data['data']);
    }
    if (dataClassName == 'HerProfile') {
      return deserialize<_ie77bh0x.HerProfile>(data['data']);
    }
    if (dataClassName == 'HerSymptom') {
      return deserialize<_if5nfbz7.HerSymptom>(data['data']);
    }
    if (dataClassName == 'JsonPayloadDto') {
      return deserialize<_imnxb26u.JsonPayloadDto>(data['data']);
    }
    if (dataClassName == 'MedicationSchedule') {
      return deserialize<_iqz5yyjw.MedicationSchedule>(data['data']);
    }
    if (dataClassName == 'PatientAccount') {
      return deserialize<_i5yj55fn.PatientAccount>(data['data']);
    }
    if (dataClassName == 'PatientProfile') {
      return deserialize<_i0hjmjfd.PatientProfile>(data['data']);
    }
    if (dataClassName == 'PatientSessionDto') {
      return deserialize<_i2dt5h8o.PatientSessionDto>(data['data']);
    }
    if (dataClassName == 'PatientSessionToken') {
      return deserialize<_izzw3xgo.PatientSessionToken>(data['data']);
    }
    if (dataClassName == 'TriageEncounter') {
      return deserialize<_iqyuz204.TriageEncounter>(data['data']);
    }
    if (dataClassName == 'TriageReplyDto') {
      return deserialize<_ioamfie0.TriageReplyDto>(data['data']);
    }
    if (dataClassName == 'VitalisCheckIn') {
      return deserialize<_ic68tfe6.VitalisCheckIn>(data['data']);
    }
    if (dataClassName == 'VitalisProfile') {
      return deserialize<_idj1bptt.VitalisProfile>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('jeevika', this);
    _iacc.Protocol().registerHostProtocol('jeevika', this);
  }

  @override
  String getModuleName() => 'jeevika';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
