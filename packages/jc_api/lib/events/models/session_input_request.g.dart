// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionInputRequest _$SessionInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['title', 'starts_at', 'ends_at'],
    disallowNullValues: const ['title', 'description', 'starts_at', 'ends_at'],
  );
  return SessionInputRequest(
    title: json['title'] as String,
    description: json['description'] as String?,
    startsAt: SessionInputRequest._read_startsAt(json['starts_at']),
    endsAt: SessionInputRequest._read_endsAt(json['ends_at']),
    locationId: json['location_id'] as String?,
    speakerId: json['speaker_id'] as String?,
    speakerMemberId: json['speaker_member_id'] as String?,
    additionalProperties:
        SessionInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : SessionInputRequest._readExtras(
            SessionInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SessionInputRequestToJson(
  SessionInputRequest instance,
) => <String, dynamic>{
  'title': instance.title,
  'description': ?instance.description,
  'starts_at': ?SessionInputRequest._write_startsAt(instance.startsAt),
  'ends_at': ?SessionInputRequest._write_endsAt(instance.endsAt),
  'location_id': ?instance.locationId,
  'speaker_id': ?instance.speakerId,
  'speaker_member_id': ?instance.speakerMemberId,
};
