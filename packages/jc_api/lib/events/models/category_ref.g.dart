// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CategoryRef _$CategoryRefFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'name', 'category_group'],
    disallowNullValues: const ['id', 'name', 'category_group'],
  );
  return CategoryRef(
    id: json['id'] as String,
    name: json['name'] as String,
    categoryGroup: json['category_group'] as String,
    additionalProperties:
        CategoryRef._extras(json, 'additionalProperties') == null
        ? const {}
        : CategoryRef._readExtras(
            CategoryRef._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CategoryRefToJson(CategoryRef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'category_group': instance.categoryGroup,
    };
