import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class AuthSecurityService {
  static const demoPatientId = 'pat-048291';
  static const demoPhone = '+919876543210';
  static const demoEmail = 'ramesh.chandra@jeevika.demo';

  static String normalizePhone(String raw) {
    final trimmed = raw.replaceAll(RegExp(r'[\s()-]'), '');
    return trimmed;
  }

  static String hashPassword(String password, [String? existingSalt]) {
    final salt = existingSalt ?? _randomHex(16);
    final digest = sha256.convert(utf8.encode('$salt:$password')).toString();
    return '$salt:$digest';
  }

  static bool verifyPassword(String password, String storedHash) {
    final parts = storedHash.split(':');
    if (parts.length != 2) return false;
    final expected = hashPassword(password, parts[0]);
    if (expected.length != storedHash.length) return false;
    var diff = 0;
    for (var i = 0; i < expected.length; i++) {
      diff |= expected.codeUnitAt(i) ^ storedHash.codeUnitAt(i);
    }
    return diff == 0;
  }

  static String generateToken() => 'jvk_${_randomHex(32)}';

  static String hashToken(String token) =>
      sha256.convert(utf8.encode(token)).toString();

  static String _randomHex(int byteLength) {
    final rng = Random.secure();
    final bytes = List<int>.generate(byteLength, (_) => rng.nextInt(256));
    return bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  }

  static Future<String> requirePatientId(Session session, String token) async {
    if (token.trim().isEmpty) {
      throw Exception('Authentication token is required');
    }
    final tokenDigest = hashToken(token.trim());
    final row = await PatientSessionToken.db.findFirstRow(
      session,
      where: (t) => t.tokenHash.equals(tokenDigest),
    );
    if (row == null || !row.expiresAt.isAfter(DateTime.now().toUtc())) {
      if (row != null) {
        await PatientSessionToken.db.deleteRow(session, row);
      }
      throw Exception('Session invalid or expired');
    }
    return row.patientId;
  }

  static Future<PatientSessionDto> issueSessionForAccount(
    Session session,
    PatientAccount account,
  ) async {
    final rawToken = generateToken();
    final now = DateTime.now().toUtc();
    final expiresAt = now.add(const Duration(days: 30));

    await PatientSessionToken.db.insertRow(
      session,
      PatientSessionToken(
        tokenHash: hashToken(rawToken),
        patientId: account.patientId,
        expiresAt: expiresAt,
        createdAt: now,
      ),
    );

    return PatientSessionDto(
      token: rawToken,
      patientId: account.patientId,
      patientName: account.name,
      phone: account.phone,
      email: account.email,
      abhaNumber: account.abhaNumber,
      onboardingComplete: account.onboardingComplete,
      expiresAt: expiresAt,
    );
  }

  static Future<void> ensurePatientRecordsInitialized(
    Session session, {
    required String patientId,
    required String name,
    required String phone,
    String? email,
    String? abhaNumber,
    bool isDemo = false,
  }) async {
    final now = DateTime.now().toUtc();

    final existingProfile = await PatientProfile.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (existingProfile == null) {
      await PatientProfile.db.insertRow(
        session,
        PatientProfile(
          patientId: patientId,
          name: name,
          phone: phone,
          email: email,
          dob: isDemo ? '1974-05-14' : '1995-01-01',
          sex: isDemo ? 'MALE' : 'FEMALE',
          bloodGroup: isDemo ? 'B+' : 'O+',
          heightCm: isDemo ? 172.0 : 164.0,
          weightKg: isDemo ? 74.0 : 60.0,
          waistCircumferenceCm: isDemo ? 86.0 : 76.0,
          abhaNumber: abhaNumber,
          emergencyContact: '+91 98765 00000',
          address: 'New Delhi, India',
          chronicConditions: isDemo
              ? ['Hyperuricemia', 'Mild Hypertension']
              : <String>[],
          allergies: const ['None'],
          medications: isDemo
              ? ['Febuxostat 40mg', 'Pantoprazole 40mg']
              : <String>[],
          primaryDosha: 'PITTA_KAPHA',
          secondaryDosha: 'VATA',
          prakritiSummary:
              'Pitta-Kapha Prakriti: strong metabolic fire with steady endurance.',
          agniType: 'SAMAGNI',
          dietPreference: 'vegetarian',
          sleepHours: 7.5,
          stressLevel: 2,
          primaryFocus: 'longevity',
          themeMode: 'light',
          language: 'en',
          onboardingComplete: isDemo,
          updatedAt: now,
        ),
      );
    }

    final existingCarePlan = await CarePlan.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (existingCarePlan == null) {
      final rxId = isDemo ? '#RX-2026-A8921' : '#RX-2026-INIT';
      await CarePlan.db.insertRow(
        session,
        CarePlan(
          patientId: patientId,
          rxId: rxId,
          doctorName: 'Dr. Ananya Sharma',
          specialty: 'Senior Physician · Internal Medicine',
          hospital: 'Jeevika Central OPD Clinic',
          opdRoom: 'OPD-3',
          prescriptionDate: '18 Oct 2026',
          validTillDate: '01 Nov 2026',
          dietRestrictions: const [
            'Low-purine diet (limit organ meats and heavy lentils during flare)',
            'Avoid excess sodium and carbonated beverages',
            'Maintain balanced hydration throughout the day',
          ],
          hydrationTarget: '3.0L water daily',
          followUpDate: 'In 14 Days · OPD-3',
          doctorNotes:
              'Follow prescribed dosage schedule with meals. Log daily recovery check-ins and keep hydration consistent.',
          streakDays: isDemo ? 5 : 1,
          morningAlarm: '08:00 AM',
          afternoonAlarm: '01:00 PM',
          nightAlarm: '08:30 PM',
          soundAlerts: true,
          vibrationAlerts: true,
          updatedAt: now,
        ),
      );

      final defaultMeds = [
        MedicationSchedule(
          itemKey: '${patientId}_med_01',
          patientId: patientId,
          prescriptionId: rxId,
          name: 'Febuxostat 40mg',
          dosageForm: 'Tablet',
          strength: '40 mg',
          timeSlot: 'morning',
          scheduledTime: '08:00 AM',
          instructions:
              '1 tablet with water after breakfast for uric acid control',
          isTaken: isDemo,
          reminderEnabled: true,
          takenAt: isDemo ? now : null,
        ),
        MedicationSchedule(
          itemKey: '${patientId}_med_02',
          patientId: patientId,
          prescriptionId: rxId,
          name: 'Pantoprazole 40mg',
          dosageForm: 'Tablet',
          strength: '40 mg',
          timeSlot: 'morning',
          scheduledTime: '07:30 AM',
          instructions: '1 tablet 30 minutes before breakfast',
          isTaken: isDemo,
          reminderEnabled: true,
          takenAt: isDemo ? now : null,
        ),
        MedicationSchedule(
          itemKey: '${patientId}_med_03',
          patientId: patientId,
          prescriptionId: rxId,
          name: 'Omega-3 & Vitamin D3',
          dosageForm: 'Softgel',
          strength: '1000 mg',
          timeSlot: 'afternoon',
          scheduledTime: '01:00 PM',
          instructions: '1 capsule after lunch with warm water',
          isTaken: false,
          reminderEnabled: true,
        ),
        MedicationSchedule(
          itemKey: '${patientId}_med_04',
          patientId: patientId,
          prescriptionId: rxId,
          name: 'Magnesium Glycinate',
          dosageForm: 'Tablet',
          strength: '200 mg',
          timeSlot: 'night',
          scheduledTime: '08:30 PM',
          instructions:
              '1 tablet after dinner for sleep and neuromuscular recovery',
          isTaken: false,
          reminderEnabled: true,
        ),
      ];
      for (final med in defaultMeds) {
        await MedicationSchedule.db.insertRow(session, med);
      }
    }

    final existingHer = await HerProfile.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (existingHer == null) {
      final cycle1Start = now
          .subtract(const Duration(days: 8))
          .toIso8601String()
          .substring(0, 10);
      final cycle2Start = now
          .subtract(const Duration(days: 36))
          .toIso8601String()
          .substring(0, 10);
      await HerProfile.db.insertRow(
        session,
        HerProfile(
          patientId: patientId,
          yearOfBirth: 1998,
          menarcheAge: 13,
          isPregnantOrLactating: false,
          hormonalContraception: false,
          dietPreference: 'vegetarian',
          knownConditions: const [],
          mobilityRestrictions: const [],
          allergies: const [],
          lifestyleGoals: const ['cycle_tracking', 'stress_balance'],
          lastPeriodStartDate: cycle1Start,
          typicalCycleDays: 28,
          typicalPeriodDays: 5,
          cycleRegularity: 'regular',
          primaryGoal: 'cycle_tracking',
          pcodSymptoms: const [],
          updatedAt: now,
        ),
      );

      await HerCycle.db.insertRow(
        session,
        HerCycle(
          cycleKey: '${patientId}_cyc_1',
          patientId: patientId,
          startDate: cycle1Start,
          endDate: now
              .subtract(const Duration(days: 4))
              .toIso8601String()
              .substring(0, 10),
          cycleLengthDays: 28,
          periodLengthDays: 5,
          flowIntensity: 'medium',
          crampsSeverity: 2,
          notes: 'Normal energy post-period',
          createdAt: now,
        ),
      );
      await HerCycle.db.insertRow(
        session,
        HerCycle(
          cycleKey: '${patientId}_cyc_2',
          patientId: patientId,
          startDate: cycle2Start,
          endDate: now
              .subtract(const Duration(days: 31))
              .toIso8601String()
              .substring(0, 10),
          cycleLengthDays: 28,
          periodLengthDays: 5,
          flowIntensity: 'medium',
          crampsSeverity: 2,
          notes: 'Consistent 28-day rhythm',
          createdAt: now.subtract(const Duration(days: 28)),
        ),
      );
    }

    final existingVitalis = await VitalisProfile.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (existingVitalis == null) {
      await VitalisProfile.db.insertRow(
        session,
        VitalisProfile(
          patientId: patientId,
          yearOfBirth: isDemo ? 1974 : 1992,
          sex: isDemo ? 'MALE' : 'FEMALE',
          heightCm: isDemo ? 172.0 : 164.0,
          weightKg: isDemo ? 74.0 : 60.0,
          waistCircumferenceCm: isDemo ? 86.0 : 76.0,
          diagnosedConditions: isDemo ? ['Mild Hypertension'] : <String>[],
          medications: isDemo ? ['Febuxostat 40mg'] : <String>[],
          allergies: const ['None'],
          dietPreference: 'vegetarian',
          activityLimitations: const [],
          goals: const ['metabolic_resilience', 'zone2_cardio', 'deep_sleep'],
          smokingStatus: 'never',
          alcoholIntake: 'none',
          clinicianRestrictedExertion: false,
          onboardingVersion: '2026.1',
          updatedAt: now,
        ),
      );

      await VitalisCheckIn.db.insertRow(
        session,
        VitalisCheckIn(
          patientId: patientId,
          weeklyActivityMinutes: 165,
          weeklyStrengthSessions: 3,
          averageSleepHours: 7.4,
          activityAdherencePercent: 86,
          fatigueRating: 2,
          symptomsDuringExercise: false,
          hpiScore: 84,
          recordedAt: now,
        ),
      );
    }
  }

  static Future<PatientAccount> ensureDemoAccount(Session session) async {
    var account = await PatientAccount.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(demoPatientId),
    );
    if (account == null) {
      final now = DateTime.now().toUtc();
      account = await PatientAccount.db.insertRow(
        session,
        PatientAccount(
          patientId: demoPatientId,
          name: 'Ramesh Chandra',
          phone: demoPhone,
          email: demoEmail,
          abhaNumber: '91-4829-1029-4821',
          passwordHash: hashPassword('JeevikaDemo@2026'),
          onboardingComplete: true,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
    await ensurePatientRecordsInitialized(
      session,
      patientId: account.patientId,
      name: account.name,
      phone: account.phone,
      email: account.email,
      abhaNumber: account.abhaNumber,
      isDemo: true,
    );
    return account;
  }
}
