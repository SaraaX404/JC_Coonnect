// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Child _$ChildFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'name', 'grade'],
    disallowNullValues: const ['id', 'name'],
  );
  return Child(
    id: json['id'] as String,
    name: json['name'] as String,
    grade: json['grade'] as String?,
    additionalProperties: Child._extras(json, 'additionalProperties') == null
        ? const {}
        : Child._readExtras(Child._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$ChildToJson(Child instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'grade': instance.grade,
};
