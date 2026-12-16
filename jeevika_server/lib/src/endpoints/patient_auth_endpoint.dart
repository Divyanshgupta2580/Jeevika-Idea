import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_security_service.dart';

class PatientAuthEndpoint extends Endpoint {
  Future<PatientSessionDto> demoLogin(Session session) async {
    final account = await AuthSecurityService.ensureDemoAccount(session);
    return AuthSecurityService.issueSessionForAccount(session, account);
  }

  Future<PatientSessionDto> login(
    Session session,
    String identifier,
    String password,
  ) async {
    await AuthSecurityService.ensureDemoAccount(session);

    final trimmed = identifier.trim();
    if (trimmed.isEmpty || password.isEmpty) {
      throw Exception('Identifier and password are required');
    }

    final normalizedPhone = AuthSecurityService.normalizePhone(trimmed);
    final lowered = trimmed.toLowerCase();

    var account = await PatientAccount.db.findFirstRow(
      session,
      where: (t) =>
          t.phone.equals(normalizedPhone) |
          t.email.equals(lowered) |
          t.abhaNumber.equals(trimmed),
    );

    if (account == null && normalizedPhone.length == 10) {
      account = await PatientAccount.db.findFirstRow(
        session,
        where: (t) => t.phone.equals('+91$normalizedPhone'),
      );
    }

    if (account == null ||
        !AuthSecurityService.verifyPassword(password, account.passwordHash)) {
      throw Exception('Invalid phone number, email, or password');
    }

    await AuthSecurityService.ensurePatientRecordsInitialized(
      session,
      patientId: account.patientId,
      name: account.name,
      phone: account.phone,
      email: account.email,
      abhaNumber: account.abhaNumber,
      isDemo: account.patientId == AuthSecurityService.demoPatientId,
    );

    return AuthSecurityService.issueSessionForAccount(session, account);
  }

  Future<PatientSessionDto> signup(
    Session session,
    String name,
    String phone,
    String password, {
    String? email,
    String? abhaNumber,
  }) async {
    final cleanName = name.trim();
    final cleanPhone = AuthSecurityService.normalizePhone(phone);
    final cleanEmail = email?.trim().isEmpty == true
        ? null
        : email?.trim().toLowerCase();
    final cleanAbha = abhaNumber?.trim().isEmpty == true
        ? null
        : abhaNumber?.trim();

    if (cleanName.length < 2) {
      throw Exception('Please enter your full name');
    }
    if (cleanPhone.length < 8) {
      throw Exception('Please enter a valid mobile number');
    }
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }

    final existing = await PatientAccount.db.findFirstRow(
      session,
      where: (t) => cleanEmail != null
          ? (t.phone.equals(cleanPhone) | t.email.equals(cleanEmail))
          : t.phone.equals(cleanPhone),
    );
    if (existing != null) {
      throw Exception(
        'An account with this phone number or email already exists',
      );
    }

    final now = DateTime.now().toUtc();
    final suffix = (100000 + Random.secure().nextInt(899999)).toString();
    final patientId = 'pat-$suffix';

    final account = await PatientAccount.db.insertRow(
      session,
      PatientAccount(
        patientId: patientId,
        name: cleanName,
        phone: cleanPhone,
        email: cleanEmail,
        abhaNumber: cleanAbha,
        passwordHash: AuthSecurityService.hashPassword(password),
        onboardingComplete: false,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await AuthSecurityService.ensurePatientRecordsInitialized(
      session,
      patientId: account.patientId,
      name: account.name,
      phone: account.phone,
      email: account.email,
      abhaNumber: account.abhaNumber,
      isDemo: false,
    );

    return AuthSecurityService.issueSessionForAccount(session, account);
  }

  Future<PatientSessionDto?> verifySession(
    Session session,
    String token,
  ) async {
    if (token.trim().isEmpty) return null;
    final tokenDigest = AuthSecurityService.hashToken(token.trim());
    final tokenRow = await PatientSessionToken.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(tokenDigest),
    );
    if (tokenRow == null ||
        !tokenRow.expiresAt.isAfter(DateTime.now().toUtc())) {
      if (tokenRow != null) {
        await PatientSessionToken.db.deleteRow(session, tokenRow);
      }
      return null;
    }

    final account = await PatientAccount.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(tokenRow.patientId),
    );
    if (account == null) return null;

    return PatientSessionDto(
      token: token.trim(),
      patientId: account.patientId,
      patientName: account.name,
      phone: account.phone,
      email: account.email,
      abhaNumber: account.abhaNumber,
      onboardingComplete: account.onboardingComplete,
      expiresAt: tokenRow.expiresAt,
    );
  }

  Future<bool> logout(Session session, String token) async {
    if (token.trim().isEmpty) return true;
    final tokenDigest = AuthSecurityService.hashToken(token.trim());
    final row = await PatientSessionToken.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(tokenDigest),
    );
    if (row != null) {
      await PatientSessionToken.db.deleteRow(session, row);
    }
    return true;
  }
}
