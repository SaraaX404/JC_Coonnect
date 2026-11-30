// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Participant _$ParticipantFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'first_name',
      'last_name',
      'member_type',
      'avatar_url',
      'responded_at',
    ],
    disallowNullValues: const [
      'id',
      'first_name',
      'last_name',
      'member_type',
      'responded_at',
    ],
  );
  return Participant(
    id: json['id'] as String,
    firstName: json['first_name'] as String,
    lastName: json['last_name'] as String,
    memberType: json['member_type'] as String,
    avatarUrl: json['avatar_url'] as String?,
    respondedAt: Participant._read_respondedAt(json['responded_at']),
    additionalProperties:
        Participant._extras(json, 'additionalProperties') == null
        ? const {}
        : Participant._readExtras(
            Participant._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ParticipantToJson(Participant instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'member_type': instance.memberType,
      'avatar_url': instance.avatarUrl,
      'responded_at': ?Participant._write_respondedAt(instance.respondedAt),
    };
