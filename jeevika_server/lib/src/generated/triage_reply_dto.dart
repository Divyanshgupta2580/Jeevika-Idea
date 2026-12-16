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
import 'package:jeevika_server/src/generated/protocol.dart' as _iucxlajg;
import 'package:serverpod/serverpod.dart' as _is;

abstract class TriageReplyDto
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TriageReplyDto._({
    required this.replyText,
    required this.suggestedOptions,
    required this.stepCompleted,
    required this.redFlagTriggered,
    required this.triggerSymptoms,
    required this.triageTier,
  });

  factory TriageReplyDto({
    required String replyText,
    required List<String> suggestedOptions,
    required bool stepCompleted,
    required bool redFlagTriggered,
    required List<String> triggerSymptoms,
    required String triageTier,
  }) = _TriageReplyDtoImpl;

  factory TriageReplyDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return TriageReplyDto(
      replyText: jsonSerialization['replyText'] as String,
      suggestedOptions: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestedOptions'],
      ),
      stepCompleted: _is.BoolJsonExtension.fromJson(
        jsonSerialization['stepCompleted'],
      ),
      redFlagTriggered: _is.BoolJsonExtension.fromJson(
        jsonSerialization['redFlagTriggered'],
      ),
      triggerSymptoms: _iucxlajg.Protocol().deserialize<List<String>>(
        jsonSerialization['triggerSymptoms'],
      ),
      triageTier: jsonSerialization['triageTier'] as String,
    );
  }

  String replyText;

  List<String> suggestedOptions;

  bool stepCompleted;

  bool redFlagTriggered;

  List<String> triggerSymptoms;

  String triageTier;

  /// Returns a shallow copy of this [TriageReplyDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TriageReplyDto copyWith({
    String? replyText,
    List<String>? suggestedOptions,
    bool? stepCompleted,
    bool? redFlagTriggered,
    List<String>? triggerSymptoms,
    String? triageTier,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TriageReplyDto',
      'replyText': replyText,
      'suggestedOptions': suggestedOptions.toJson(),
      'stepCompleted': stepCompleted,
      'redFlagTriggered': redFlagTriggered,
      'triggerSymptoms': triggerSymptoms.toJson(),
      'triageTier': triageTier,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TriageReplyDto',
      'replyText': replyText,
      'suggestedOptions': suggestedOptions.toJson(),
      'stepCompleted': stepCompleted,
      'redFlagTriggered': redFlagTriggered,
      'triggerSymptoms': triggerSymptoms.toJson(),
      'triageTier': triageTier,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TriageReplyDtoImpl extends TriageReplyDto {
  _TriageReplyDtoImpl({
    required String replyText,
    required List<String> suggestedOptions,
    required bool stepCompleted,
    required bool redFlagTriggered,
    required List<String> triggerSymptoms,
    required String triageTier,
  }) : super._(
         replyText: replyText,
         suggestedOptions: suggestedOptions,
         stepCompleted: stepCompleted,
         redFlagTriggered: redFlagTriggered,
         triggerSymptoms: triggerSymptoms,
         triageTier: triageTier,
       );

  /// Returns a shallow copy of this [TriageReplyDto]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TriageReplyDto copyWith({
    String? replyText,
    List<String>? suggestedOptions,
    bool? stepCompleted,
    bool? redFlagTriggered,
    List<String>? triggerSymptoms,
    String? triageTier,
  }) {
    return TriageReplyDto(
      replyText: replyText ?? this.replyText,
      suggestedOptions:
          suggestedOptions ?? this.suggestedOptions.map((e0) => e0).toList(),
      stepCompleted: stepCompleted ?? this.stepCompleted,
      redFlagTriggered: redFlagTriggered ?? this.redFlagTriggered,
      triggerSymptoms:
          triggerSymptoms ?? this.triggerSymptoms.map((e0) => e0).toList(),
      triageTier: triageTier ?? this.triageTier,
    );
  }
}
