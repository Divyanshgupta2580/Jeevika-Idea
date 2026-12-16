import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/auth_security_service.dart';

class CarePlanEndpoint extends Endpoint {
  Future<CarePlanBundle> getCarePlan(Session session, String token) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );

    var plan = await CarePlan.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (plan == null) {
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
      plan = await CarePlan.db.findFirstRow(
        session,
        where: (t) => t.patientId.equals(patientId),
      );
    }

    final meds = await MedicationSchedule.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
      orderBy: (t) => t.id,
    );

    return CarePlanBundle(carePlan: plan!, medications: meds);
  }

  Future<CarePlanBundle> toggleMedicationTaken(
    Session session,
    String token,
    String itemKey,
    bool isTaken,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final med = await MedicationSchedule.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId) & t.itemKey.equals(itemKey),
    );
    if (med == null) {
      throw Exception('Medication schedule item not found');
    }

    final now = DateTime.now().toUtc();
    await MedicationSchedule.db.updateRow(
      session,
      med.copyWith(isTaken: isTaken, takenAt: isTaken ? now : null),
    );

    final allMeds = await MedicationSchedule.db.find(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    final allTaken = allMeds.isNotEmpty && allMeds.every((m) => m.isTaken);
    final plan = await CarePlan.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId),
    );
    if (plan != null && allTaken && !med.isTaken) {
      await CarePlan.db.updateRow(
        session,
        plan.copyWith(streakDays: plan.streakDays + 1, updatedAt: now),
      );
    }

    return getCarePlan(session, token);
  }

  Future<CarePlanBundle> toggleMedicationReminder(
    Session session,
    String token,
    String itemKey,
    bool enabled,
  ) async {
    final patientId = await AuthSecurityService.requirePatientId(
      session,
      token,
    );
    final med = await MedicationSchedule.db.findFirstRow(
      session,
      where: (t) => t.patientId.equals(patientId) & t.itemKey.equals(itemKey),
    );
    if (med == null) {
      throw Exception('Medication schedule item not found');
    }

    await MedicationSchedule.db.updateRow(
      session,
      med.copyWith(reminderEnabled: enabled),
    );

    return getCarePlan(session, token);
  }

  Future<CarePlanBundle> updateRoutineAlarms(
    Session session,
    String token,
    String morningAlarm,
    String afternoonAlarm,
    String nightAlarm,
    bool soundAlerts,
    bool vibrationAlerts,
  ) async {
    await AuthSecurityService.requirePatientId(session, token);
    final bundle = await getCarePlan(session, token);
    final updatedPlan = bundle.carePlan.copyWith(
      morningAlarm: morningAlarm,
      afternoonAlarm: afternoonAlarm,
      nightAlarm: nightAlarm,
      soundAlerts: soundAlerts,
      vibrationAlerts: vibrationAlerts,
      updatedAt: DateTime.now().toUtc(),
    );
    await CarePlan.db.updateRow(session, updatedPlan);
    return getCarePlan(session, token);
  }
}
