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
import 'package:jeevika_server/src/generated/her_symptom.dart' as _ik7uoa40;
import 'package:jeevika_server/src/generated/triage_encounter.dart'
    as _ifqk5g4w;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i9y2gpe3.CarePlan>,
          _is.getType<_ieknd002.CarePlanBundle>,
          _is.getType<_i8ydazd3.HerCycle>,
          _is.getType<_imwz1igh.HerDoctorSummary>,
          _is.getType<_ie77bh0x.HerProfile>,
          _is.getType<_if5nfbz7.HerSymptom>,
          _is.getType<_imnxb26u.JsonPayloadDto>,
          _is.getType<_iqz5yyjw.MedicationSchedule>,
          _is.getType<_i5yj55fn.PatientAccount>,
          _is.getType<_i0hjmjfd.PatientProfile>,
          _is.getType<_i2dt5h8o.PatientSessionDto>,
          _is.getType<_izzw3xgo.PatientSessionToken>,
          _is.getType<_iqyuz204.TriageEncounter>,
          _is.getType<_ioamfie0.TriageReplyDto>,
          _is.getType<_ic68tfe6.VitalisCheckIn>,
          _is.getType<_idj1bptt.VitalisProfile>,
          _is.getType<_i9y2gpe3.CarePlan?>,
          _is.getType<_ieknd002.CarePlanBundle?>,
          _is.getType<_i8ydazd3.HerCycle?>,
          _is.getType<_imwz1igh.HerDoctorSummary?>,
          _is.getType<_ie77bh0x.HerProfile?>,
          _is.getType<_if5nfbz7.HerSymptom?>,
          _is.getType<_imnxb26u.JsonPayloadDto?>,
          _is.getType<_iqz5yyjw.MedicationSchedule?>,
          _is.getType<_i5yj55fn.PatientAccount?>,
          _is.getType<_i0hjmjfd.PatientProfile?>,
          _is.getType<_i2dt5h8o.PatientSessionDto?>,
          _is.getType<_izzw3xgo.PatientSessionToken?>,
          _is.getType<_iqyuz204.TriageEncounter?>,
          _is.getType<_ioamfie0.TriageReplyDto?>,
          _is.getType<_ic68tfe6.VitalisCheckIn?>,
          _is.getType<_idj1bptt.VitalisProfile?>,
          _is.getType<List<String>>,
          _is.getType<List<_iqz5yyjw.MedicationSchedule>>,
          _is.getType<List<_ik7uoa40.HerSymptom>>,
          _is.getType<Map<String, String>>,
          _is.getType<List<_ifqk5g4w.TriageEncounter>>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'care_plan',
      dartName: 'CarePlan',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'rxId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'doctorName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'specialty',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'hospital',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'opdRoom',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'prescriptionDate',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'validTillDate',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dietRestrictions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'hydrationTarget',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'followUpDate',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'doctorNotes',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'streakDays',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'morningAlarm',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'afternoonAlarm',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'nightAlarm',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'soundAlerts',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'vibrationAlerts',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'care_plan_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'her_cycle',
      dartName: 'HerCycle',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'cycleKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'startDate',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'endDate',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'cycleLengthDays',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'periodLengthDays',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'flowIntensity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'crampsSeverity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'her_cycle_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'cycleKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'her_cycle_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'her_doctor_summary',
      dartName: 'HerDoctorSummary',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'summaryKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'generatedAt',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'periodSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'cycleRegularity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'redFlags',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'clinicalNotes',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'her_summary_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'summaryKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'her_summary_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'her_profile',
      dartName: 'HerProfile',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'yearOfBirth',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'menarcheAge',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'isPregnantOrLactating',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'hormonalContraception',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'dietPreference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'knownConditions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'mobilityRestrictions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'allergies',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'lifestyleGoals',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'lastPeriodStartDate',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'typicalCycleDays',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'typicalPeriodDays',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'cycleRegularity',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'primaryGoal',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pcodSymptoms',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'her_profile_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'her_symptom',
      dartName: 'HerSymptom',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'symptomKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'date',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'symptomType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'severity',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'notes',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'flagged',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'flagReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'her_symptom_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'symptomKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'her_symptom_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'medication_schedule',
      dartName: 'MedicationSchedule',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'itemKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'prescriptionId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dosageForm',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'strength',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'timeSlot',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scheduledTime',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'instructions',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'isTaken',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'reminderEnabled',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'takenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'med_schedule_item_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'itemKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'med_schedule_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'patient_account',
      dartName: 'PatientAccount',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'abhaNumber',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'passwordHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'onboardingComplete',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'patient_account_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'patient_account_phone_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'phone',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'patient_account_email_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'email',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'patient_profile',
      dartName: 'PatientProfile',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'name',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'phone',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'email',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'dob',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'bloodGroup',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'heightCm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'weightKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'waistCircumferenceCm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'abhaNumber',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'emergencyContact',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'address',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'chronicConditions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'allergies',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'medications',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'primaryDosha',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'secondaryDosha',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'prakritiSummary',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'agniType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'dietPreference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'sleepHours',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'stressLevel',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'primaryFocus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'themeMode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'onboardingComplete',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'patient_profile_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'patient_session_token',
      dartName: 'PatientSessionToken',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'expiresAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'patient_session_token_hash_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'patient_session_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'triage_encounter',
      dartName: 'TriageEncounter',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'encounterKey',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'patientName',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'chiefComplaint',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'systemType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'triageTier',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'redFlagTriggered',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'triggerSymptoms',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'tokenNumber',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'triage_encounter_key_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'encounterKey',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'triage_encounter_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'vitalis_checkin',
      dartName: 'VitalisCheckIn',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'weeklyActivityMinutes',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'weeklyStrengthSessions',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'averageSleepHours',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'activityAdherencePercent',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
        _isp.ColumnDefinition(
          name: 'fatigueRating',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'symptomsDuringExercise',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'hpiScore',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'recordedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'vitalis_checkin_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'vitalis_profile',
      dartName: 'VitalisProfile',
      schema: 'public',
      module: 'jeevika',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'patientId',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'yearOfBirth',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'sex',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'heightCm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'weightKg',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'waistCircumferenceCm',
          columnType: _isp.ColumnType.doublePrecision,
          isNullable: true,
          dartType: 'double?',
        ),
        _isp.ColumnDefinition(
          name: 'diagnosedConditions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'medications',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'allergies',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'dietPreference',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'activityLimitations',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'goals',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'smokingStatus',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'alcoholIntake',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'clinicianRestrictedExertion',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'onboardingVersion',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'vitalis_profile_patient_id_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'patientId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i9y2gpe3.CarePlan?>()) {
      return (data != null ? _i9y2gpe3.CarePlan.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ieknd002.CarePlanBundle?>()) {
      return (data != null ? _ieknd002.CarePlanBundle.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i8ydazd3.HerCycle?>()) {
      return (data != null ? _i8ydazd3.HerCycle.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imwz1igh.HerDoctorSummary?>()) {
      return (data != null ? _imwz1igh.HerDoctorSummary.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ie77bh0x.HerProfile?>()) {
      return (data != null ? _ie77bh0x.HerProfile.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_if5nfbz7.HerSymptom?>()) {
      return (data != null ? _if5nfbz7.HerSymptom.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_imnxb26u.JsonPayloadDto?>()) {
      return (data != null ? _imnxb26u.JsonPayloadDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iqz5yyjw.MedicationSchedule?>()) {
      return (data != null ? _iqz5yyjw.MedicationSchedule.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i5yj55fn.PatientAccount?>()) {
      return (data != null ? _i5yj55fn.PatientAccount.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i0hjmjfd.PatientProfile?>()) {
      return (data != null ? _i0hjmjfd.PatientProfile.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_i2dt5h8o.PatientSessionDto?>()) {
      return (data != null ? _i2dt5h8o.PatientSessionDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_izzw3xgo.PatientSessionToken?>()) {
      return (data != null
              ? _izzw3xgo.PatientSessionToken.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_iqyuz204.TriageEncounter?>()) {
      return (data != null ? _iqyuz204.TriageEncounter.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ioamfie0.TriageReplyDto?>()) {
      return (data != null ? _ioamfie0.TriageReplyDto.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ic68tfe6.VitalisCheckIn?>()) {
      return (data != null ? _ic68tfe6.VitalisCheckIn.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_idj1bptt.VitalisProfile?>()) {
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
    if (t == List<_ik7uoa40.HerSymptom>) {
      return (data as List)
              .map((e) => deserialize<_ik7uoa40.HerSymptom>(e))
              .toList()
          as T;
    }
    if (t == Map<String, String>) {
      return (data as Map).map(
            (k, v) => MapEntry(deserialize<String>(k), deserialize<String>(v)),
          )
          as T;
    }
    if (t == List<_ifqk5g4w.TriageEncounter>) {
      return (data as List)
              .map((e) => deserialize<_ifqk5g4w.TriageEncounter>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('jeevika', this);
    _iacs.Protocol().registerHostProtocol('jeevika', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i9y2gpe3.CarePlan:
        return _i9y2gpe3.CarePlan.t;
      case _i8ydazd3.HerCycle:
        return _i8ydazd3.HerCycle.t;
      case _imwz1igh.HerDoctorSummary:
        return _imwz1igh.HerDoctorSummary.t;
      case _ie77bh0x.HerProfile:
        return _ie77bh0x.HerProfile.t;
      case _if5nfbz7.HerSymptom:
        return _if5nfbz7.HerSymptom.t;
      case _iqz5yyjw.MedicationSchedule:
        return _iqz5yyjw.MedicationSchedule.t;
      case _i5yj55fn.PatientAccount:
        return _i5yj55fn.PatientAccount.t;
      case _i0hjmjfd.PatientProfile:
        return _i0hjmjfd.PatientProfile.t;
      case _izzw3xgo.PatientSessionToken:
        return _izzw3xgo.PatientSessionToken.t;
      case _iqyuz204.TriageEncounter:
        return _iqyuz204.TriageEncounter.t;
      case _ic68tfe6.VitalisCheckIn:
        return _ic68tfe6.VitalisCheckIn.t;
      case _idj1bptt.VitalisProfile:
        return _idj1bptt.VitalisProfile.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
