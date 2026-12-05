// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_subjects_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MySubjectsInputRequest _$MySubjectsInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['subject_ids'],
    disallowNullValues: const ['subject_ids'],
  );
  return MySubjectsInputRequest(
    subjectIds: (json['subject_ids'] as List<dynamic>)
        .map((e) => e as String)
        .toList(),
    additionalProperties:
        MySubjectsInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : MySubjectsInputRequest._readExtras(
            MySubjectsInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MySubjectsInputRequestToJson(
  MySubjectsInputRequest instance,
) => <String, dynamic>{'subject_ids': instance.subjectIds};
