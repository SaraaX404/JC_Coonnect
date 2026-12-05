// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'education_grade.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EducationGrade _$EducationGradeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'name', 'code', 'level'],
    disallowNullValues: const ['id', 'name', 'code', 'level'],
  );
  return EducationGrade(
    id: json['id'] as String,
    name: json['name'] as String,
    code: json['code'] as String,
    level: EducationGrade._read_level(json['level']),
    additionalProperties:
        EducationGrade._extras(json, 'additionalProperties') == null
        ? const {}
        : EducationGrade._readExtras(
            EducationGrade._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$EducationGradeToJson(EducationGrade instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'code': instance.code,
      'level': ?EducationGrade._write_level(instance.level),
    };
