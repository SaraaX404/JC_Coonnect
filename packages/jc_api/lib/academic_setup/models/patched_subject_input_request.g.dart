// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_subject_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedSubjectInputRequest _$PatchedSubjectInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    disallowNullValues: const [
      'name',
      'code',
      'category',
      'description',
      'exam_board',
      'grade_ids',
    ],
  );
  return PatchedSubjectInputRequest(
    name: json['name'] as String?,
    code: json['code'] as String?,
    category: PatchedSubjectInputRequest._read_category(json['category']),
    description: json['description'] as String?,
    examBoard: json['exam_board'] as String?,
    gradeIds: (json['grade_ids'] as List<dynamic>?)
        ?.map((e) => e as String)
        .toList(),
    additionalProperties:
        PatchedSubjectInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : PatchedSubjectInputRequest._readExtras(
            PatchedSubjectInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedSubjectInputRequestToJson(
  PatchedSubjectInputRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'code': ?instance.code,
  'category': ?PatchedSubjectInputRequest._write_category(instance.category),
  'description': ?instance.description,
  'exam_board': ?instance.examBoard,
  'grade_ids': ?instance.gradeIds,
};
