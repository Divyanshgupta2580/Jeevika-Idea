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
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:jeevika_client/src/protocol/care_plan_bundle.dart' as _i65y2927;
import 'package:jeevika_client/src/protocol/her_cycle.dart' as _ixosnwjx;
import 'package:jeevika_client/src/protocol/her_doctor_summary.dart'
    as _iquza51t;
import 'package:jeevika_client/src/protocol/her_profile.dart' as _iydssfrf;
import 'package:jeevika_client/src/protocol/her_symptom.dart' as _iehnuazk;
import 'package:jeevika_client/src/protocol/json_payload_dto.dart' as _iinukwmh;
import 'package:jeevika_client/src/protocol/patient_profile.dart' as _i7syr0tf;
import 'package:jeevika_client/src/protocol/patient_session_dto.dart'
    as _ibqo8xcb;
import 'package:jeevika_client/src/protocol/triage_encounter.dart' as _izbufesv;
import 'package:jeevika_client/src/protocol/triage_reply_dto.dart' as _ijuwgefm;
import 'package:jeevika_client/src/protocol/vitalis_profile.dart' as _ik3mw7xu;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// {@category Endpoint}
class EndpointCarePlan extends _isc.EndpointRef {
  EndpointCarePlan(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'carePlan';

  _ida.Future<_i65y2927.CarePlanBundle> getCarePlan(String token) =>
      caller.callServerEndpoint<_i65y2927.CarePlanBundle>(
        'carePlan',
        'getCarePlan',
        {'token': token},
      );

  _ida.Future<_i65y2927.CarePlanBundle> toggleMedicationTaken(
    String token,
    String itemKey,
    bool isTaken,
  ) => caller.callServerEndpoint<_i65y2927.CarePlanBundle>(
    'carePlan',
    'toggleMedicationTaken',
    {
      'token': token,
      'itemKey': itemKey,
      'isTaken': isTaken,
    },
  );

  _ida.Future<_i65y2927.CarePlanBundle> toggleMedicationReminder(
    String token,
    String itemKey,
    bool enabled,
  ) => caller.callServerEndpoint<_i65y2927.CarePlanBundle>(
    'carePlan',
    'toggleMedicationReminder',
    {
      'token': token,
      'itemKey': itemKey,
      'enabled': enabled,
    },
  );

  _ida.Future<_i65y2927.CarePlanBundle> updateRoutineAlarms(
    String token,
    String morningAlarm,
    String afternoonAlarm,
    String nightAlarm,
    bool soundAlerts,
    bool vibrationAlerts,
  ) => caller.callServerEndpoint<_i65y2927.CarePlanBundle>(
    'carePlan',
    'updateRoutineAlarms',
    {
      'token': token,
      'morningAlarm': morningAlarm,
      'afternoonAlarm': afternoonAlarm,
      'nightAlarm': nightAlarm,
      'soundAlerts': soundAlerts,
      'vibrationAlerts': vibrationAlerts,
    },
  );
}

/// {@category Endpoint}
class EndpointHer extends _isc.EndpointRef {
  EndpointHer(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'her';

  _ida.Future<_iydssfrf.HerProfile> getProfile(String token) =>
      caller.callServerEndpoint<_iydssfrf.HerProfile>(
        'her',
        'getProfile',
        {'token': token},
      );

  _ida.Future<_iydssfrf.HerProfile> updateProfile(
    String token,
    _iydssfrf.HerProfile incoming,
  ) => caller.callServerEndpoint<_iydssfrf.HerProfile>(
    'her',
    'updateProfile',
    {
      'token': token,
      'incoming': incoming,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> getCycles(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'her',
        'getCycles',
        {'token': token},
      );

  _ida.Future<_ixosnwjx.HerCycle> logCycle(
    String token,
    _ixosnwjx.HerCycle incoming,
  ) => caller.callServerEndpoint<_ixosnwjx.HerCycle>(
    'her',
    'logCycle',
    {
      'token': token,
      'incoming': incoming,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> getTodayPhase(
    String token, {
    String? date,
  }) => caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
    'her',
    'getTodayPhase',
    {
      'token': token,
      'date': date,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> getMonthPhases(
    String token,
    int year,
    int month,
  ) => caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
    'her',
    'getMonthPhases',
    {
      'token': token,
      'year': year,
      'month': month,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> getPcodAssessment(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'her',
        'getPcodAssessment',
        {'token': token},
      );

  _ida.Future<List<_iehnuazk.HerSymptom>> getSymptoms(String token) =>
      caller.callServerEndpoint<List<_iehnuazk.HerSymptom>>(
        'her',
        'getSymptoms',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> logSymptom(
    String token,
    String date,
    String symptomType,
    int severity, {
    String? notes,
  }) => caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
    'her',
    'logSymptom',
    {
      'token': token,
      'date': date,
      'symptomType': symptomType,
      'severity': severity,
      'notes': notes,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> evaluateScreening(
    String token,
    String type,
    Map<String, String> answers,
  ) => caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
    'her',
    'evaluateScreening',
    {
      'token': token,
      'type': type,
      'answers': answers,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> getWellness(
    String token, {
    String? category,
  }) => caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
    'her',
    'getWellness',
    {
      'token': token,
      'category': category,
    },
  );

  _ida.Future<_iquza51t.HerDoctorSummary> generateDoctorSummary(String token) =>
      caller.callServerEndpoint<_iquza51t.HerDoctorSummary>(
        'her',
        'generateDoctorSummary',
        {'token': token},
      );

  _ida.Future<bool> revokeDoctorSummary(
    String token,
    String summaryKey,
  ) => caller.callServerEndpoint<bool>(
    'her',
    'revokeDoctorSummary',
    {
      'token': token,
      'summaryKey': summaryKey,
    },
  );

  _ida.Future<bool> seedDemoScenario(
    String token,
    String scenario,
  ) => caller.callServerEndpoint<bool>(
    'her',
    'seedDemoScenario',
    {
      'token': token,
      'scenario': scenario,
    },
  );
}

/// {@category Endpoint}
class EndpointPatientAuth extends _isc.EndpointRef {
  EndpointPatientAuth(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'patientAuth';

  _ida.Future<_ibqo8xcb.PatientSessionDto> demoLogin() =>
      caller.callServerEndpoint<_ibqo8xcb.PatientSessionDto>(
        'patientAuth',
        'demoLogin',
        {},
      );

  _ida.Future<_ibqo8xcb.PatientSessionDto> login(
    String identifier,
    String password,
  ) => caller.callServerEndpoint<_ibqo8xcb.PatientSessionDto>(
    'patientAuth',
    'login',
    {
      'identifier': identifier,
      'password': password,
    },
  );

  _ida.Future<_ibqo8xcb.PatientSessionDto> signup(
    String name,
    String phone,
    String password, {
    String? email,
    String? abhaNumber,
  }) => caller.callServerEndpoint<_ibqo8xcb.PatientSessionDto>(
    'patientAuth',
    'signup',
    {
      'name': name,
      'phone': phone,
      'password': password,
      'email': email,
      'abhaNumber': abhaNumber,
    },
  );

  _ida.Future<_ibqo8xcb.PatientSessionDto?> verifySession(String token) =>
      caller.callServerEndpoint<_ibqo8xcb.PatientSessionDto?>(
        'patientAuth',
        'verifySession',
        {'token': token},
      );

  _ida.Future<bool> logout(String token) => caller.callServerEndpoint<bool>(
    'patientAuth',
    'logout',
    {'token': token},
  );
}

/// {@category Endpoint}
class EndpointPatientProfile extends _isc.EndpointRef {
  EndpointPatientProfile(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'patientProfile';

  _ida.Future<_i7syr0tf.PatientProfile> getProfile(String token) =>
      caller.callServerEndpoint<_i7syr0tf.PatientProfile>(
        'patientProfile',
        'getProfile',
        {'token': token},
      );

  _ida.Future<_i7syr0tf.PatientProfile> updateProfile(
    String token,
    _i7syr0tf.PatientProfile incoming,
  ) => caller.callServerEndpoint<_i7syr0tf.PatientProfile>(
    'patientProfile',
    'updateProfile',
    {
      'token': token,
      'incoming': incoming,
    },
  );

  _ida.Future<_i7syr0tf.PatientProfile> updatePreferences(
    String token, {
    String? primaryFocus,
    String? themeMode,
    String? language,
  }) => caller.callServerEndpoint<_i7syr0tf.PatientProfile>(
    'patientProfile',
    'updatePreferences',
    {
      'token': token,
      'primaryFocus': primaryFocus,
      'themeMode': themeMode,
      'language': language,
    },
  );
}

/// {@category Endpoint}
class EndpointTriage extends _isc.EndpointRef {
  EndpointTriage(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'triage';

  _ida.Future<_ijuwgefm.TriageReplyDto> evaluateChat(
    String token,
    String input,
    String systemType,
    int stepIndex,
  ) => caller.callServerEndpoint<_ijuwgefm.TriageReplyDto>(
    'triage',
    'evaluateChat',
    {
      'token': token,
      'input': input,
      'systemType': systemType,
      'stepIndex': stepIndex,
    },
  );

  _ida.Future<_izbufesv.TriageEncounter> submitEncounter(
    String token,
    String chiefComplaint,
    String systemType,
  ) => caller.callServerEndpoint<_izbufesv.TriageEncounter>(
    'triage',
    'submitEncounter',
    {
      'token': token,
      'chiefComplaint': chiefComplaint,
      'systemType': systemType,
    },
  );

  _ida.Future<List<_izbufesv.TriageEncounter>> getEncounters(String token) =>
      caller.callServerEndpoint<List<_izbufesv.TriageEncounter>>(
        'triage',
        'getEncounters',
        {'token': token},
      );
}

/// {@category Endpoint}
class EndpointVitalis extends _isc.EndpointRef {
  EndpointVitalis(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'vitalis';

  _ida.Future<_ik3mw7xu.VitalisProfile> getProfile(String token) =>
      caller.callServerEndpoint<_ik3mw7xu.VitalisProfile>(
        'vitalis',
        'getProfile',
        {'token': token},
      );

  _ida.Future<_ik3mw7xu.VitalisProfile> updateProfile(
    String token,
    _ik3mw7xu.VitalisProfile incoming,
  ) => caller.callServerEndpoint<_ik3mw7xu.VitalisProfile>(
    'vitalis',
    'updateProfile',
    {
      'token': token,
      'incoming': incoming,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> recordCheckIn(
    String token, {
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
  }) => caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
    'vitalis',
    'recordCheckIn',
    {
      'token': token,
      'weeklyActivityMinutes': weeklyActivityMinutes,
      'weeklyStrengthSessions': weeklyStrengthSessions,
      'averageSleepHours': averageSleepHours,
      'activityAdherencePercent': activityAdherencePercent,
      'fatigueRating': fatigueRating,
      'symptomsDuringExercise': symptomsDuringExercise,
    },
  );

  _ida.Future<_iinukwmh.JsonPayloadDto> getHealthspanIndex(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getHealthspanIndex',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getBiomarkerTrend(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getBiomarkerTrend',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getCardioFitness(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getCardioFitness',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getDailyReadiness(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getDailyReadiness',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getExercisePlan(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getExercisePlan',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getNutritionPlan(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getNutritionPlan',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getPreventiveCare(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getPreventiveCare',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getRecommendations(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getRecommendations',
        {'token': token},
      );

  _ida.Future<_iinukwmh.JsonPayloadDto> getDoctorSummary(String token) =>
      caller.callServerEndpoint<_iinukwmh.JsonPayloadDto>(
        'vitalis',
        'getDoctorSummary',
        {'token': token},
      );

  _ida.Future<String> askCopilot(
    String token,
    String message,
  ) => caller.callServerEndpoint<String>(
    'vitalis',
    'askCopilot',
    {
      'token': token,
      'message': message,
    },
  );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointCarePlan carePlan = EndpointCarePlan(this);

  late final EndpointHer her = EndpointHer(this);

  late final EndpointPatientAuth patientAuth = EndpointPatientAuth(this);

  late final EndpointPatientProfile patientProfile = EndpointPatientProfile(
    this,
  );

  late final EndpointTriage triage = EndpointTriage(this);

  late final EndpointVitalis vitalis = EndpointVitalis(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'carePlan': carePlan,
    'her': her,
    'patientAuth': patientAuth,
    'patientProfile': patientProfile,
    'triage': triage,
    'vitalis': vitalis,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}
