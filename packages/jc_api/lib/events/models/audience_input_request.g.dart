// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audience_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AudienceInputRequest _$AudienceInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    disallowNullValues: const [
      'grade_ids',
      'class_ids',
      'house_ids',
      'group_ids',
    ],
  );
  return AudienceInputRequest(
    gradeIds: (json['grade_ids'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    classIds: (json['class_ids'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    houseIds: (json['house_ids'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    groupIds: (json['group_ids'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    additionalProperties:
        AudienceInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : AudienceInputRequest._readExtras(
            AudienceInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$AudienceInputRequestToJson(
  AudienceInputRequest instance,
) => <String, dynamic>{
  'grade_ids': ?instance.gradeIds,
  'class_ids': ?instance.classIds,
  'house_ids': ?instance.houseIds,
  'group_ids': ?instance.groupIds,
};
