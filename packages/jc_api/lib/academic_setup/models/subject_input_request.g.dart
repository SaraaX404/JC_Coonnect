// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SubjectInputRequest _$SubjectInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['name'],
    disallowNullValues: const [
      'name',
      'code',
      'category',
      'description',
      'exam_board',
      'grade_ids',
    ],
  );
  return SubjectInputRequest(
    name: json['name'] as String,
    code: json['code'] as String?,
    category: SubjectInputRequest._read_category(json['category']),
    description: json['description'] as String?,
    examBoard: json['exam_board'] as String?,
    gradeIds: (json['grade_ids'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    additionalProperties:
        SubjectInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : SubjectInputRequest._readExtras(
            SubjectInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SubjectInputRequestToJson(
  SubjectInputRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'code': ?instance.code,
  'category': ?SubjectInputRequest._write_category(instance.category),
  'description': ?instance.description,
  'exam_board': ?instance.examBoard,
  'grade_ids': ?instance.gradeIds,
};
