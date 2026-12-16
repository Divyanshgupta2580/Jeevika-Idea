import "package:flutter/foundation.dart";
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:jeevika_client/jeevika_client.dart";
import "package:shared_preferences/shared_preferences.dart";

import "../../../../client.dart";
import "../models/auth_models.dart";

class AuthRepository {
  static const _webTokenKey = "jeevika_session_token_v3";
  static const _nativeTokenKey = "jeevika_patient_session_token_v3";
  final FlutterSecureStorage? _secureStorage;
  AuthSession? _session;

  AuthRepository({FlutterSecureStorage? secureStorage})
      : _secureStorage = secureStorage ?? _platformStorage();

  static FlutterSecureStorage? _platformStorage() {
    if (kIsWeb) return null;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return null;
    }
    return const FlutterSecureStorage(
      iOptions: IOSOptions(
        accessibility: KeychainAccessibility.unlocked_this_device,
      ),
    );
  }

  AuthSession _fromDto(PatientSessionDto dto) {
    return AuthSession(
      token: dto.token,
      patientId: dto.patientId,
      patientName: dto.patientName,
      phone: dto.phone,
      email: dto.email,
      abhaNumber: dto.abhaNumber,
      onboardingComplete: dto.onboardingComplete,
      expiresAt: dto.expiresAt,
    );
  }

  Future<AuthSession?> restoreSession() async {
    try {
      String? token = _session?.token;
      if (token == null || token.isEmpty) {
        if (_secureStorage != null) {
          token = await _secureStorage.read(key: _nativeTokenKey);
        }
        if (token == null || token.isEmpty) {
          final prefs = await SharedPreferences.getInstance();
          token = prefs.getString(_webTokenKey);
        }
      }
      if (token == null || token.isEmpty) return null;

      final dto = await client.patientAuth.verifySession(token);
      if (dto == null) {
        await clearSession();
        return null;
      }
      final restored = _fromDto(dto);
      await saveSession(restored);
      return restored;
    } catch (_) {
      debugPrint("Could not restore the patient session.");
      return null;
    }
  }

  Future<bool> isSessionRejected(String token) async {
    try {
      final dto = await client.patientAuth.verifySession(token);
      return dto == null;
    } catch (_) {
      return false;
    }
  }

  Future<void> saveSession(AuthSession session) async {
    _session = session;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_webTokenKey, session.token);
      if (_secureStorage != null) {
        await _secureStorage.write(key: _nativeTokenKey, value: session.token);
      }
    } catch (_) {
      debugPrint("Session storage could not be updated.");
    }
  }

  Future<void> clearSession() async {
    _session = null;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_webTokenKey);
      if (_secureStorage != null) {
        await _secureStorage.delete(key: _nativeTokenKey);
      }
    } catch (_) {}
  }

  Future<AuthSession> demoLogin() async {
    final dto = await client.patientAuth.demoLogin();
    final session = _fromDto(dto);
    await saveSession(session);
    return session;
  }

  Future<AuthSession> login({
    required String identifier,
    required String password,
  }) async {
    final dto = await client.patientAuth.login(identifier.trim(), password);
    final session = _fromDto(dto);
    await saveSession(session);
    return session;
  }

  Future<AuthSession> signup({
    required String name,
    required String phone,
    required String password,
    required String dob,
    required String sex,
    String? email,
    String? abhaNumber,
    String preferredLang = "en",
  }) async {
    final dto = await client.patientAuth.signup(
      name.trim(),
      phone.trim(),
      password,
      email: email?.trim().isEmpty == true ? null : email?.trim(),
      abhaNumber: abhaNumber?.trim().isEmpty == true ? null : abhaNumber?.trim(),
    );
    final session = _fromDto(dto);
    await saveSession(session);
    try {
      final profile = await client.patientProfile.getProfile(session.token);
      await client.patientProfile.updateProfile(
        session.token,
        profile.copyWith(
          dob: dob,
          sex: sex,
          language: preferredLang,
        ),
      );
    } catch (_) {}
    return session;
  }

  Future<void> logout(String token) async {
    try {
      await client.patientAuth.logout(token);
    } catch (_) {}
    await clearSession();
  }
}
