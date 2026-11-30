// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_media_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedMediaList _$PaginatedMediaListFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data', 'error', 'meta'],
    disallowNullValues: const ['data', 'meta'],
  );
  return PaginatedMediaList(
    data: (json['data'] as List<dynamic>)
        .map((e) => Media.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'] == null
        ? null
        : PaginatedMediaListError.fromJson(
            json['error'] as Map<String, dynamic>,
          ),
    meta: PaginatedMediaListMeta.fromJson(json['meta'] as Map<String, dynamic>),
    additionalProperties:
        PaginatedMediaList._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedMediaList._readExtras(
            PaginatedMediaList._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedMediaListToJson(PaginatedMediaList instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'error': instance.error?.toJson(),
      'meta': instance.meta.toJson(),
    };
