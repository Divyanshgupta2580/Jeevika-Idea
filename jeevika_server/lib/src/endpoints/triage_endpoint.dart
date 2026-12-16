import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_security_service.dart';

class TriageEndpoint extends Endpoint {
  Future<TriageReplyDto> evaluateChat(
    Session session,
    String token,
    String input,
    String systemType,
    int stepIndex,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    final lower = input.toLowerCase();

    final triggers = <String>[];
    if (lower.contains('chest') ||
        lower.contains('सीने') ||
        lower.contains('छाती')) {
      triggers.add('Chest discomfort / pressure');
    }
    if (lower.contains('breath') ||
        lower.contains('सांस') ||
        lower.contains('dyspnea')) {
      triggers.add('Shortness of breath');
    }
    if (lower.contains('faint') ||
        lower.contains('syncope') ||
        lower.contains('चक्कर')) {
      triggers.add('Syncope / severe dizziness');
    }
    if (lower.contains('bleed') || lower.contains('blood')) {
      triggers.add('Active bleeding reported');
    }

    final redFlag = triggers.isNotEmpty;
    if (redFlag) {
      return TriageReplyDto(
        replyText:
            'Red-flag symptom detected (${triggers.join(", ")}). Please proceed immediately to urgent clinical evaluation or call emergency services.',
        suggestedOptions: const [
          'Generate Priority STAT Token',
          'Share Symptom Summary',
        ],
        stepCompleted: true,
        redFlagTriggered: true,
        triggerSymptoms: triggers,
        triageTier: 'P1 RED',
      );
    }

    if (stepIndex == 0) {
      return TriageReplyDto(
        replyText:
            'Understood. How long have you noticed these symptoms, and do you also have fever or joint stiffness?',
        suggestedOptions: const [
          'Started today, mild discomfort',
          '2–3 days with mild fever or stiffness',
          'Chronic flare (>1 week)',
        ],
        stepCompleted: false,
        redFlagTriggered: false,
        triggerSymptoms: const [],
        triageTier: 'P3 GREEN',
      );
    }

    return TriageReplyDto(
      replyText:
          'Thank you. Your structured intake notes are ready for your doctor consultation (${systemType.toUpperCase()} care pathway). Tap below to receive your Triage Token.',
      suggestedOptions: const [
        'Submit & Generate Care Token',
      ],
      stepCompleted: true,
      redFlagTriggered: false,
      triggerSymptoms: const [],
      triageTier: lower.contains('fever') || lower.contains('severe')
          ? 'P2 AMBER'
          : 'P3 GREEN',
    );
  }

  Future<TriageEncounter> submitEncounter(
    Session session,
    String token,
    String chiefComplaint,
    String systemType,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final profile = await PatientProfile.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );

    final lower = chiefComplaint.toLowerCase();
    final redFlag =
        lower.contains('chest') ||
        lower.contains('breath') ||
        lower.contains('faint');
    final tier = redFlag
        ? 'P1 RED'
        : (lower.contains('fever') || lower.contains('severe'))
        ? 'P2 AMBER'
        : 'P3 GREEN';

    final now = DateTime.now().toUtc();
    final tokenNum = 'T-${100 + Random.secure().nextInt(899)}';

    return TriageEncounter.db.insertRow(
      session,
      TriageEncounter(
        encounterKey: 'enc_${now.millisecondsSinceEpoch}',
        patientId: patientId,
        patientName: profile?.name ?? 'Jeevika Patient',
        chiefComplaint: chiefComplaint.trim(),
        systemType: systemType.toUpperCase(),
        triageTier: tier,
        redFlagTriggered: redFlag,
        triggerSymptoms: redFlag
            ? const ['Urgent clinical red-flag']
            : const [],
        tokenNumber: tokenNum,
        status: redFlag ? 'PRIORITY_ESCALATED' : 'QUEUED_FOR_CONSULT',
        createdAt: now,
      ),
    );
  }

  Future<List<TriageEncounter>> getEncounters(
    Session session,
    String token,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    return TriageEncounter.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }
}
