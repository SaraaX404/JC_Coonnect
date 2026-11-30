// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Location _$LocationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'name', 'address', 'capacity', 'is_saved'],
    disallowNullValues: const ['id', 'name', 'address', 'is_saved'],
  );
  return Location(
    id: json['id'] as String,
    name: json['name'] as String,
    address: json['address'] as String,
    capacity: Location._read_capacity(json['capacity']),
    isSaved: json['is_saved'] as bool,
    additionalProperties: Location._extras(json, 'additionalProperties') == null
        ? const {}
        : Location._readExtras(Location._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$LocationToJson(Location instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'address': instance.address,
  'capacity': Location._write_capacity(instance.capacity),
  'is_saved': instance.isSaved,
};
