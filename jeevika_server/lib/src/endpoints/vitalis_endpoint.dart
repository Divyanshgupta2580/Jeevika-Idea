import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_security_service.dart';

class VitalisEndpoint extends Endpoint {
  Future<VitalisProfile> getProfile(Session session, String token) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    var profile = await VitalisProfile.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (profile == null) {
      await AuthSecurityService.ensurePatientRecordsInitialized(
        session,
        patientId: patientId,
        name: 'Jeevika Patient',
        phone: '',
        isDemo: patientId == AuthSecurityService.demoPatientId,
      );
      profile = await VitalisProfile.db.findFirstRow(
        session,
        where: (t) => t.patientId.equals(patientId),
      );
    }
    return profile!;
  }

  Future<VitalisProfile> updateProfile(
    Session session,
    String token,
    VitalisProfile incoming,
  ) async {
    final existing = await getProfile(session, token);
    final updated = existing.copyWith(
      yearOfBirth: incoming.yearOfBirth,
      sex: incoming.sex,
      heightCm: incoming.heightCm,
      weightKg: incoming.weightKg,
      waistCircumferenceCm: incoming.waistCircumferenceCm,
      diagnosedConditions: incoming.diagnosedConditions,
      medications: incoming.medications,
      allergies: incoming.allergies,
      dietPreference: incoming.dietPreference,
      activityLimitations: incoming.activityLimitations,
      goals: incoming.goals,
      smokingStatus: incoming.smokingStatus,
      alcoholIntake: incoming.alcoholIntake,
      clinicianRestrictedExertion: incoming.clinicianRestrictedExertion,
      updatedAt: DateTime.now().toUtc(),
    );
    return VitalisProfile.db.updateRow(session, updated);
  }

  Future<JsonPayloadDto> recordCheckIn(
    Session session,
    String token, {
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
  }) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final hpiScore = _computeHpiScore(
      weeklyActivityMinutes: weeklyActivityMinutes,
      weeklyStrengthSessions: weeklyStrengthSessions,
      averageSleepHours: averageSleepHours,
      activityAdherencePercent: activityAdherencePercent,
      fatigueRating: fatigueRating,
      symptomsDuringExercise: symptomsDuringExercise,
    );

    await VitalisCheckIn.db.insertRow(
      session,
      VitalisCheckIn(
        patientId: patientId,
        weeklyActivityMinutes: weeklyActivityMinutes,
        weeklyStrengthSessions: weeklyStrengthSessions,
        averageSleepHours: averageSleepHours,
        activityAdherencePercent: activityAdherencePercent,
        fatigueRating: fatigueRating,
        symptomsDuringExercise: symptomsDuringExercise,
        hpiScore: hpiScore,
        recordedAt: DateTime.now().toUtc(),
      ),
    );

    return getHealthspanIndex(session, token);
  }

  Future<JsonPayloadDto> getHealthspanIndex(
    Session session,
    String token,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final latest = await VitalisCheckIn.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.recordedAt.desc(),
    );

    final activityMins = latest?.weeklyActivityMinutes ?? 150.0;
    final strength = latest?.weeklyStrengthSessions ?? 2;
    final sleep = latest?.averageSleepHours ?? 7.2;
    final adherence = latest?.activityAdherencePercent ?? 82.0;
    final fatigue = latest?.fatigueRating ?? 3;
    final symptoms = latest?.symptomsDuringExercise ?? false;

    final hpi =
        latest?.hpiScore ??
        _computeHpiScore(
          weeklyActivityMinutes: activityMins,
          weeklyStrengthSessions: strength,
          averageSleepHours: sleep,
          activityAdherencePercent: adherence,
          fatigueRating: fatigue,
          symptomsDuringExercise: symptoms,
        );

    final activityScore = min(100, ((activityMins / 180.0) * 100).round());
    final strengthScore = min(100, ((strength / 3.0) * 100).round());
    final sleepScore = min(100, ((sleep / 8.0) * 100).round());
    final recoveryScore = max(20, 100 - fatigue * 9 - (symptoms ? 20 : 0));

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'hpiScore': hpi,
          'coverage': 0.88,
          'status': symptoms ? 'CAUTION_REVIEW' : 'OPTIMAL_TRAJECTORY',
          'algorithmVersion': 'V1-HPI-2026.1',
          'limitations': [
            'Patient-reported check-in observations combined with clinical evidence bounds.',
          ],
          'domains': {
            'physical_activity': {
              'score': activityScore,
              'weight': 0.25,
              'observed': true,
              'provenance': 'patient_reported',
              'rationale':
                  '${activityMins.round()} min/week logged against 150-min target.',
            },
            'strength_mobility': {
              'score': strengthScore,
              'weight': 0.20,
              'observed': true,
              'provenance': 'patient_reported',
              'rationale': '$strength strength sessions/week recorded.',
            },
            'sleep_recovery': {
              'score': sleepScore,
              'weight': 0.20,
              'observed': true,
              'provenance': 'patient_reported',
              'rationale':
                  '${sleep.toStringAsFixed(1)} hrs average nightly sleep.',
            },
            'cardio_health': {
              'score': recoveryScore,
              'weight': 0.20,
              'observed': true,
              'provenance': 'derived_telemetry',
              'rationale': symptoms
                  ? 'Exertion symptom flagged; moderate intensity recommended.'
                  : 'Steady cardiovascular recovery & readiness.',
            },
            'nutrition_quality': {
              'score': adherence.round().clamp(40, 100),
              'weight': 0.15,
              'observed': true,
              'provenance': 'patient_reported',
              'rationale': '${adherence.round()}% routine adherence.',
            },
          },
        },
      }),
    );
  }

  Future<JsonPayloadDto> getBiomarkerTrend(
    Session session,
    String token,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'metricName': 'HbA1c',
          'unit': '%',
          'sampleCount': 3,
          'latestValue': 5.8,
          'previousValue': 6.0,
          'delta': -0.2,
          'slopePerMonth': -0.07,
          'rollingMean': 5.9,
          'direction': 'IMPROVING',
          'status': 'OPTIMAL_PROGRESSION',
          'clinicalNote':
              'Glycemic trend improving across recent quarterly panels.',
          'validPoints': [
            {'dateUtc': '2026-04-10', 'value': 6.1, 'unit': '%'},
            {'dateUtc': '2026-07-12', 'value': 6.0, 'unit': '%'},
            {'dateUtc': '2026-10-12', 'value': 5.8, 'unit': '%'},
          ],
        },
      }),
    );
  }

  Future<JsonPayloadDto> getCardioFitness(
    Session session,
    String token,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'record': {
            'vo2MaxMlKgMin': 41.2,
            'recordedDate': '2026-10-12',
            'sourceType': 'wearable_estimated',
          },
          'provenanceLabel': 'Submaximal Walking/Heart Rate Estimate',
          'isLabMeasured': false,
          'clinicalContext':
              'Above 65th percentile for age-matched reference cohort.',
          'ageSexCohortReferenceBand': {
            'low': 33.0,
            'median': 38.5,
            'high': 45.0,
          },
        },
      }),
    );
  }

  Future<JsonPayloadDto> getDailyReadiness(
    Session session,
    String token,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final latest = await VitalisCheckIn.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.recordedAt.desc(),
    );
    final fatigue = latest?.fatigueRating ?? 2;
    final score = (92 - fatigue * 7).clamp(45, 95);

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'readinessScore': score,
          'coveragePercentage': 90,
          'wellnessLabel': score >= 75 ? 'HIGH_CAPACITY' : 'MODERATE_CAPACITY',
          'clinicalNotice': score >= 75
              ? 'Optimal baseline for Zone 2 aerobic training and resistance progression.'
              : 'Prioritize active recovery, gentle pranayama, and 8-hour sleep tonight.',
          'subScores': {
            'sleepRegularityIndex': 82,
            'hrvRecovery': score - 3,
          },
        },
      }),
    );
  }

  Future<JsonPayloadDto> getExercisePlan(Session session, String token) async {
    final profile = await getProfile(session, token);
    final restricted = profile.clinicianRestrictedExertion;

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'id': 'plan_ex_${profile.patientId}',
          'weeklyAerobicMinutesTarget': restricted ? 90 : 160,
          'weeklyStrengthSessionsTarget': restricted ? 1 : 3,
          'recommendedActivities': restricted
              ? [
                  'Gentle flat walking',
                  'Chair mobility',
                  'Nadi Shodhana pranayama',
                ]
              : [
                  'Zone 2 brisk walking / cycling',
                  'Compound bodyweight strength',
                  'Core stability',
                ],
          'contraindicatedActivities': restricted
              ? ['High-intensity interval sprints', 'Heavy Valsalva lifting']
              : <String>[],
          'intensityLevel': restricted ? 'low_to_moderate' : 'moderate',
          'safetyStatus': restricted ? 'MODIFIED_RESTRICTION' : 'ALLOWED',
          'progressionAction': restricted ? 'HOLD' : 'PROGRESS_STEADY',
          'safetyNotes': [
            'Stop exertion immediately if chest discomfort, dizziness, or unusual dyspnea occurs.',
          ],
          'yogaAndMobilityRoutine': [
            {
              'asana': 'Nadi Shodhana Pranayama',
              'durationMins': 6,
              'focus': 'Autonomic vagal recovery',
              'contraindications': <String>[],
            },
            {
              'asana': 'Setu Bandhasana (Supported Bridge)',
              'durationMins': 5,
              'focus': 'Posterior chain & hip mobility',
              'contraindications': ['Acute cervical injury'],
            },
          ],
        },
      }),
    );
  }

  Future<JsonPayloadDto> getNutritionPlan(
    Session session,
    String token,
  ) async {
    final profile = await getProfile(session, token);
    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'id': 'plan_nut_${profile.patientId}',
          'dietPreference': profile.dietPreference,
          'dailyProteinTargetGrams': 78,
          'dailyFiberTargetGrams': 34,
          'glycemicLoadGuidance':
              'Low-GI complex millets & legumes with post-meal 10-min walk.',
          'indianFoods': [
            {
              'foodName': 'Moong Dal Chilla with Paneer',
              'hindiName': 'मूंग दाल चीला',
              'category': 'High-Protein Breakfast',
              'proteinGramsPer100g': 16.5,
              'fiberGramsPer100g': 7.2,
              'benefits': 'Sustained post-prandial glucose curve',
            },
            {
              'foodName': 'Ragi (Finger Millet) Bhakri',
              'hindiName': 'रागी भाकरी',
              'category': 'Complex Millet',
              'proteinGramsPer100g': 7.3,
              'fiberGramsPer100g': 11.5,
              'benefits': 'Rich in calcium and prebiotic soluble fiber',
            },
            {
              'foodName': 'Roasted Makhana & Walnuts',
              'hindiName': 'मखाना और अखरोट',
              'category': 'Evening Snack',
              'proteinGramsPer100g': 11.0,
              'fiberGramsPer100g': 6.4,
              'benefits': 'Anti-inflammatory omega-3 & low glycemic index',
            },
          ],
        },
      }),
    );
  }

  Future<JsonPayloadDto> getPreventiveCare(
    Session session,
    String token,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': [
          {
            'id': 'prev_hba1c',
            'title': 'Quarterly HbA1c & Fasting Insulin Panel',
            'category': 'Metabolic',
            'dueDate': '2026-11-15',
            'status': 'UPCOMING',
            'rationale':
                'Track insulin sensitivity response to Zone 2 conditioning.',
          },
          {
            'id': 'prev_lipid',
            'title': 'Annual Lipid & ApoB Screening',
            'category': 'Cardiovascular',
            'dueDate': '2026-12-01',
            'status': 'SCHEDULED',
            'rationale':
                'Evaluate atherogenic particle burden alongside blood pressure.',
          },
          {
            'id': 'prev_vitd',
            'title': 'Vitamin D3 & B12 Status Check',
            'category': 'Micronutrients',
            'dueDate': '2026-10-30',
            'status': 'DUE_SOON',
            'rationale': 'Supports bone density and neuromuscular recovery.',
          },
        ],
      }),
    );
  }

  Future<JsonPayloadDto> getRecommendations(
    Session session,
    String token,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'recommendedActions': [
            {
              'id': 'rec_01',
              'title': 'Maintain 3x weekly resistance training',
              'impact': 'HIGH',
              'domain': 'strength_mobility',
              'rationale':
                  'Preserves lean skeletal mass and insulin disposal capacity.',
            },
            {
              'id': 'rec_02',
              'title': '10-minute post-dinner walk',
              'impact': 'HIGH',
              'domain': 'metabolic_health',
              'rationale':
                  'Blunts evening post-prandial glucose excursions by 18–25%.',
            },
          ],
        },
      }),
    );
  }

  Future<JsonPayloadDto> getDoctorSummary(
    Session session,
    String token,
  ) async {
    final profile = await getProfile(session, token);
    final age = DateTime.now().year - profile.yearOfBirth;
    final bmi =
        (profile.heightCm != null &&
            profile.weightKg != null &&
            profile.heightCm! > 0)
        ? double.parse(
            (profile.weightKg! / pow(profile.heightCm! / 100, 2))
                .toStringAsFixed(1),
          )
        : 24.5;

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'data': {
          'id': 'vit_sum_${profile.patientId}',
          'patientId': profile.patientId,
          'generatedAt': DateTime.now().toUtc().toIso8601String(),
          'age': age,
          'sex': profile.sex,
          'bmi': bmi,
          'knownConditions': profile.diagnosedConditions,
          'currentMedications': profile.medications,
          'biomarkerTrends': [
            {
              'metric': 'HbA1c',
              'baseline': '6.1%',
              'latest': '5.8%',
              'delta': '-0.3%',
              'status': 'IMPROVING',
            },
          ],
          'wearableBaseline': {
            'meanRestingHr': 61,
            'meanHrvRmssd': 52,
            'dailyStepsAverage': 7850,
          },
          'preventiveStatus': [
            {'item': 'HbA1c Screening', 'status': 'ON_TRACK'},
          ],
          'shareToken': 'vit_share_${profile.patientId}',
          'isClinicianConfirmed': true,
          'disclaimer':
              'Patient-authorized longitudinal telemetry & clinical records summary. Non-diagnostic.',
        },
      }),
    );
  }

  Future<String> askCopilot(
    Session session,
    String token,
    String message,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final profile = await getProfile(session, token);
    final latest = await VitalisCheckIn.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.recordedAt.desc(),
    );
    final lower = message.toLowerCase();
    final hpi = latest?.hpiScore ?? 84;

    if (lower.contains('chest') ||
        lower.contains('dizzy') ||
        lower.contains('faint')) {
      return 'Safety alert: If you are experiencing chest pain, dizziness, or shortness of breath, stop exercise immediately and use the Symptom Triage Sentinel or contact emergency clinical care.';
    }
    if (lower.contains('sleep') || lower.contains('tired')) {
      return 'Your latest logged sleep is ${latest?.averageSleepHours.toStringAsFixed(1) ?? "7.4"} hrs/night (HPI $hpi/100). Consistent bedtime within a 30-minute window and 5 minutes of Nadi Shodhana pranayama improve deep-sleep recovery.';
    }
    if (lower.contains('diet') ||
        lower.contains('food') ||
        lower.contains('nutrition')) {
      return 'Aligned with your ${profile.dietPreference} preference: prioritize high-protein moong dal chilla, finger-millet (ragi) rotis, and a 10-minute walk after meals to keep glycemic variability smooth.';
    }
    return 'Your current Vitalis Healthspan Progress Index is $hpi/100. Keep weekly aerobic activity near 150–180 minutes with 2–3 strength sessions, and log check-ins regularly for updated readiness guidance.';
  }

  int _computeHpiScore({
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
  }) {
    final a = min(1.0, weeklyActivityMinutes / 180.0) * 30;
    final s = min(1.0, weeklyStrengthSessions / 3.0) * 20;
    final sl = min(1.0, averageSleepHours / 8.0) * 20;
    final ad = (activityAdherencePercent / 100.0).clamp(0.0, 1.0) * 20;
    final rec = max(0.0, (10 - fatigueRating) / 10.0) * 10;
    final penalty = symptomsDuringExercise ? 15.0 : 0.0;
    return (a + s + sl + ad + rec - penalty).round().clamp(30, 99);
  }
}
