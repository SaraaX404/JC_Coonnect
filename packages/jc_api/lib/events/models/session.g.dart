// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Session _$SessionFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'title',
      'description',
      'starts_at',
      'ends_at',
      'location',
      'speaker',
      'speaker_member',
      'sort_order',
    ],
    disallowNullValues: const [
      'id',
      'title',
      'description',
      'starts_at',
      'ends_at',
      'sort_order',
    ],
  );
  return Session(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    startsAt: Session._read_startsAt(json['starts_at']),
    endsAt: Session._read_endsAt(json['ends_at']),
    location: json['location'] == null
        ? null
        : LocationRef.fromJson(json['location'] as Map<String, dynamic>),
    speaker: json['speaker'] == null
        ? null
        : SpeakerRef.fromJson(json['speaker'] as Map<String, dynamic>),
    speakerMember: json['speaker_member'] == null
        ? null
        : MemberRef.fromJson(json['speaker_member'] as Map<String, dynamic>),
    sortOrder: Session._read_sortOrder(json['sort_order']),
    additionalProperties: Session._extras(json, 'additionalProperties') == null
        ? const {}
        : Session._readExtras(Session._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$SessionToJson(Session instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'starts_at': ?Session._write_startsAt(instance.startsAt),
  'ends_at': ?Session._write_endsAt(instance.endsAt),
  'location': instance.location?.toJson(),
  'speaker': instance.speaker?.toJson(),
  'speaker_member': instance.speakerMember?.toJson(),
  'sort_order': ?Session._write_sortOrder(instance.sortOrder),
};
