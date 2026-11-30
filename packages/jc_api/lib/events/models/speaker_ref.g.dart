// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speaker_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeakerRef _$SpeakerRefFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'full_name', 'title', 'organisation'],
    disallowNullValues: const ['id', 'full_name', 'title', 'organisation'],
  );
  return SpeakerRef(
    id: json['id'] as String,
    fullName: json['full_name'] as String,
    title: json['title'] as String,
    organisation: json['organisation'] as String,
    additionalProperties:
        SpeakerRef._extras(json, 'additionalProperties') == null
        ? const {}
        : SpeakerRef._readExtras(
            SpeakerRef._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SpeakerRefToJson(SpeakerRef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'full_name': instance.fullName,
      'title': instance.title,
      'organisation': instance.organisation,
    };
