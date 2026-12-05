// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_education.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyEducation _$MyEducationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'student',
      'grade',
      'grades',
      'terms',
      'subjects',
      'selected_subject_ids',
    ],
    disallowNullValues: const [
      'student',
      'grades',
      'terms',
      'subjects',
      'selected_subject_ids',
    ],
  );
  return MyEducation(
    student: Ref.fromJson(json['student'] as Map<String, dynamic>),
    grade: json['grade'] == null
        ? null
        : EducationGrade.fromJson(json['grade'] as Map<String, dynamic>),
    grades: (json['grades'] as List<dynamic>)
        .map((e) => EducationGrade.fromJson(e as Map<String, dynamic>))
        .toList(),
    terms: (json['terms'] as List<dynamic>)
        .map((e) => Term.fromJson(e as Map<String, dynamic>))
        .toList(),
    subjects: (json['subjects'] as List<dynamic>)
        .map((e) => EducationSubject.fromJson(e as Map<String, dynamic>))
        .toList(),
    selectedSubjectIds: (json['selected_subject_ids'] as List<dynamic>)
        .map((e) => e as String)
        .toList(),
    additionalProperties:
        MyEducation._extras(json, 'additionalProperties') == null
        ? const {}
        : MyEducation._readExtras(
            MyEducation._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MyEducationToJson(MyEducation instance) =>
    <String, dynamic>{
      'student': instance.student.toJson(),
      'grade': instance.grade?.toJson(),
      'grades': instance.grades.map((e) => e.toJson()).toList(),
      'terms': instance.terms.map((e) => e.toJson()).toList(),
      'subjects': instance.subjects.map((e) => e.toJson()).toList(),
      'selected_subject_ids': instance.selectedSubjectIds,
    };
