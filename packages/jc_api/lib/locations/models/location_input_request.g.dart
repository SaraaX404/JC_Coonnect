// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LocationInputRequest _$LocationInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['name'],
    disallowNullValues: const ['name', 'address', 'is_saved'],
  );
  return LocationInputRequest(
    name: json['name'] as String,
    address: json['address'] as String?,
    capacity: LocationInputRequest._read_capacity(json['capacity']),
    isSaved: LocationInputRequest._presentValue(json, 'is_saved') == null
        ? true
        : LocationInputRequest._read_isSaved(
            LocationInputRequest._presentValue(json, 'is_saved') as Object,
          ),
    additionalProperties:
        LocationInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : LocationInputRequest._readExtras(
            LocationInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$LocationInputRequestToJson(
  LocationInputRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'address': ?instance.address,
  'capacity': ?LocationInputRequest._write_capacity(instance.capacity),
  'is_saved': ?LocationInputRequest._write_isSaved(instance.isSaved),
};
