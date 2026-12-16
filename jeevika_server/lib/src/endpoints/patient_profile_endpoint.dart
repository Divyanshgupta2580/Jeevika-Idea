import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_security_service.dart';

class PatientProfileEndpoint extends Endpoint {
  Future<PatientProfile> getProfile(Session session, String token) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    var profile = await PatientProfile.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (profile == null) {
      final account = await PatientAccount.db.findFirstRow(
        session,
        where: (t) => t.patientId.equals(patientId),
      );
      await AuthSecurityService.ensurePatientRecordsInitialized(
        session,
        patientId: patientId,
        name: account?.name ?? 'Jeevika Patient',
        phone: account?.phone ?? '',
        email: account?.email,
        abhaNumber: account?.abhaNumber,
        isDemo: patientId == AuthSecurityService.demoPatientId,
      );
      profile = await PatientProfile.db.findFirstRow(
        session,
        where: (t) => t.patientId.equals(patientId),
      );
    }
    return profile!;
  }

  Future<PatientProfile> updateProfile(
    Session session,
    String token,
    PatientProfile incoming,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final existing = await getProfile(session, token);
    final now = DateTime.now().toUtc();

    final updated = existing.copyWith(
      name: incoming.name,
      dob: incoming.dob,
      sex: incoming.sex,
      bloodGroup: incoming.bloodGroup,
      heightCm: incoming.heightCm,
      weightKg: incoming.weightKg,
      waistCircumferenceCm: incoming.waistCircumferenceCm,
      emergencyContact: incoming.emergencyContact,
      address: incoming.address,
      chronicConditions: incoming.chronicConditions,
      allergies: incoming.allergies,
      medications: incoming.medications,
      primaryDosha: incoming.primaryDosha,
      secondaryDosha: incoming.secondaryDosha,
      prakritiSummary: incoming.prakritiSummary,
      agniType: incoming.agniType,
      dietPreference: incoming.dietPreference,
      sleepHours: incoming.sleepHours,
      stressLevel: incoming.stressLevel,
      primaryFocus: incoming.primaryFocus,
      themeMode: incoming.themeMode,
      language: incoming.language,
      onboardingComplete: incoming.onboardingComplete,
      updatedAt: now,
    );

    final saved = await PatientProfile.db.updateRow(session, updated);

    if (incoming.onboardingComplete) {
      final account = await PatientAccount.db.findFirstRow(
        session,
        where: (t) => t.patientId.equals(patientId),
      );
      if (account != null && !account.onboardingComplete) {
        await PatientAccount.db.updateRow(
          session,
          account.copyWith(onboardingComplete: true, updatedAt: now),
        );
      }
    }

    return saved;
  }

  Future<PatientProfile> updatePreferences(
    Session session,
    String token, {
    String? primaryFocus,
    String? themeMode,
    String? language,
  }) async {
    final existing = await getProfile(session, token);
    final updated = existing.copyWith(
      primaryFocus: primaryFocus ?? existing.primaryFocus,
      themeMode: themeMode ?? existing.themeMode,
      language: language ?? existing.language,
      updatedAt: DateTime.now().toUtc(),
    );
    return PatientProfile.db.updateRow(session, updated);
  }
}
