// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reach_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReachEnvelope _$ReachEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return ReachEnvelope(
    data: Reach.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        ReachEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : ReachEnvelope._readExtras(
            ReachEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ReachEnvelopeToJson(ReachEnvelope instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'error': ?instance.error,
      'meta': ?instance.meta,
    };
