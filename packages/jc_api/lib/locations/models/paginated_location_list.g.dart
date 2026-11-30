// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_location_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedLocationList _$PaginatedLocationListFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['data', 'error', 'meta'],
    disallowNullValues: const ['data', 'meta'],
  );
  return PaginatedLocationList(
    data: (json['data'] as List<dynamic>)
        .map((e) => Location.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'] == null
        ? null
        : PaginatedLocationListError.fromJson(
            json['error'] as Map<String, dynamic>,
          ),
    meta: PaginatedLocationListMeta.fromJson(
      json['meta'] as Map<String, dynamic>,
    ),
    additionalProperties:
        PaginatedLocationList._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedLocationList._readExtras(
            PaginatedLocationList._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedLocationListToJson(
  PaginatedLocationList instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'error': instance.error?.toJson(),
  'meta': instance.meta.toJson(),
};
