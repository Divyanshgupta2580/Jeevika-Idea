/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:jeevika_client/src/protocol/protocol.dart' as _inpqa4dz;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'care_plan.dart' as _i9y2gpe3;
import 'medication_schedule.dart' as _iqz5yyjw;

abstract class CarePlanBundle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CarePlanBundle._({
    required this.carePlan,
    required this.medications,
  });

  factory CarePlanBundle({
    required _i9y2gpe3.CarePlan carePlan,
    required List<_iqz5yyjw.MedicationSchedule> medications,
  }) = _CarePlanBundleImpl;

  factory CarePlanBundle.fromJson(Map<String, dynamic> jsonSerialization) {
    return CarePlanBundle(
      carePlan: _inpqa4dz.Protocol().deserialize<_i9y2gpe3.CarePlan>(
        jsonSerialization['carePlan'],
      ),
      medications: _inpqa4dz.Protocol()
          .deserialize<List<_iqz5yyjw.MedicationSchedule>>(
            jsonSerialization['medications'],
          ),
    );
  }

  _i9y2gpe3.CarePlan carePlan;

  List<_iqz5yyjw.MedicationSchedule> medications;

  /// Returns a shallow copy of this [CarePlanBundle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CarePlanBundle copyWith({
    _i9y2gpe3.CarePlan? carePlan,
    List<_iqz5yyjw.MedicationSchedule>? medications,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CarePlanBundle',
      'carePlan': carePlan.toJson(),
      'medications': medications.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CarePlanBundle',
      'carePlan': carePlan.toJsonForProtocol(),
      'medications': medications.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CarePlanBundleImpl extends CarePlanBundle {
  _CarePlanBundleImpl({
    required _i9y2gpe3.CarePlan carePlan,
    required List<_iqz5yyjw.MedicationSchedule> medications,
  }) : super._(
         carePlan: carePlan,
         medications: medications,
       );

  /// Returns a shallow copy of this [CarePlanBundle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CarePlanBundle copyWith({
    _i9y2gpe3.CarePlan? carePlan,
    List<_iqz5yyjw.MedicationSchedule>? medications,
  }) {
    return CarePlanBundle(
      carePlan: carePlan ?? this.carePlan.copyWith(),
      medications:
          medications ?? this.medications.map((e0) => e0.copyWith()).toList(),
    );
  }
}
