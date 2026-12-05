// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'subject.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Subject _$SubjectFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'name',
      'code',
      'category',
      'description',
      'exam_board',
      'grades',
      'archived_at',
    ],
    disallowNullValues: const [
      'id',
      'name',
      'code',
      'category',
      'description',
      'exam_board',
      'grades',
    ],
  );
  return Subject(
    id: json['id'] as String,
    name: json['name'] as String,
    code: json['code'] as String,
    category: Subject._read_category(json['category']),
    description: json['description'] as String,
    examBoard: json['exam_board'] as String,
    grades: (json['grades'] as List<dynamic>)
        .map((e) => Ref.fromJson(e as Map<String, dynamic>))
        .toList(),
    archivedAt: Subject._read_archivedAt(json['archived_at']),
    additionalProperties: Subject._extras(json, 'additionalProperties') == null
        ? const {}
        : Subject._readExtras(Subject._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$SubjectToJson(Subject instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'code': instance.code,
  'category': ?Subject._write_category(instance.category),
  'description': instance.description,
  'exam_board': instance.examBoard,
  'grades': instance.grades.map((e) => e.toJson()).toList(),
  'archived_at': Subject._write_archivedAt(instance.archivedAt),
};
