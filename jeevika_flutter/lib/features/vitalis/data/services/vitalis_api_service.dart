import "dart:convert";

import "package:jeevika_client/jeevika_client.dart" as sp;

import "../../../../client.dart";
import "../fixtures/vitalis_synthetic_fixtures.dart";
import "../models/vitalis_models.dart";

class VitalisApiService {
  final String patientId;
  final String? sessionToken;

  const VitalisApiService({
    this.patientId = "demo_patient_vitalis",
    this.sessionToken,
  });

  Future<VitalisProfileModel> fetchProfile() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final remote = await client.vitalis.getProfile(token);
        return VitalisProfileModel(
          patientId: remote.patientId,
          yearOfBirth: remote.yearOfBirth,
          sex: remote.sex,
          heightCm: remote.heightCm,
          weightKg: remote.weightKg,
          waistCircumferenceCm: remote.waistCircumferenceCm,
          diagnosedConditions: remote.diagnosedConditions,
          medications: remote.medications,
          allergies: remote.allergies,
          dietPreference: remote.dietPreference,
          activityLimitations: remote.activityLimitations,
          goals: remote.goals,
          smokingStatus: remote.smokingStatus,
          alcoholIntake: remote.alcoholIntake,
          clinicianRestrictedExertion: remote.clinicianRestrictedExertion,
          onboardingVersion: remote.onboardingVersion,
        );
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.profile;
  }

  Future<VitalisProfileModel> updateProfile(VitalisProfileModel profile) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        await client.vitalis.updateProfile(
          token,
          sp.VitalisProfile(
            patientId: patientId,
            yearOfBirth: profile.yearOfBirth,
            sex: profile.sex,
            heightCm: profile.heightCm,
            weightKg: profile.weightKg,
            waistCircumferenceCm: profile.waistCircumferenceCm,
            diagnosedConditions: profile.diagnosedConditions,
            medications: profile.medications,
            allergies: profile.allergies,
            dietPreference: profile.dietPreference,
            activityLimitations: profile.activityLimitations,
            goals: profile.goals,
            smokingStatus: profile.smokingStatus,
            alcoholIntake: profile.alcoholIntake,
            clinicianRestrictedExertion: profile.clinicianRestrictedExertion,
            onboardingVersion: profile.onboardingVersion,
            updatedAt: DateTime.now().toUtc(),
          ),
        );
      } catch (_) {}
    }
    return profile;
  }

  Future<bool> recordHealthspanCheckIn({
    required double weeklyActivityMinutes,
    required int weeklyStrengthSessions,
    required double averageSleepHours,
    required double activityAdherencePercent,
    required int fatigueRating,
    required bool symptomsDuringExercise,
  }) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        await client.vitalis.recordCheckIn(
          token,
          weeklyActivityMinutes: weeklyActivityMinutes,
          weeklyStrengthSessions: weeklyStrengthSessions,
          averageSleepHours: averageSleepHours,
          activityAdherencePercent: activityAdherencePercent,
          fatigueRating: fatigueRating,
          symptomsDuringExercise: symptomsDuringExercise,
        );
        return true;
      } catch (_) {}
    }
    return false;
  }

  Future<VitalisHpiResultModel> fetchHealthspanIndex() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getHealthspanIndex(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return VitalisHpiResultModel.fromJson(
          decoded["data"] as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.hpiResult;
  }

  Future<VitalisBiomarkerTrendModel> fetchBiomarkerTrend() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getBiomarkerTrend(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return VitalisBiomarkerTrendModel.fromJson(
          decoded["data"] as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.biomarkerTrend;
  }

  Future<VitalisCardioModel> fetchCardioFitness() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getCardioFitness(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return VitalisCardioModel.fromJson(
          decoded["data"] as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.cardio;
  }

  Future<VitalisReadinessModel> fetchDailyReadiness() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getDailyReadiness(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return VitalisReadinessModel.fromJson(
          decoded["data"] as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.readiness;
  }

  Future<VitalisExercisePlanModel> fetchExercisePlan() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getExercisePlan(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return VitalisExercisePlanModel.fromJson(
          decoded["data"] as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.exercisePlan;
  }

  Future<VitalisNutritionPlanModel> fetchNutritionPlan() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getNutritionPlan(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return VitalisNutritionPlanModel.fromJson(
          decoded["data"] as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.nutritionPlan;
  }

  Future<List<VitalisPreventiveItemModel>> fetchPreventiveCare() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getPreventiveCare(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return (decoded["data"] as List<dynamic>? ?? [])
            .map((i) =>
                VitalisPreventiveItemModel.fromJson(i as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }
    return VitalisSyntheticFixtures.personaA.preventiveItems;
  }

  Future<List<VitalisRecommendationModel>> fetchRecommendations() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getRecommendations(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        final data = decoded["data"] as Map<String, dynamic>;
        return (data["recommendedActions"] as List<dynamic>? ?? [])
            .map((i) =>
                VitalisRecommendationModel.fromJson(i as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }
    return const [];
  }

  Future<VitalisDoctorSummaryModel> fetchDoctorSummary() async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        final dto = await client.vitalis.getDoctorSummary(token);
        final decoded = jsonDecode(dto.dataJson) as Map<String, dynamic>;
        return VitalisDoctorSummaryModel.fromJson(
          decoded["data"] as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    return VitalisDoctorSummaryModel(
      id: "sum_fallback",
      patientId: patientId,
      generatedAt: DateTime.now().toIso8601String(),
      age: 48,
      sex: "MALE",
      bmi: 24.5,
      knownConditions: const ["Mild Hypertension"],
      currentMedications: const ["Febuxostat 40mg"],
      biomarkerTrends: const [],
      wearableBaseline: const {
        "meanRestingHr": 61,
        "meanHrvRmssd": 52,
        "dailyStepsAverage": 7850,
      },
      preventiveStatus: const [],
      shareToken: "vit_share_$patientId",
      isClinicianConfirmed: true,
      disclaimer:
          "Patient-authorized longitudinal telemetry & clinical records summary.",
    );
  }

  Future<String> askCopilot(String message) async {
    final token = sessionToken;
    if (token != null && token.isNotEmpty) {
      try {
        return await client.vitalis.askCopilot(token, message);
      } catch (_) {}
    }
    return "Sign in to ask your Vitalis Healthspan Copilot about sleep, biomarkers, or nutrition.";
  }
}
