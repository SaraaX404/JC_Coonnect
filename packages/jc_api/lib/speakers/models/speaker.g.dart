// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speaker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Speaker _$SpeakerFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'full_name',
      'title',
      'organisation',
      'email',
      'is_saved',
      'event_count',
    ],
    disallowNullValues: const [
      'id',
      'full_name',
      'title',
      'organisation',
      'email',
      'is_saved',
      'event_count',
    ],
  );
  return Speaker(
    id: json['id'] as String,
    fullName: json['full_name'] as String,
    title: json['title'] as String,
    organisation: json['organisation'] as String,
    email: json['email'] as String,
    isSaved: json['is_saved'] as bool,
    eventCount: Speaker._read_eventCount(json['event_count']),
    additionalProperties: Speaker._extras(json, 'additionalProperties') == null
        ? const {}
        : Speaker._readExtras(Speaker._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$SpeakerToJson(Speaker instance) => <String, dynamic>{
  'id': instance.id,
  'full_name': instance.fullName,
  'title': instance.title,
  'organisation': instance.organisation,
  'email': instance.email,
  'is_saved': instance.isSaved,
  'event_count': ?Speaker._write_eventCount(instance.eventCount),
};
