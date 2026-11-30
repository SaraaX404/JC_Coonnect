// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'participant_person.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ParticipantPerson _$ParticipantPersonFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'first_name',
      'last_name',
      'member_type',
      'avatar_url',
    ],
    disallowNullValues: const ['id', 'first_name', 'last_name', 'member_type'],
  );
  return ParticipantPerson(
    id: json['id'] as String,
    firstName: json['first_name'] as String,
    lastName: json['last_name'] as String,
    memberType: json['member_type'] as String,
    avatarUrl: json['avatar_url'] as String?,
    additionalProperties:
        ParticipantPerson._extras(json, 'additionalProperties') == null
        ? const {}
        : ParticipantPerson._readExtras(
            ParticipantPerson._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ParticipantPersonToJson(ParticipantPerson instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'member_type': instance.memberType,
      'avatar_url': instance.avatarUrl,
    };
