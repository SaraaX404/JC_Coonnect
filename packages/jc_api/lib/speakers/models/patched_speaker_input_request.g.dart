// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_speaker_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedSpeakerInputRequest _$PatchedSpeakerInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    disallowNullValues: const [
      'full_name',
      'title',
      'organisation',
      'is_saved',
    ],
  );
  return PatchedSpeakerInputRequest(
    fullName: json['full_name'] as String?,
    title: json['title'] as String?,
    organisation: json['organisation'] as String?,
    email: !json.containsKey('email')
        ? null
        : PatchedSpeakerInputRequest._read_email(json['email']),
    isSaved: PatchedSpeakerInputRequest._presentValue(json, 'is_saved') == null
        ? true
        : PatchedSpeakerInputRequest._read_isSaved(
            PatchedSpeakerInputRequest._presentValue(json, 'is_saved')
                as Object,
          ),
    additionalProperties:
        PatchedSpeakerInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : PatchedSpeakerInputRequest._readExtras(
            PatchedSpeakerInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedSpeakerInputRequestToJson(
  PatchedSpeakerInputRequest instance,
) => <String, dynamic>{
  'full_name': ?instance.fullName,
  'title': ?instance.title,
  'organisation': ?instance.organisation,
  if (instance.email case final $value?)
    'email': PatchedSpeakerInputRequest._write_email($value),
  'is_saved': ?PatchedSpeakerInputRequest._write_isSaved(instance.isSaved),
};
