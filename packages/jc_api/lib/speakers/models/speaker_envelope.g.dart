// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speaker_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeakerEnvelope _$SpeakerEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return SpeakerEnvelope(
    data: Speaker.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        SpeakerEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : SpeakerEnvelope._readExtras(
            SpeakerEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SpeakerEnvelopeToJson(SpeakerEnvelope instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'error': ?instance.error,
      'meta': ?instance.meta,
    };
