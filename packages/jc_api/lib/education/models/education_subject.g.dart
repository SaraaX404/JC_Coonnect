// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'education_subject.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EducationSubject _$EducationSubjectFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'name',
      'code',
      'category',
      'description',
      'exam_board',
      'grade_ids',
    ],
    disallowNullValues: const [
      'id',
      'name',
      'code',
      'category',
      'description',
      'exam_board',
      'grade_ids',
    ],
  );
  return EducationSubject(
    id: json['id'] as String,
    name: json['name'] as String,
    code: json['code'] as String,
    category: EducationSubject._read_category(json['category']),
    description: json['description'] as String,
    examBoard: json['exam_board'] as String,
    gradeIds: (json['grade_ids'] as List<dynamic>)
        .map((e) => e as String)
        .toList(),
    additionalProperties:
        EducationSubject._extras(json, 'additionalProperties') == null
        ? const {}
        : EducationSubject._readExtras(
            EducationSubject._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$EducationSubjectToJson(EducationSubject instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'category': ?EducationSubject._write_category(instance.category),
      'description': instance.description,
      'exam_board': instance.examBoard,
      'grade_ids': instance.gradeIds,
    };
