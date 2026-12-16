import 'dart:convert';

import 'package:test/test.dart';

import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Jeevika Serverpod Endpoints', (sessionBuilder, endpoints) {
    test('Auth, Profile, and CarePlan endpoints work end-to-end', () async {
      final session = await endpoints.patientAuth.demoLogin(sessionBuilder);
      expect(session.patientId, 'pat-048291');
      expect(session.token, isNotEmpty);

      final verified = await endpoints.patientAuth.verifySession(
        sessionBuilder,
        session.token,
      );
      expect(verified?.patientId, 'pat-048291');

      final profile = await endpoints.patientProfile.getProfile(
        sessionBuilder,
        session.token,
      );
      expect(profile.name, 'Ramesh Chandra');

      final updatedProfile = await endpoints.patientProfile.updatePreferences(
        sessionBuilder,
        session.token,
        primaryFocus: 'yoga',
        language: 'hi',
      );
      expect(updatedProfile.primaryFocus, 'yoga');
      expect(updatedProfile.language, 'hi');

      final careBundle = await endpoints.carePlan.getCarePlan(
        sessionBuilder,
        session.token,
      );
      expect(careBundle.medications, isNotEmpty);
      final firstMed = careBundle.medications.first;
      final toggled = await endpoints.carePlan.toggleMedicationTaken(
        sessionBuilder,
        session.token,
        firstMed.itemKey,
        !firstMed.isTaken,
      );
      expect(
        toggled.medications
            .firstWhere((m) => m.itemKey == firstMed.itemKey)
            .isTaken,
        !firstMed.isTaken,
      );
    });

    test('Signup, Login, and Logout persist and invalidate session', () async {
      final signupSession = await endpoints.patientAuth.signup(
        sessionBuilder,
        'Ananya Patel',
        '+919988776655',
        'Secret@123',
        email: 'ananya@jeevika.test',
      );
      expect(signupSession.patientName, 'Ananya Patel');

      final loggedIn = await endpoints.patientAuth.login(
        sessionBuilder,
        'ananya@jeevika.test',
        'Secret@123',
      );
      expect(loggedIn.patientId, signupSession.patientId);

      final loggedOut = await endpoints.patientAuth.logout(
        sessionBuilder,
        loggedIn.token,
      );
      expect(loggedOut, isTrue);

      final verifiedAfter = await endpoints.patientAuth.verifySession(
        sessionBuilder,
        loggedIn.token,
      );
      expect(verifiedAfter, isNull);
    });

    test(
      'HER, Vitalis, and Triage endpoints compute and persist in DB',
      () async {
        final auth = await endpoints.patientAuth.demoLogin(sessionBuilder);

        final herCycles = await endpoints.her.getCycles(
          sessionBuilder,
          auth.token,
        );
        final cycleMap = jsonDecode(herCycles.dataJson) as Map<String, dynamic>;
        expect((cycleMap['cycles'] as List), isNotEmpty);

        final symPayload = await endpoints.her.logSymptom(
          sessionBuilder,
          auth.token,
          '2026-10-18',
          'Severe pelvic cramping + fainting',
          9,
        );
        final symData = jsonDecode(symPayload.dataJson) as Map<String, dynamic>;
        expect(symData['safetyCheck']['isUrgent'], isTrue);

        final wellness = await endpoints.her.getWellness(
          sessionBuilder,
          auth.token,
          category: 'yoga_movement',
        );
        final wellnessMap =
            jsonDecode(wellness.dataJson) as Map<String, dynamic>;
        expect((wellnessMap['items'] as List), isNotEmpty);

        final hpiRes = await endpoints.vitalis.recordCheckIn(
          sessionBuilder,
          auth.token,
          weeklyActivityMinutes: 175,
          weeklyStrengthSessions: 3,
          averageSleepHours: 7.8,
          activityAdherencePercent: 90,
          fatigueRating: 2,
          symptomsDuringExercise: false,
        );
        final hpiMap = jsonDecode(hpiRes.dataJson) as Map<String, dynamic>;
        expect(hpiMap['data']['hpiScore'], greaterThan(70));

        final copilotReply = await endpoints.vitalis.askCopilot(
          sessionBuilder,
          auth.token,
          'How is my sleep and diet?',
        );
        expect(copilotReply, isNotEmpty);

        final redFlagReply = await endpoints.triage.evaluateChat(
          sessionBuilder,
          auth.token,
          'I have chest pain and shortness of breath',
          'ALLOPATHY',
          0,
        );
        expect(redFlagReply.redFlagTriggered, isTrue);
        expect(redFlagReply.triageTier, 'P1 RED');

        final encounter = await endpoints.triage.submitEncounter(
          sessionBuilder,
          auth.token,
          'Knee joint stiffness and mild fever',
          'COMBINED',
        );
        expect(encounter.tokenNumber, startsWith('T-'));
      },
    );
  });
}
