// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationRef _$LocationRefFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'name', 'address'],
    disallowNullValues: const ['id', 'name', 'address'],
  );
  return LocationRef(
    id: json['id'] as String,
    name: json['name'] as String,
    address: json['address'] as String,
    additionalProperties:
        LocationRef._extras(json, 'additionalProperties') == null
        ? const {}
        : LocationRef._readExtras(
            LocationRef._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$LocationRefToJson(LocationRef instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'address': instance.address,
    };
