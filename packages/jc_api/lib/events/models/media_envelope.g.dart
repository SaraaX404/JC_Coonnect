// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaEnvelope _$MediaEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return MediaEnvelope(
    data: Media.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        MediaEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : MediaEnvelope._readExtras(
            MediaEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MediaEnvelopeToJson(MediaEnvelope instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'error': ?instance.error,
      'meta': ?instance.meta,
    };
