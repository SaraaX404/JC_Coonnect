// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_location_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedLocationInputRequest _$PatchedLocationInputRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['name', 'address', 'is_saved']);
  return PatchedLocationInputRequest(
    name: json['name'] as String?,
    address: json['address'] as String?,
    capacity: PatchedLocationInputRequest._read_capacity(json['capacity']),
    isSaved: PatchedLocationInputRequest._presentValue(json, 'is_saved') == null
        ? true
        : PatchedLocationInputRequest._read_isSaved(
            PatchedLocationInputRequest._presentValue(json, 'is_saved')
                as Object,
          ),
    additionalProperties:
        PatchedLocationInputRequest._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PatchedLocationInputRequest._readExtras(
            PatchedLocationInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedLocationInputRequestToJson(
  PatchedLocationInputRequest instance,
) => <String, dynamic>{
  'name': ?instance.name,
  'address': ?instance.address,
  'capacity': ?PatchedLocationInputRequest._write_capacity(instance.capacity),
  'is_saved': ?PatchedLocationInputRequest._write_isSaved(instance.isSaved),
};
