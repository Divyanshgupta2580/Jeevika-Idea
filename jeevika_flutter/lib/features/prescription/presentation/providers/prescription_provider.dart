import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:jeevika_client/jeevika_client.dart";

import "../../../../client.dart";
import "../../../../core/services/medicine_reminder_service.dart";
import "../../../auth/presentation/providers/auth_provider.dart";
import "../../data/models/prescription_models.dart";

MedicineTimeSlot _parseSlot(String slotStr) {
  final s = slotStr.toLowerCase();
  if (s.contains("morn")) return MedicineTimeSlot.morning;
  if (s.contains("after")) return MedicineTimeSlot.afternoon;
  return MedicineTimeSlot.night;
}

TimeOfDay _parseTime(String raw, TimeOfDay fallback) {
  final m = RegExp(r"(\d{1,2}):(\d{2})\s*(AM|PM)?", caseSensitive: false)
      .firstMatch(raw.trim());
  if (m == null) return fallback;
  var hour = int.tryParse(m.group(1) ?? "") ?? fallback.hour;
  final minute = int.tryParse(m.group(2) ?? "") ?? fallback.minute;
  final meridiem = m.group(3)?.toUpperCase();
  if (meridiem == "PM" && hour < 12) hour += 12;
  if (meridiem == "AM" && hour == 12) hour = 0;
  return TimeOfDay(hour: hour.clamp(0, 23), minute: minute.clamp(0, 59));
}

String _formatTimeOfDay(TimeOfDay t) {
  final hour12 = t.hour == 0 ? 12 : (t.hour > 12 ? t.hour - 12 : t.hour);
  final suffix = t.hour >= 12 ? "PM" : "AM";
  final minStr = t.minute.toString().padLeft(2, "0");
  final hrStr = hour12.toString().padLeft(2, "0");
  return "$hrStr:$minStr $suffix";
}

@immutable
class PrescriptionState {
  final bool isLoading;
  final String? errorMessage;
  final DoctorAdvice? doctorAdvice;
  final List<MedicineItem> medicines;
  final ReminderRoutine routine;
  final int streakDays;

  const PrescriptionState({
    this.isLoading = false,
    this.errorMessage,
    this.doctorAdvice,
    this.medicines = const [],
    this.routine = const ReminderRoutine(),
    this.streakDays = 0,
  });

  PrescriptionState copyWith({
    bool? isLoading,
    String? errorMessage,
    DoctorAdvice? doctorAdvice,
    List<MedicineItem>? medicines,
    ReminderRoutine? routine,
    int? streakDays,
  }) {
    return PrescriptionState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      doctorAdvice: doctorAdvice ?? this.doctorAdvice,
      medicines: medicines ?? this.medicines,
      routine: routine ?? this.routine,
      streakDays: streakDays ?? this.streakDays,
    );
  }

  List<MedicineItem> get morningMedicines =>
      medicines.where((m) => m.timeSlot == MedicineTimeSlot.morning).toList();

  List<MedicineItem> get afternoonMedicines =>
      medicines.where((m) => m.timeSlot == MedicineTimeSlot.afternoon).toList();

  List<MedicineItem> get nightMedicines =>
      medicines.where((m) => m.timeSlot == MedicineTimeSlot.night).toList();

  int get takenCount => medicines.where((m) => m.isTaken).length;
  int get totalCount => medicines.length;

  double get adherenceProgress =>
      totalCount == 0 ? 0.0 : (takenCount / totalCount).clamp(0.0, 1.0);

  bool get isAllTakenToday => totalCount > 0 && takenCount == totalCount;
}

class PrescriptionNotifier extends StateNotifier<PrescriptionState> {
  final MedicineReminderService _reminderService;
  final Ref _ref;

  PrescriptionNotifier(this._reminderService, this._ref)
      : super(const PrescriptionState()) {
    _ref.listen<AuthState>(authProvider, (prev, next) {
      if (next.isAuthenticated &&
          next.session?.token != prev?.session?.token) {
        unawaited(loadPrescription());
      } else if (!next.isAuthenticated) {
        state = const PrescriptionState();
      }
    }, fireImmediately: true);
  }

  String? get _token => _ref.read(authProvider).session?.token;

  void _applyBundle(CarePlanBundle bundle) {
    final plan = bundle.carePlan;
    final advice = DoctorAdvice(
      doctorName: plan.doctorName,
      specialty: plan.specialty,
      hospital: plan.hospital,
      opdRoom: plan.opdRoom,
      rxId: plan.rxId,
      prescriptionDate: plan.prescriptionDate,
      validTillDate: plan.validTillDate,
      dietRestrictions: plan.dietRestrictions,
      hydrationTarget: plan.hydrationTarget,
      followUpDate: plan.followUpDate,
      doctorNotes: plan.doctorNotes,
    );

    final meds = bundle.medications
        .map(
          (m) => MedicineItem(
            id: m.itemKey,
            prescriptionId: m.prescriptionId,
            name: m.name,
            dosageForm: m.dosageForm,
            strength: m.strength,
            timeSlot: _parseSlot(m.timeSlot),
            scheduledTime: m.scheduledTime,
            instructions: m.instructions,
            isTaken: m.isTaken,
            reminderEnabled: m.reminderEnabled,
            takenAt: m.takenAt,
          ),
        )
        .toList();

    final routine = ReminderRoutine(
      morningTime: _parseTime(plan.morningAlarm, const TimeOfDay(hour: 8, minute: 0)),
      afternoonTime: _parseTime(plan.afternoonAlarm, const TimeOfDay(hour: 13, minute: 0)),
      nightTime: _parseTime(plan.nightAlarm, const TimeOfDay(hour: 20, minute: 30)),
      soundEnabled: plan.soundAlerts,
      vibrationEnabled: plan.vibrationAlerts,
    );

    state = state.copyWith(
      isLoading: false,
      doctorAdvice: advice,
      medicines: meds,
      routine: routine,
      streakDays: plan.streakDays,
    );

    final active = meds
        .where((m) => m.reminderEnabled && !m.isTaken)
        .map((m) => m.toScheduledMedication())
        .toList();
    unawaited(_scheduleSafe(active));
  }

  Future<void> _scheduleSafe(List<ScheduledMedication> active) async {
    try {
      await _reminderService.initialize();
      await _reminderService.schedulePrescription(active);
    } catch (_) {}
  }

  Future<void> loadPrescription() async {
    final token = _token;
    if (token == null || token.isEmpty) return;

    state = state.copyWith(isLoading: true);
    try {
      final bundle = await client.carePlan.getCarePlan(token);
      if (!mounted) return;
      _applyBundle(bundle);
    } catch (e) {
      if (!mounted) return;
      state = state.copyWith(
        isLoading: false,
        errorMessage: "Unable to load care plan: $e",
      );
    }
  }

  Future<void> toggleTaken(String medicineId) async {
    final token = _token;
    final current = state.medicines.where((m) => m.id == medicineId).firstOrNull;
    if (token == null || current == null) return;

    final nextTaken = !current.isTaken;
    state = state.copyWith(
      medicines: state.medicines
          .map((m) => m.id == medicineId
              ? m.copyWith(
                  isTaken: nextTaken,
                  takenAt: nextTaken ? DateTime.now() : null,
                )
              : m)
          .toList(),
    );

    try {
      final bundle = await client.carePlan.toggleMedicationTaken(
        token,
        medicineId,
        nextTaken,
      );
      if (mounted) _applyBundle(bundle);
    } catch (_) {}
  }

  Future<void> toggleReminder(String medicineId) async {
    final token = _token;
    final current = state.medicines.where((m) => m.id == medicineId).firstOrNull;
    if (token == null || current == null) return;

    final nextEnabled = !current.reminderEnabled;
    state = state.copyWith(
      medicines: state.medicines
          .map((m) => m.id == medicineId
              ? m.copyWith(reminderEnabled: nextEnabled)
              : m)
          .toList(),
    );

    try {
      final bundle = await client.carePlan.toggleMedicationReminder(
        token,
        medicineId,
        nextEnabled,
      );
      if (mounted) _applyBundle(bundle);
    } catch (_) {}
  }

  Future<void> markSlotDone(MedicineTimeSlot slot) async {
    final token = _token;
    if (token == null) return;

    final toMark = state.medicines
        .where((m) => m.timeSlot == slot && !m.isTaken)
        .toList();
    for (final item in toMark) {
      try {
        final bundle = await client.carePlan.toggleMedicationTaken(
          token,
          item.id,
          true,
        );
        if (mounted) _applyBundle(bundle);
      } catch (_) {}
    }
  }

  Future<void> updateRoutine(ReminderRoutine routine) async {
    final token = _token;
    state = state.copyWith(routine: routine);
    if (token == null) return;

    try {
      final bundle = await client.carePlan.updateRoutineAlarms(
        token,
        _formatTimeOfDay(routine.morningTime),
        _formatTimeOfDay(routine.afternoonTime),
        _formatTimeOfDay(routine.nightTime),
        routine.soundEnabled,
        routine.vibrationEnabled,
      );
      if (mounted) _applyBundle(bundle);
    } catch (_) {}
  }
}

final prescriptionProvider =
    StateNotifierProvider<PrescriptionNotifier, PrescriptionState>((ref) {
  final reminderService = ref.watch(medicineReminderServiceProvider);
  return PrescriptionNotifier(reminderService, ref);
});
