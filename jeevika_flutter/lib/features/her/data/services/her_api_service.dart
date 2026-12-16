import "dart:convert";

import "package:jeevika_client/jeevika_client.dart" as sp;
import "package:shared_preferences/shared_preferences.dart";

import "../../../../client.dart";
import "../models/her_models.dart";

class HerApiService {
  final String patientId;
  final String? sessionToken;

  const HerApiService({
    this.patientId = "demo_patient_her",
    this.sessionToken,
  });

  String _cacheKey(String sub) => "jeevika_her_${patientId}_$sub";

  Future<SharedPreferences?> _getPrefs() async {
    try {
      return await SharedPreferences.getInstance();
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveLocalProfile(HerProfileModel profile) async {
    final prefs = await _getPrefs();
    if (prefs == null) return;
    await prefs.setString(_cacheKey("profile"), jsonEncode(profile.toJson()));
  }

  Future<HerProfileModel?> _loadLocalProfile() async {
    final prefs = await _getPrefs();
    final raw = prefs?.getString(_cacheKey("profile"));
    if (raw == null) return null;
    try {
      return HerProfileModel.fromJson(jsonDecode(raw) as Map<String, Object?>);
    } catch (_) {
      return null;
    }
  }

  Future<HerProfileModel> fetchProfile() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final remote = await client.her.getProfile(token);
        final profile = HerProfileModel(
          patientId: remote.patientId,
          yearOfBirth: remote.yearOfBirth,
          menarcheAge: remote.menarcheAge,
          isPregnantOrLactating: remote.isPregnantOrLactating,
          hormonalContraception: remote.hormonalContraception,
          dietPreference: remote.dietPreference,
          knownConditions: remote.knownConditions,
          mobilityRestrictions: remote.mobilityRestrictions,
          allergies: remote.allergies,
          lifestyleGoals: remote.lifestyleGoals,
          lastPeriodStartDate: remote.lastPeriodStartDate,
          typicalCycleDays: remote.typicalCycleDays,
          typicalPeriodDays: remote.typicalPeriodDays,
          cycleRegularity: remote.cycleRegularity,
          primaryGoal: remote.primaryGoal,
          pcodSymptoms: remote.pcodSymptoms,
        );
        await _saveLocalProfile(profile);
        return profile;
      } catch (_) {}
    }
    return (await _loadLocalProfile()) ??
        HerProfileModel(patientId: patientId, yearOfBirth: 1999);
  }

  Future<HerProfileModel> updateProfile(HerProfileModel profile) async {
    await _saveLocalProfile(profile);
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        await client.her.updateProfile(
          token,
          sp.HerProfile(
            patientId: patientId,
            yearOfBirth: profile.yearOfBirth,
            menarcheAge: profile.menarcheAge,
            isPregnantOrLactating: profile.isPregnantOrLactating,
            hormonalContraception: profile.hormonalContraception,
            dietPreference: profile.dietPreference,
            knownConditions: profile.knownConditions,
            mobilityRestrictions: profile.mobilityRestrictions,
            allergies: profile.allergies,
            lifestyleGoals: profile.lifestyleGoals,
            lastPeriodStartDate: profile.lastPeriodStartDate,
            typicalCycleDays: profile.typicalCycleDays,
            typicalPeriodDays: profile.typicalPeriodDays,
            cycleRegularity: profile.cycleRegularity,
            primaryGoal: profile.primaryGoal,
            pcodSymptoms: profile.pcodSymptoms,
            updatedAt: DateTime.now().toUtc(),
          ),
        );
      } catch (_) {}
    }
    return profile;
  }

  Future<(List<HerCycleModel>, HerCycleAnalysisModel)> fetchCycles() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.her.getCycles(token);
        final data = jsonDecode(dto.dataJson) as Map<String, Object?>;
        final list = (data["cycles"] as List<Object?>? ?? [])
            .map((c) => HerCycleModel.fromJson(c as Map<String, Object?>))
            .toList();
        final analysis = HerCycleAnalysisModel.fromJson(
          (data["analysis"] as Map<String, Object?>?) ?? {},
        );
        return (list, analysis);
      } catch (_) {}
    }
    return (
      <HerCycleModel>[],
      const HerCycleAnalysisModel(status: "INSUFFICIENT_DATA"),
    );
  }

  Future<HerCycleModel> logCycle(HerCycleModel cycle) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final saved = await client.her.logCycle(
          token,
          sp.HerCycle(
            cycleKey: cycle.id,
            patientId: patientId,
            startDate: cycle.startDate,
            endDate: cycle.endDate,
            cycleLengthDays: cycle.cycleLengthDays,
            periodLengthDays: cycle.periodLengthDays,
            flowIntensity: cycle.flowIntensity,
            crampsSeverity: cycle.crampsSeverity,
            notes: cycle.notes,
            createdAt: DateTime.now().toUtc(),
          ),
        );
        return HerCycleModel(
          id: saved.cycleKey,
          startDate: saved.startDate,
          endDate: saved.endDate,
          cycleLengthDays: saved.cycleLengthDays,
          periodLengthDays: saved.periodLengthDays,
          flowIntensity: saved.flowIntensity,
          crampsSeverity: saved.crampsSeverity,
          notes: saved.notes,
        );
      } catch (_) {}
    }
    return cycle;
  }

  Future<HerCyclePhaseDetailModel> fetchTodayPhase({String? date}) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.her.getTodayPhase(token, date: date);
        final decoded = jsonDecode(dto.dataJson) as Map<String, Object?>;
        final data = decoded["data"] as Map<String, Object?>;
        return HerCyclePhaseDetailModel.fromJson(data);
      } catch (_) {}
    }
    final now = DateTime.now();
    return HerCyclePhaseDetailModel(
      targetDate: date ?? now.toIso8601String().substring(0, 10),
      cycleDay: 8,
      totalCycleDays: 28,
      phase: "FOLLICULAR",
      phaseTitle: "Follicular Phase",
      phaseSubtitle: "Energy rises steadily",
      pregnancyChance: "LOW",
      isOvulationDay: false,
      isFertileWindow: false,
      isPeriodDay: false,
      daysUntilNextPeriod: 20,
      predictedNextPeriodDate:
          now.add(const Duration(days: 20)).toIso8601String().substring(0, 10),
    );
  }

  Future<List<HerMonthPhaseEntryModel>> fetchMonthPhases(
    int year,
    int month,
  ) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.her.getMonthPhases(token, year, month);
        final decoded = jsonDecode(dto.dataJson) as Map<String, Object?>;
        final list = (decoded["entries"] as List<Object?>? ?? []);
        return list
            .map((e) =>
                HerMonthPhaseEntryModel.fromJson(e as Map<String, Object?>))
            .toList();
      } catch (_) {}
    }
    return const [];
  }

  Future<HerPcodAssessmentModel> fetchPcodAssessment() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.her.getPcodAssessment(token);
        final data = jsonDecode(dto.dataJson) as Map<String, Object?>;
        return HerPcodAssessmentModel.fromJson(data);
      } catch (_) {}
    }
    return const HerPcodAssessmentModel();
  }

  Future<List<HerSymptomModel>> fetchSymptoms() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final rows = await client.her.getSymptoms(token);
        return rows
            .map(
              (s) => HerSymptomModel(
                id: s.symptomKey,
                logDate: s.date,
                pelvicPain: s.symptomType.toLowerCase().contains("cramp") ||
                        s.symptomType.toLowerCase().contains("pelvic")
                    ? s.severity
                    : 0,
                bloating: s.symptomType.toLowerCase().contains("bloat")
                    ? s.severity
                    : 0,
                headache: s.symptomType.toLowerCase().contains("headache")
                    ? s.severity
                    : 0,
                tags: [s.symptomType],
                notes: s.notes,
              ),
            )
            .toList();
      } catch (_) {}
    }
    return const [];
  }

  Future<(HerSymptomModel, SafetyCheckResultModel)> logSymptom(
    Map<String, Object?> payload,
  ) async {
    final token = sessionToken;
    final tags = (payload["tags"] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        const <String>[];
    final pelvicPain = (payload["pelvicPain"] as num?)?.toInt() ?? 0;
    final bloating = (payload["bloating"] as num?)?.toInt() ?? 0;
    final headache = (payload["headache"] as num?)?.toInt() ?? 0;
    final logDate = payload["logDate"]?.toString() ??
        DateTime.now().toIso8601String().substring(0, 10);
    final notes = payload["notes"]?.toString();
    final label = tags.isNotEmpty
        ? tags.join(", ")
        : (pelvicPain > 0
            ? "Pelvic Pain"
            : bloating > 0
                ? "Bloating"
                : "Symptom Check-In");
    final severity = [pelvicPain, bloating, headache, 5].reduce(
      (a, b) => a > b ? a : b,
    );

    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.her.logSymptom(
          token,
          logDate,
          label,
          severity,
          notes: notes,
        );
        final data = jsonDecode(dto.dataJson) as Map<String, Object?>;
        final saved = HerSymptomModel.fromJson(
          data["symptom"] as Map<String, Object?>,
        );
        final safety = SafetyCheckResultModel.fromJson(
          data["safetyCheck"] as Map<String, Object?>,
        );
        return (saved, safety);
      } catch (_) {}
    }
    return (HerSymptomModel.fromJson(payload), const SafetyCheckResultModel());
  }

  Future<List<HerScreeningFindingModel>> evaluateScreening({
    Map<String, Object?>? answers,
  }) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final stringAnswers = <String, String>{
          if (answers != null)
            for (final entry in answers.entries)
              entry.key: entry.value?.toString() ?? "",
        };
        final dto = await client.her.evaluateScreening(
          token,
          "pcod",
          stringAnswers,
        );
        final data = jsonDecode(dto.dataJson) as Map<String, Object?>;
        final list = (data["findings"] as List<Object?>? ?? []);
        return list
            .map((e) =>
                HerScreeningFindingModel.fromJson(e as Map<String, Object?>))
            .toList();
      } catch (_) {}
    }
    return const [];
  }

  static const List<HerWellnessItemModel> defaultYogaItems = [
    HerWellnessItemModel(
      id: "yoga_supta_rest",
      category: "yoga_movement",
      title: "Supta Baddha Konasana (Reclined Restorative)",
      description:
          "5 minutes supine relaxation with knees supported by cushions.",
      rationale: "Aids lymphatic drainage and promotes cellular recovery.",
      targetPhase: "all",
      contraindications: ["Active acid reflux"],
    ),
    HerWellnessItemModel(
      id: "yoga_nadi_shodhana",
      category: "yoga_movement",
      title: "Nadi Shodhana (Alternate Nostril Breath)",
      description: "5 minutes rhythmic breathing (inhale 4s, exhale 4s).",
      rationale: "Balances autonomic nervous system and lowers stress.",
      targetPhase: "all",
      contraindications: ["Complete nasal obstruction"],
    ),
  ];

  Future<List<HerWellnessItemModel>> fetchWellness({String? category}) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.her.getWellness(token, category: category);
        final data = jsonDecode(dto.dataJson) as Map<String, Object?>;
        final list = (data["items"] as List<Object?>? ?? []);
        return list
            .map((e) =>
                HerWellnessItemModel.fromJson(e as Map<String, Object?>))
            .toList();
      } catch (_) {}
    }
    return defaultYogaItems;
  }

  Future<HerDoctorSummaryModel?> generateDoctorSummary() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final s = await client.her.generateDoctorSummary(token);
        return HerDoctorSummaryModel(
          id: s.summaryKey,
          patientId: s.patientId,
          generatedAt: s.generatedAt,
          isRevoked: s.status == "REVOKED",
          shareToken: s.summaryKey,
        );
      } catch (_) {}
    }
    return null;
  }

  Future<bool> revokeDoctorSummary(String summaryId) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        return await client.her.revokeDoctorSummary(token, summaryId);
      } catch (_) {}
    }
    return false;
  }

  Future<bool> seedDemoScenario(String scenario) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        return await client.her.seedDemoScenario(token, scenario);
      } catch (_) {}
    }
    return false;
  }
}
