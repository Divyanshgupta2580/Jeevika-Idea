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
import 'package:jeevika_server/src/generated/her_cycle.dart' as _ieqep3mx;
import 'package:jeevika_server/src/generated/her_profile.dart' as _iqu9zmnf;
import 'package:jeevika_server/src/generated/patient_profile.dart' as _ix6p0xtx;
import 'package:jeevika_server/src/generated/vitalis_profile.dart' as _ie2iwmim;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../endpoints/care_plan_endpoint.dart' as _icga12e6;
import '../endpoints/her_endpoint.dart' as _i7k1gnqm;
import '../endpoints/patient_auth_endpoint.dart' as _i8wf81jt;
import '../endpoints/patient_profile_endpoint.dart' as _ihiiz4mz;
import '../endpoints/triage_endpoint.dart' as _ie9lsbmj;
import '../endpoints/vitalis_endpoint.dart' as _ire5cpb0;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'carePlan': _icga12e6.CarePlanEndpoint()
        ..initialize(
          server,
          'carePlan',
          null,
        ),
      'her': _i7k1gnqm.HerEndpoint()
        ..initialize(
          server,
          'her',
          null,
        ),
      'patientAuth': _i8wf81jt.PatientAuthEndpoint()
        ..initialize(
          server,
          'patientAuth',
          null,
        ),
      'patientProfile': _ihiiz4mz.PatientProfileEndpoint()
        ..initialize(
          server,
          'patientProfile',
          null,
        ),
      'triage': _ie9lsbmj.TriageEndpoint()
        ..initialize(
          server,
          'triage',
          null,
        ),
      'vitalis': _ire5cpb0.VitalisEndpoint()
        ..initialize(
          server,
          'vitalis',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['carePlan'] = _is.EndpointConnector(
      name: 'carePlan',
      endpoint: endpoints['carePlan']!,
      methodConnectors: {
        'getCarePlan': _is.MethodConnector(
          name: 'getCarePlan',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['carePlan'] as _icga12e6.CarePlanEndpoint)
                  .getCarePlan(
                    session,
                    params['token'],
                  ),
        ),
        'toggleMedicationTaken': _is.MethodConnector(
          name: 'toggleMedicationTaken',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'itemKey': _is.ParameterDescription(
              name: 'itemKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'isTaken': _is.ParameterDescription(
              name: 'isTaken',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['carePlan'] as _icga12e6.CarePlanEndpoint)
                  .toggleMedicationTaken(
                    session,
                    params['token'],
                    params['itemKey'],
                    params['isTaken'],
                  ),
        ),
        'toggleMedicationReminder': _is.MethodConnector(
          name: 'toggleMedicationReminder',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'itemKey': _is.ParameterDescription(
              name: 'itemKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'enabled': _is.ParameterDescription(
              name: 'enabled',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['carePlan'] as _icga12e6.CarePlanEndpoint)
                  .toggleMedicationReminder(
                    session,
                    params['token'],
                    params['itemKey'],
                    params['enabled'],
                  ),
        ),
        'updateRoutineAlarms': _is.MethodConnector(
          name: 'updateRoutineAlarms',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'morningAlarm': _is.ParameterDescription(
              name: 'morningAlarm',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'afternoonAlarm': _is.ParameterDescription(
              name: 'afternoonAlarm',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'nightAlarm': _is.ParameterDescription(
              name: 'nightAlarm',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'soundAlerts': _is.ParameterDescription(
              name: 'soundAlerts',
              type: _is.getType<bool>(),
              nullable: false,
            ),
            'vibrationAlerts': _is.ParameterDescription(
              name: 'vibrationAlerts',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['carePlan'] as _icga12e6.CarePlanEndpoint)
                  .updateRoutineAlarms(
                    session,
                    params['token'],
                    params['morningAlarm'],
                    params['afternoonAlarm'],
                    params['nightAlarm'],
                    params['soundAlerts'],
                    params['vibrationAlerts'],
                  ),
        ),
      },
    );
    connectors['her'] = _is.EndpointConnector(
      name: 'her',
      endpoint: endpoints['her']!,
      methodConnectors: {
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['her'] as _i7k1gnqm.HerEndpoint).getProfile(
                session,
                params['token'],
              ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incoming': _is.ParameterDescription(
              name: 'incoming',
              type: _is.getType<_iqu9zmnf.HerProfile>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).updateProfile(
                    session,
                    params['token'],
                    params['incoming'],
                  ),
        ),
        'getCycles': _is.MethodConnector(
          name: 'getCycles',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['her'] as _i7k1gnqm.HerEndpoint).getCycles(
                session,
                params['token'],
              ),
        ),
        'logCycle': _is.MethodConnector(
          name: 'logCycle',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incoming': _is.ParameterDescription(
              name: 'incoming',
              type: _is.getType<_ieqep3mx.HerCycle>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['her'] as _i7k1gnqm.HerEndpoint).logCycle(
                session,
                params['token'],
                params['incoming'],
              ),
        ),
        'getTodayPhase': _is.MethodConnector(
          name: 'getTodayPhase',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'date': _is.ParameterDescription(
              name: 'date',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).getTodayPhase(
                    session,
                    params['token'],
                    date: params['date'],
                  ),
        ),
        'getMonthPhases': _is.MethodConnector(
          name: 'getMonthPhases',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'year': _is.ParameterDescription(
              name: 'year',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'month': _is.ParameterDescription(
              name: 'month',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).getMonthPhases(
                    session,
                    params['token'],
                    params['year'],
                    params['month'],
                  ),
        ),
        'getPcodAssessment': _is.MethodConnector(
          name: 'getPcodAssessment',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).getPcodAssessment(
                    session,
                    params['token'],
                  ),
        ),
        'getSymptoms': _is.MethodConnector(
          name: 'getSymptoms',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).getSymptoms(
                    session,
                    params['token'],
                  ),
        ),
        'logSymptom': _is.MethodConnector(
          name: 'logSymptom',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'date': _is.ParameterDescription(
              name: 'date',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'symptomType': _is.ParameterDescription(
              name: 'symptomType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'severity': _is.ParameterDescription(
              name: 'severity',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'notes': _is.ParameterDescription(
              name: 'notes',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['her'] as _i7k1gnqm.HerEndpoint).logSymptom(
                session,
                params['token'],
                params['date'],
                params['symptomType'],
                params['severity'],
                notes: params['notes'],
              ),
        ),
        'evaluateScreening': _is.MethodConnector(
          name: 'evaluateScreening',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'type': _is.ParameterDescription(
              name: 'type',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'answers': _is.ParameterDescription(
              name: 'answers',
              type: _is.getType<Map<String, String>>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).evaluateScreening(
                    session,
                    params['token'],
                    params['type'],
                    params['answers'],
                  ),
        ),
        'getWellness': _is.MethodConnector(
          name: 'getWellness',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).getWellness(
                    session,
                    params['token'],
                    category: params['category'],
                  ),
        ),
        'generateDoctorSummary': _is.MethodConnector(
          name: 'generateDoctorSummary',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['her'] as _i7k1gnqm.HerEndpoint)
                  .generateDoctorSummary(
                    session,
                    params['token'],
                  ),
        ),
        'revokeDoctorSummary': _is.MethodConnector(
          name: 'revokeDoctorSummary',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'summaryKey': _is.ParameterDescription(
              name: 'summaryKey',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['her'] as _i7k1gnqm.HerEndpoint)
                  .revokeDoctorSummary(
                    session,
                    params['token'],
                    params['summaryKey'],
                  ),
        ),
        'seedDemoScenario': _is.MethodConnector(
          name: 'seedDemoScenario',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'scenario': _is.ParameterDescription(
              name: 'scenario',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['her'] as _i7k1gnqm.HerEndpoint).seedDemoScenario(
                    session,
                    params['token'],
                    params['scenario'],
                  ),
        ),
      },
    );
    connectors['patientAuth'] = _is.EndpointConnector(
      name: 'patientAuth',
      endpoint: endpoints['patientAuth']!,
      methodConnectors: {
        'demoLogin': _is.MethodConnector(
          name: 'demoLogin',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientAuth'] as _i8wf81jt.PatientAuthEndpoint)
                      .demoLogin(session),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'identifier': _is.ParameterDescription(
              name: 'identifier',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientAuth'] as _i8wf81jt.PatientAuthEndpoint)
                      .login(
                        session,
                        params['identifier'],
                        params['password'],
                      ),
        ),
        'signup': _is.MethodConnector(
          name: 'signup',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'phone': _is.ParameterDescription(
              name: 'phone',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'abhaNumber': _is.ParameterDescription(
              name: 'abhaNumber',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientAuth'] as _i8wf81jt.PatientAuthEndpoint)
                      .signup(
                        session,
                        params['name'],
                        params['phone'],
                        params['password'],
                        email: params['email'],
                        abhaNumber: params['abhaNumber'],
                      ),
        ),
        'verifySession': _is.MethodConnector(
          name: 'verifySession',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientAuth'] as _i8wf81jt.PatientAuthEndpoint)
                      .verifySession(
                        session,
                        params['token'],
                      ),
        ),
        'logout': _is.MethodConnector(
          name: 'logout',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientAuth'] as _i8wf81jt.PatientAuthEndpoint)
                      .logout(
                        session,
                        params['token'],
                      ),
        ),
      },
    );
    connectors['patientProfile'] = _is.EndpointConnector(
      name: 'patientProfile',
      endpoint: endpoints['patientProfile']!,
      methodConnectors: {
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientProfile']
                          as _ihiiz4mz.PatientProfileEndpoint)
                      .getProfile(
                        session,
                        params['token'],
                      ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incoming': _is.ParameterDescription(
              name: 'incoming',
              type: _is.getType<_ix6p0xtx.PatientProfile>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientProfile']
                          as _ihiiz4mz.PatientProfileEndpoint)
                      .updateProfile(
                        session,
                        params['token'],
                        params['incoming'],
                      ),
        ),
        'updatePreferences': _is.MethodConnector(
          name: 'updatePreferences',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'primaryFocus': _is.ParameterDescription(
              name: 'primaryFocus',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'themeMode': _is.ParameterDescription(
              name: 'themeMode',
              type: _is.getType<String?>(),
              nullable: true,
            ),
            'language': _is.ParameterDescription(
              name: 'language',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['patientProfile']
                          as _ihiiz4mz.PatientProfileEndpoint)
                      .updatePreferences(
                        session,
                        params['token'],
                        primaryFocus: params['primaryFocus'],
                        themeMode: params['themeMode'],
                        language: params['language'],
                      ),
        ),
      },
    );
    connectors['triage'] = _is.EndpointConnector(
      name: 'triage',
      endpoint: endpoints['triage']!,
      methodConnectors: {
        'evaluateChat': _is.MethodConnector(
          name: 'evaluateChat',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'input': _is.ParameterDescription(
              name: 'input',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'systemType': _is.ParameterDescription(
              name: 'systemType',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'stepIndex': _is.ParameterDescription(
              name: 'stepIndex',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['triage'] as _ie9lsbmj.TriageEndpoint)
                  .evaluateChat(
                    session,
                    params['token'],
                    params['input'],
                    params['systemType'],
                    params['stepIndex'],
                  ),
        ),
        'submitEncounter': _is.MethodConnector(
          name: 'submitEncounter',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'chiefComplaint': _is.ParameterDescription(
              name: 'chiefComplaint',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'systemType': _is.ParameterDescription(
              name: 'systemType',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['triage'] as _ie9lsbmj.TriageEndpoint)
                  .submitEncounter(
                    session,
                    params['token'],
                    params['chiefComplaint'],
                    params['systemType'],
                  ),
        ),
        'getEncounters': _is.MethodConnector(
          name: 'getEncounters',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['triage'] as _ie9lsbmj.TriageEndpoint)
                  .getEncounters(
                    session,
                    params['token'],
                  ),
        ),
      },
    );
    connectors['vitalis'] = _is.EndpointConnector(
      name: 'vitalis',
      endpoint: endpoints['vitalis']!,
      methodConnectors: {
        'getProfile': _is.MethodConnector(
          name: 'getProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getProfile(
                    session,
                    params['token'],
                  ),
        ),
        'updateProfile': _is.MethodConnector(
          name: 'updateProfile',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incoming': _is.ParameterDescription(
              name: 'incoming',
              type: _is.getType<_ie2iwmim.VitalisProfile>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .updateProfile(
                    session,
                    params['token'],
                    params['incoming'],
                  ),
        ),
        'recordCheckIn': _is.MethodConnector(
          name: 'recordCheckIn',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'weeklyActivityMinutes': _is.ParameterDescription(
              name: 'weeklyActivityMinutes',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'weeklyStrengthSessions': _is.ParameterDescription(
              name: 'weeklyStrengthSessions',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'averageSleepHours': _is.ParameterDescription(
              name: 'averageSleepHours',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'activityAdherencePercent': _is.ParameterDescription(
              name: 'activityAdherencePercent',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'fatigueRating': _is.ParameterDescription(
              name: 'fatigueRating',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'symptomsDuringExercise': _is.ParameterDescription(
              name: 'symptomsDuringExercise',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .recordCheckIn(
                    session,
                    params['token'],
                    weeklyActivityMinutes: params['weeklyActivityMinutes'],
                    weeklyStrengthSessions: params['weeklyStrengthSessions'],
                    averageSleepHours: params['averageSleepHours'],
                    activityAdherencePercent:
                        params['activityAdherencePercent'],
                    fatigueRating: params['fatigueRating'],
                    symptomsDuringExercise: params['symptomsDuringExercise'],
                  ),
        ),
        'getHealthspanIndex': _is.MethodConnector(
          name: 'getHealthspanIndex',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getHealthspanIndex(
                    session,
                    params['token'],
                  ),
        ),
        'getBiomarkerTrend': _is.MethodConnector(
          name: 'getBiomarkerTrend',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getBiomarkerTrend(
                    session,
                    params['token'],
                  ),
        ),
        'getCardioFitness': _is.MethodConnector(
          name: 'getCardioFitness',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getCardioFitness(
                    session,
                    params['token'],
                  ),
        ),
        'getDailyReadiness': _is.MethodConnector(
          name: 'getDailyReadiness',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getDailyReadiness(
                    session,
                    params['token'],
                  ),
        ),
        'getExercisePlan': _is.MethodConnector(
          name: 'getExercisePlan',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getExercisePlan(
                    session,
                    params['token'],
                  ),
        ),
        'getNutritionPlan': _is.MethodConnector(
          name: 'getNutritionPlan',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getNutritionPlan(
                    session,
                    params['token'],
                  ),
        ),
        'getPreventiveCare': _is.MethodConnector(
          name: 'getPreventiveCare',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getPreventiveCare(
                    session,
                    params['token'],
                  ),
        ),
        'getRecommendations': _is.MethodConnector(
          name: 'getRecommendations',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getRecommendations(
                    session,
                    params['token'],
                  ),
        ),
        'getDoctorSummary': _is.MethodConnector(
          name: 'getDoctorSummary',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .getDoctorSummary(
                    session,
                    params['token'],
                  ),
        ),
        'askCopilot': _is.MethodConnector(
          name: 'askCopilot',
          params: {
            'token': _is.ParameterDescription(
              name: 'token',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'message': _is.ParameterDescription(
              name: 'message',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['vitalis'] as _ire5cpb0.VitalisEndpoint)
                  .askCopilot(
                    session,
                    params['token'],
                    params['message'],
                  ),
        ),
      },
    );
  }
}
