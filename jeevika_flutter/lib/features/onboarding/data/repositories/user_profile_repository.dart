import "package:flutter/foundation.dart";
import "package:jeevika_client/jeevika_client.dart";

import "../../../../client.dart";
import "../models/user_profile_model.dart";

class UserProfileRepository {
  Future<UserProfile?> fetchAndSyncProfile({
    required UserProfile profile,
    required String token,
  }) async {
    try {
      final remote = await client.patientProfile.getProfile(token);
      return UserProfile(
        patientId: remote.patientId,
        name: remote.name,
        phone: remote.phone,
        email: remote.email,
        dob: remote.dob,
        sex: remote.sex.toUpperCase(),
        bloodGroup: remote.bloodGroup,
        heightCm: remote.heightCm,
        weightKg: remote.weightKg,
        waistCircumferenceCm: remote.waistCircumferenceCm,
        abhaNumber: remote.abhaNumber,
        emergencyContact: remote.emergencyContact,
        address: remote.address,
        chronicConditions: remote.chronicConditions,
        allergies: remote.allergies,
        medications: remote.medications,
        primaryDosha: remote.primaryDosha,
        secondaryDosha: remote.secondaryDosha,
        prakritiSummary: remote.prakritiSummary,
        agniType: remote.agniType,
        dietPreference: remote.dietPreference,
        sleepHours: remote.sleepHours,
        stressLevel: remote.stressLevel,
        primaryFocus: remote.primaryFocus,
        themeMode: remote.themeMode,
        language: remote.language,
        onboardingComplete: remote.onboardingComplete,
      );
    } catch (_) {
      debugPrint("Patient profile could not be refreshed.");
      return null;
    }
  }

  Future<void> syncProfileToBackend(UserProfile profile, String token) async {
    try {
      await client.patientProfile.updateProfile(
        token,
        PatientProfile(
          patientId: profile.patientId,
          name: profile.name,
          phone: profile.phone,
          email: profile.email,
          dob: profile.dob,
          sex: profile.sex,
          bloodGroup: profile.bloodGroup,
          heightCm: profile.heightCm,
          weightKg: profile.weightKg,
          waistCircumferenceCm: profile.waistCircumferenceCm,
          abhaNumber: profile.abhaNumber,
          emergencyContact: profile.emergencyContact,
          address: profile.address,
          chronicConditions: profile.chronicConditions,
          allergies: profile.allergies,
          medications: profile.medications,
          primaryDosha: profile.primaryDosha,
          secondaryDosha: profile.secondaryDosha,
          prakritiSummary: profile.prakritiSummary,
          agniType: profile.agniType,
          dietPreference: profile.dietPreference,
          sleepHours: profile.sleepHours,
          stressLevel: profile.stressLevel,
          primaryFocus: profile.primaryFocus,
          themeMode: profile.themeMode,
          language: profile.language,
          onboardingComplete: profile.onboardingComplete,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
    } catch (_) {
      debugPrint("Patient profile could not be synchronized.");
    }
  }

  Future<void> syncPreferencesToBackend(
    UserProfile profile,
    String token,
  ) async {
    try {
      await client.patientProfile.updatePreferences(
        token,
        primaryFocus: profile.primaryFocus,
        themeMode: profile.themeMode,
        language: profile.language,
      );
    } catch (_) {
      debugPrint("Patient preferences could not be synchronized.");
    }
  }
}
