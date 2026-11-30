// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audience.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Audience _$AudienceFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['grades', 'classes', 'houses', 'groups'],
    disallowNullValues: const ['grades', 'classes', 'houses', 'groups'],
  );
  return Audience(
    grades: (json['grades'] as List<dynamic>)
        .map((e) => Ref.fromJson(e as Map<String, dynamic>))
        .toList(),
    classes: (json['classes'] as List<dynamic>)
        .map((e) => Ref.fromJson(e as Map<String, dynamic>))
        .toList(),
    houses: (json['houses'] as List<dynamic>)
        .map((e) => Ref.fromJson(e as Map<String, dynamic>))
        .toList(),
    groups: (json['groups'] as List<dynamic>)
        .map((e) => Ref.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties: Audience._extras(json, 'additionalProperties') == null
        ? const {}
        : Audience._readExtras(Audience._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$AudienceToJson(Audience instance) => <String, dynamic>{
  'grades': instance.grades.map((e) => e.toJson()).toList(),
  'classes': instance.classes.map((e) => e.toJson()).toList(),
  'houses': instance.houses.map((e) => e.toJson()).toList(),
  'groups': instance.groups.map((e) => e.toJson()).toList(),
};
