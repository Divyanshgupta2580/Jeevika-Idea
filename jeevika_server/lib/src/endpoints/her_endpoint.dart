import 'dart:convert';
import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_security_service.dart';

class HerEndpoint extends Endpoint {
  Future<HerProfile> getProfile(Session session, String token) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    var profile = await HerProfile.db.findFirstRow(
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
      profile = await HerProfile.db.findFirstRow(
        session,
        where: (t) => t.patientId.equals(patientId),
      );
    }
    return profile!;
  }

  Future<HerProfile> updateProfile(
    Session session,
    String token,
    HerProfile incoming,
  ) async {
    final existing = await getProfile(session, token);
    final updated = existing.copyWith(
      yearOfBirth: incoming.yearOfBirth,
      menarcheAge: incoming.menarcheAge,
      isPregnantOrLactating: incoming.isPregnantOrLactating,
      hormonalContraception: incoming.hormonalContraception,
      dietPreference: incoming.dietPreference,
      knownConditions: incoming.knownConditions,
      mobilityRestrictions: incoming.mobilityRestrictions,
      allergies: incoming.allergies,
      lifestyleGoals: incoming.lifestyleGoals,
      lastPeriodStartDate: incoming.lastPeriodStartDate,
      typicalCycleDays: incoming.typicalCycleDays,
      typicalPeriodDays: incoming.typicalPeriodDays,
      cycleRegularity: incoming.cycleRegularity,
      primaryGoal: incoming.primaryGoal,
      pcodSymptoms: incoming.pcodSymptoms,
      updatedAt: DateTime.now().toUtc(),
    );
    return HerProfile.db.updateRow(session, updated);
  }

  Future<JsonPayloadDto> getCycles(Session session, String token) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final profile = await getProfile(session, token);
    final cycles = await HerCycle.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.startDate.desc(),
    );

    final analysis = _analyzeCycles(cycles, profile);
    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'cycles': cycles.map(_cycleToMap).toList(),
        'analysis': analysis,
      }),
    );
  }

  Future<HerCycle> logCycle(
    Session session,
    String token,
    HerCycle incoming,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final now = DateTime.now().toUtc();
    final key = incoming.cycleKey.isNotEmpty
        ? incoming.cycleKey
        : '${patientId}_cyc_${now.millisecondsSinceEpoch}';

    final existing = await HerCycle.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId) & t.cycleKey.equals(key),
    );

    final HerCycle saved;
    if (existing != null) {
      saved = await HerCycle.db.updateRow(
        session,
        existing.copyWith(
          startDate: incoming.startDate,
          endDate: incoming.endDate,
          cycleLengthDays: incoming.cycleLengthDays,
          periodLengthDays: incoming.periodLengthDays,
          flowIntensity: incoming.flowIntensity,
          crampsSeverity: incoming.crampsSeverity,
          notes: incoming.notes,
        ),
      );
    } else {
      saved = await HerCycle.db.insertRow(
        session,
        HerCycle(
          cycleKey: key,
          patientId: patientId,
          startDate: incoming.startDate,
          endDate: incoming.endDate,
          cycleLengthDays: incoming.cycleLengthDays ?? 28,
          periodLengthDays: incoming.periodLengthDays ?? 5,
          flowIntensity: incoming.flowIntensity,
          crampsSeverity: incoming.crampsSeverity,
          notes: incoming.notes,
          createdAt: now,
        ),
      );
    }

    final profile = await getProfile(session, token);
    await HerProfile.db.updateRow(
      session,
      profile.copyWith(lastPeriodStartDate: saved.startDate, updatedAt: now),
    );
    return saved;
  }

  Future<JsonPayloadDto> getTodayPhase(
    Session session,
    String token, {
    String? date,
  }) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final profile = await getProfile(session, token);
    final cycles = await HerCycle.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.startDate.desc(),
    );

    final targetDate = DateTime.tryParse(date ?? '') ?? DateTime.now().toUtc();
    final detail = _computePhaseDetail(profile, cycles, targetDate);

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({'data': detail}),
    );
  }

  Future<JsonPayloadDto> getMonthPhases(
    Session session,
    String token,
    int year,
    int month,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final profile = await getProfile(session, token);
    final cycles = await HerCycle.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.startDate.desc(),
    );

    final daysInMonth = DateTime(year, month + 1, 0).day;
    final entries = <Map<String, Object?>>[];
    for (var day = 1; day <= daysInMonth; day++) {
      final dt = DateTime(year, month, day);
      final detail = _computePhaseDetail(profile, cycles, dt);
      entries.add({
        'date': detail['targetDate'],
        'cycleDay': detail['cycleDay'],
        'phase': detail['phase'],
        'isPeriod': detail['isPeriodDay'],
        'isOvulation': detail['isOvulationDay'],
        'isFertile': detail['isFertileWindow'],
        'pregnancyChance': detail['pregnancyChance'],
      });
    }

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({'entries': entries}),
    );
  }

  Future<JsonPayloadDto> getPcodAssessment(
    Session session,
    String token,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final profile = await getProfile(session, token);
    final cycles = await HerCycle.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.startDate.desc(),
    );
    final analysis = _analyzeCycles(cycles, profile);
    final hasIrregular =
        analysis['hasIrregularity'] == true ||
        profile.cycleRegularity == 'irregular';
    final symptomCount = profile.pcodSymptoms.length;
    final criteriaMet = (hasIrregular ? 1 : 0) + (symptomCount >= 2 ? 1 : 0);
    final riskLevel = criteriaMet >= 2
        ? 'ELEVATED_REVIEW'
        : criteriaMet == 1
        ? 'MODERATE_RISK'
        : 'LOW_RISK';

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'riskLevel': riskLevel,
        'rotterdamCriteriaMet': criteriaMet,
        'maxCriteria': 3,
        'evidence': [
          if (hasIrregular) 'Irregular cycle intervals observed',
          ...profile.pcodSymptoms.map((s) => s.replaceAll('_', ' ')),
        ],
        'summary': criteriaMet >= 2
            ? 'Multiple Rotterdam screening markers present; discuss hormone panel & ultrasound with clinician.'
            : 'Hormonal baseline shows standard cyclic regularity.',
        'clinicalAction': criteriaMet >= 2
            ? 'Share your HER Doctor Summary at your next OB-GYN consultation.'
            : 'Continue tracking cycle regularity, sleep, and metabolic nourishment.',
        'ayurvedicGuidance': {
          'doshaFocus': hasIrregular
              ? 'Kapha-Vata Balancing'
              : 'Tridoshic Balance',
          'herbs': ['Shatavari', 'Ashoka', 'Spearmint Infusion'],
          'lifestyle':
              'Morning sunlight walk, complex millets, and restorative sleep.',
        },
      }),
    );
  }

  Future<List<HerSymptom>> getSymptoms(Session session, String token) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    return HerSymptom.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  Future<JsonPayloadDto> logSymptom(
    Session session,
    String token,
    String date,
    String symptomType,
    int severity, {
    String? notes,
  }) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final now = DateTime.now().toUtc();
    final lower = '${symptomType.toLowerCase()} ${(notes ?? '').toLowerCase()}';

    final isUrgent =
        severity >= 9 ||
        lower.contains('faint') ||
        lower.contains('syncope') ||
        lower.contains('heavy bleed') ||
        lower.contains('fever');

    final flagReason = isUrgent
        ? 'High-severity symptom or red-flag marker reported. Seek prompt clinical evaluation.'
        : null;

    final saved = await HerSymptom.db.insertRow(
      session,
      HerSymptom(
        symptomKey: '${patientId}_sym_${now.millisecondsSinceEpoch}',
        patientId: patientId,
        date: date,
        symptomType: symptomType,
        severity: severity,
        notes: notes,
        flagged: isUrgent,
        flagReason: flagReason,
        createdAt: now,
      ),
    );

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'symptom': {
          'id': saved.symptomKey,
          'logDate': saved.date,
          'pelvicPain':
              saved.symptomType.toLowerCase().contains('cramp') ||
                  saved.symptomType.toLowerCase().contains('pelvic')
              ? saved.severity
              : 0,
          'bloating': saved.symptomType.toLowerCase().contains('bloat')
              ? saved.severity
              : 0,
          'headache': saved.symptomType.toLowerCase().contains('headache')
              ? saved.severity
              : 0,
          'tags': [saved.symptomType],
          'notes': saved.notes,
        },
        'safetyCheck': {
          'isUrgent': isUrgent,
          'category': isUrgent ? 'RED_FLAG' : 'NORMAL',
          'ruleId': isUrgent ? 'HER-RF-01' : null,
          'emergencyGuidance': flagReason,
          'evidence': [symptomType, 'Severity $severity/10'],
          'suppressWellnessAdvice': isUrgent,
        },
      }),
    );
  }

  Future<JsonPayloadDto> evaluateScreening(
    Session session,
    String token,
    String type,
    Map<String, String> answers,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    final yesCount = answers.values
        .where((v) => v.toLowerCase() == 'yes' || v.toLowerCase() == 'true')
        .length;
    final flagged = yesCount >= 2;
    final domain = type.toLowerCase();

    final finding = {
      'domain': domain,
      'category': flagged
          ? 'CLINICAL_REVIEW_SUGGESTED'
          : 'NO_CURRENT_SCREENING_FLAGS',
      'isDiagnosis': false,
      'title': flagged
          ? 'Structured ${domain.toUpperCase()} Screening Indicators Present'
          : 'No Elevated ${domain.toUpperCase()} Screening Flags',
      'rationale': flagged
          ? '$yesCount of ${answers.length} screening markers matched follow-up criteria.'
          : 'Current questionnaire inputs remain below referral threshold.',
      'supportingEvidence': answers.entries
          .where(
            (e) =>
                e.value.toLowerCase() == 'yes' ||
                e.value.toLowerCase() == 'true',
          )
          .map(
            (e) => {
              'source': 'patient_questionnaire',
              'label': e.key.replaceAll('_', ' '),
              'verified': false,
            },
          )
          .toList(),
      'missingInformation': <String>[
        'Clinician ultrasound / hormone panel if symptomatic',
      ],
      'limitations': <String>['Non-diagnostic screening heuristic only'],
      'ruleVersion': 'HER-SCR-2026.1',
      'suggestedAction': flagged
          ? 'Share generated Doctor Summary during your next OB-GYN consultation.'
          : 'Continue monthly cycle & symptom logging.',
    };

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({
        'findings': [finding],
      }),
    );
  }

  Future<JsonPayloadDto> getWellness(
    Session session,
    String token, {
    String? category,
  }) async {
    await AuthSecurityService.requirePatientId(session, token);
    final profile = await getProfile(session, token);
    final items = _wellnessCatalog().where((item) {
      if (category != null &&
          category.isNotEmpty &&
          item['category'] != category) {
        return false;
      }
      if (profile.isPregnantOrLactating &&
          (item['contraindications'] as List).any(
            (c) => c.toString().toLowerCase().contains('pregnancy'),
          )) {
        return false;
      }
      return true;
    }).toList();

    return JsonPayloadDto(
      status: 'ok',
      dataJson: jsonEncode({'items': items}),
    );
  }

  Future<HerDoctorSummary> generateDoctorSummary(
    Session session,
    String token,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final profile = await getProfile(session, token);
    final cycles = await HerCycle.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.startDate.desc(),
    );
    final symptoms = await getSymptoms(session, token);
    final redFlags = symptoms
        .where((s) => s.flagged)
        .map((s) => '${s.date}: ${s.symptomType} (${s.severity}/10)')
        .toList();

    final now = DateTime.now().toUtc();
    return HerDoctorSummary.db.insertRow(
      session,
      HerDoctorSummary(
        summaryKey: 'her_sum_${now.millisecondsSinceEpoch}',
        patientId: patientId,
        generatedAt: now.toIso8601String(),
        status: 'ACTIVE',
        periodSummary:
            '${cycles.length} logged cycles · Typical length ${profile.typicalCycleDays}d / period ${profile.typicalPeriodDays}d',
        cycleRegularity: profile.cycleRegularity,
        redFlags: redFlags,
        clinicalNotes:
            'Patient-authorized HER longitudinal summary. Primary goal: ${profile.primaryGoal}. Known conditions: ${profile.knownConditions.isEmpty ? "None reported" : profile.knownConditions.join(", ")}.',
      ),
    );
  }

  Future<bool> revokeDoctorSummary(
    Session session,
    String token,
    String summaryKey,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final summary = await HerDoctorSummary.db.findFirstRow(
      session,
      where: (t) =>
          t.patientId.equals(patientId) & t.summaryKey.equals(summaryKey),
    );
    if (summary == null) return false;
    await HerDoctorSummary.db.updateRow(
      session,
      summary.copyWith(status: 'REVOKED'),
    );
    return true;
  }

  Future<bool> seedDemoScenario(
    Session session,
    String token,
    String scenario,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    final profile = await getProfile(session, token);
    final now = DateTime.now().toUtc();

    final isPcos = scenario.toLowerCase().contains('pcos');
    await HerProfile.db.updateRow(
      session,
      profile.copyWith(
        cycleRegularity: isPcos ? 'irregular' : 'regular',
        typicalCycleDays: isPcos ? 38 : 28,
        primaryGoal: isPcos ? 'pcos_management' : 'cycle_tracking',
        pcodSymptoms: isPcos
            ? const ['irregular_cycles', 'acne', 'fatigue']
            : const [],
        updatedAt: now,
      ),
    );
    return true;
  }

  Map<String, Object?> _cycleToMap(HerCycle c) => {
    'id': c.cycleKey,
    'startDate': c.startDate,
    'endDate': c.endDate,
    'cycleLengthDays': c.cycleLengthDays,
    'periodLengthDays': c.periodLengthDays,
    'flowIntensity': c.flowIntensity,
    'crampsSeverity': c.crampsSeverity,
    'notes': c.notes,
  };

  Map<String, Object?> _analyzeCycles(
    List<HerCycle> cycles,
    HerProfile profile,
  ) {
    if (cycles.isEmpty) {
      return {
        'status': 'INSUFFICIENT_DATA',
        'totalIntervals': 0,
        'hasIrregularity': false,
        'hasAmenorrhea': false,
        'irregularityFlags': <String>[],
        'caveats': <String>[
          'Log at least two cycle start dates for statistical variance analysis.',
        ],
      };
    }

    final lengths = cycles
        .map((c) => c.cycleLengthDays ?? profile.typicalCycleDays)
        .toList();
    final mean = lengths.reduce((a, b) => a + b) / lengths.length;
    final variance =
        lengths
            .map((l) => pow(l - mean, 2).toDouble())
            .reduce((a, b) => a + b) /
        lengths.length;
    final stdDev = sqrt(variance);
    final sorted = [...lengths]..sort();
    final median = sorted[sorted.length ~/ 2];

    final latestStart =
        DateTime.tryParse(cycles.first.startDate) ??
        DateTime.now().toUtc().subtract(const Duration(days: 8));
    final nextStart = latestStart.add(Duration(days: median));
    final nextEnd = nextStart.add(const Duration(days: 3));
    final hasIrregularity = stdDev > 5.0 || sorted.any((l) => l < 21 || l > 35);

    return {
      'status': 'COMPUTED',
      'totalIntervals': cycles.length,
      'meanLengthDays': double.parse(mean.toStringAsFixed(1)),
      'stdDevDays': double.parse(stdDev.toStringAsFixed(1)),
      'medianLengthDays': median,
      'shortestCycleDays': sorted.first,
      'longestCycleDays': sorted.last,
      'predictedNextWindowStart': nextStart.toIso8601String().substring(0, 10),
      'predictedNextWindowEnd': nextEnd.toIso8601String().substring(0, 10),
      'hasIrregularity': hasIrregularity,
      'hasAmenorrhea':
          DateTime.now().toUtc().difference(latestStart).inDays > 90,
      'irregularityFlags': hasIrregularity
          ? ['CYCLE_VARIABILITY_OBSERVED']
          : <String>[],
      'caveats': <String>[
        'Calendar projections assume physiological regularity and are non-diagnostic.',
      ],
    };
  }

  Map<String, Object?> _computePhaseDetail(
    HerProfile profile,
    List<HerCycle> cycles,
    DateTime targetDate,
  ) {
    final startDate = cycles.isNotEmpty
        ? (DateTime.tryParse(cycles.first.startDate) ??
              targetDate.subtract(const Duration(days: 8)))
        : (DateTime.tryParse(profile.lastPeriodStartDate ?? '') ??
              targetDate.subtract(const Duration(days: 8)));

    final cycleLen = profile.typicalCycleDays.clamp(21, 45);
    final periodLen = profile.typicalPeriodDays.clamp(2, 10);
    final diffDays = targetDate.difference(startDate).inDays;
    final normDay = diffDays >= 0
        ? (diffDays % cycleLen) + 1
        : cycleLen - (diffDays.abs() % cycleLen) + 1;

    final ovulationDay = (cycleLen - 14).clamp(periodLen + 2, cycleLen - 2);
    final fertileStart = (ovulationDay - 5).clamp(periodLen + 1, cycleLen);
    final fertileEnd = (ovulationDay + 1).clamp(1, cycleLen);

    String phase = 'FOLLICULAR';
    String title = 'Follicular Phase';
    String subtitle = 'Energy rises steadily as estrogen builds';
    String pregnancyChance = 'LOW';
    bool isPeriod = false;
    bool isOvulation = false;
    bool isFertile = false;

    if (normDay <= periodLen) {
      phase = 'MENSTRUAL';
      title = 'Menstrual Phase';
      subtitle = 'Day $normDay of period · Restorative care window';
      pregnancyChance = 'VERY_LOW';
      isPeriod = true;
    } else if (normDay == ovulationDay) {
      phase = 'OVULATION';
      title = 'Ovulation Day';
      subtitle = 'Peak fertility window';
      pregnancyChance = 'HIGH';
      isOvulation = true;
      isFertile = true;
    } else if (normDay >= fertileStart && normDay <= fertileEnd) {
      phase = 'FERTILE_WINDOW';
      title = 'Fertile Window';
      subtitle = 'Approaching ovulation window';
      pregnancyChance = 'MEDIUM_HIGH';
      isFertile = true;
    } else if (normDay > ovulationDay) {
      phase = 'LUTEAL';
      title = 'Luteal Phase';
      subtitle = 'Progesterone dominant · Prioritize sleep & hydration';
      pregnancyChance = 'LOW';
    }

    final daysLeft = max(1, cycleLen - normDay + 1);
    final nextDate = targetDate.add(Duration(days: daysLeft));

    return {
      'targetDate': targetDate.toIso8601String().substring(0, 10),
      'cycleDay': normDay,
      'totalCycleDays': cycleLen,
      'phase': phase,
      'phaseTitle': title,
      'phaseSubtitle': subtitle,
      'pregnancyChance': pregnancyChance,
      'isOvulationDay': isOvulation,
      'isFertileWindow': isFertile,
      'isPeriodDay': isPeriod,
      'daysUntilNextPeriod': daysLeft,
      'predictedNextPeriodDate': nextDate.toIso8601String().substring(0, 10),
      'periodLengthDays': periodLen,
      'hormoneSummary': {
        'estrogen': phase == 'FOLLICULAR' || phase == 'OVULATION'
            ? 'HIGH'
            : 'MODERATE',
        'progesterone': phase == 'LUTEAL' ? 'HIGH' : 'LOW',
        'lh': phase == 'OVULATION' ? 'SURGE' : 'BASELINE',
      },
      'dailyInsights': {
        'bodyAndEnergy': subtitle,
        'nutritionFocus': isPeriod
            ? 'Iron-rich greens, warm ginger-turmeric tea, and steady hydration.'
            : 'Balanced protein, complex millets, and omega-3 fatty acids.',
        'movementAdvice': isPeriod
            ? 'Restorative yin yoga and gentle walking.'
            : 'Moderate aerobic conditioning and core stability.',
        'ayurvedicDosha': phase == 'LUTEAL'
            ? 'Pitta-Vata Soothing'
            : 'Tridoshic Harmony',
      },
    };
  }

  List<Map<String, Object?>> _wellnessCatalog() => const [
    {
      'id': 'yoga_supta_rest',
      'category': 'yoga_movement',
      'title': 'Supta Baddha Konasana (Reclined Restorative)',
      'description':
          '5 minutes supine relaxation with knees supported by cushions.',
      'rationale': 'Aids pelvic lymphatic drainage and calms nervous tension.',
      'targetPhase': 'all',
      'contraindications': ['Active acid reflux'],
    },
    {
      'id': 'yoga_viparita_karani',
      'category': 'yoga_movement',
      'title': 'Viparita Karani (Legs-Up-The-Wall Pose)',
      'description':
          '5 to 8 minutes passive elevation against wall for venous return.',
      'rationale': 'Activates parasympathetic tone and eases sleep onset.',
      'targetPhase': 'all',
      'contraindications': ['Glaucoma', 'Uncontrolled hypertension'],
    },
    {
      'id': 'yoga_setu_bandhasana',
      'category': 'yoga_movement',
      'title': 'Setu Bandhasana (Supported Bridge Pose)',
      'description': '4 minutes with block under sacrum to open anterior hips.',
      'rationale':
          'Strengthens posterior chain and improves thoracic expansion.',
      'targetPhase': 'all',
      'contraindications': [
        'Acute neck trauma',
        'Severe lumbar disc herniation',
      ],
    },
    {
      'id': 'yoga_bhujangasana',
      'category': 'yoga_movement',
      'title': 'Bhujangasana (Gentle Cobra Pose)',
      'description': '3 slow repetitions focusing on mid-back extension.',
      'rationale': 'Supports postural spinal extensors.',
      'targetPhase': 'follicular',
      'contraindications': ['Second/third trimester pregnancy'],
    },
    {
      'id': 'yoga_nadi_shodhana',
      'category': 'yoga_movement',
      'title': 'Nadi Shodhana (Alternate Nostril Breath)',
      'description': '5 minutes rhythmic breathing (inhale 4s, exhale 4s).',
      'rationale': 'Balances autonomic nervous system and reduces stress.',
      'targetPhase': 'all',
      'contraindications': ['Complete nasal obstruction'],
    },
    {
      'id': 'yoga_sheetali',
      'category': 'yoga_movement',
      'title': 'Sheetali Pranayama (Cooling Breath)',
      'description': '8 to 10 slow cooling inhalations.',
      'rationale': 'Reduces internal heat (Pitta) and fatigue.',
      'targetPhase': 'luteal',
      'contraindications': ['Severe respiratory congestion'],
    },
    {
      'id': 'yoga_chair_pigeon',
      'category': 'yoga_movement',
      'title': 'Seated Chair Pigeon (Figure Four Stretch)',
      'description': 'Seated piriformis stretch with upright spine.',
      'rationale': 'Accessible sciatic & hip decompression for desk posture.',
      'targetPhase': 'all',
      'contraindications': ['Recent hip replacement'],
    },
    {
      'id': 'yoga_surya_namaskar',
      'category': 'yoga_movement',
      'title': 'Surya Namaskar (Slow Restorative Flow)',
      'description': '3 to 5 breath-synchronized standing-to-lunge cycles.',
      'rationale': 'Full-body joint mobility and metabolic conditioning.',
      'targetPhase': 'follicular',
      'contraindications': ['Uncontrolled high blood pressure'],
    },
  ];
}
