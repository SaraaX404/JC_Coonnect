// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationEnvelope _$LocationEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return LocationEnvelope(
    data: Location.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        LocationEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : LocationEnvelope._readExtras(
            LocationEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$LocationEnvelopeToJson(LocationEnvelope instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'error': ?instance.error,
      'meta': ?instance.meta,
    };
