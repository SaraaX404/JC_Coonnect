// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'speaker_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SpeakerInputRequest _$SpeakerInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['full_name'],
    disallowNullValues: const [
      'full_name',
      'title',
      'organisation',
      'is_saved',
    ],
  );
  return SpeakerInputRequest(
    fullName: json['full_name'] as String,
    title: json['title'] as String?,
    organisation: json['organisation'] as String?,
    email: !json.containsKey('email')
        ? null
        : SpeakerInputRequest._read_email(json['email']),
    isSaved: SpeakerInputRequest._presentValue(json, 'is_saved') == null
        ? true
        : SpeakerInputRequest._read_isSaved(
            SpeakerInputRequest._presentValue(json, 'is_saved') as Object,
          ),
    additionalProperties:
        SpeakerInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : SpeakerInputRequest._readExtras(
            SpeakerInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SpeakerInputRequestToJson(
  SpeakerInputRequest instance,
) => <String, dynamic>{
  'full_name': instance.fullName,
  'title': ?instance.title,
  'organisation': ?instance.organisation,
  if (instance.email case final $value?)
    'email': SpeakerInputRequest._write_email($value),
  'is_saved': ?SpeakerInputRequest._write_isSaved(instance.isSaved),
};
