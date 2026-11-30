// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_detail_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventDetailEnvelope _$EventDetailEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return EventDetailEnvelope(
    data: EventDetail.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        EventDetailEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : EventDetailEnvelope._readExtras(
            EventDetailEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$EventDetailEnvelopeToJson(
  EventDetailEnvelope instance,
) => <String, dynamic>{
  'data': instance.data.toJson(),
  'error': ?instance.error,
  'meta': ?instance.meta,
};
