// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_event_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedEventList _$PaginatedEventListFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data', 'error', 'meta'],
    disallowNullValues: const ['data', 'meta'],
  );
  return PaginatedEventList(
    data: (json['data'] as List<dynamic>)
        .map((e) => Event.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'] == null
        ? null
        : PaginatedEventListError.fromJson(
            json['error'] as Map<String, dynamic>,
          ),
    meta: PaginatedEventListMeta.fromJson(json['meta'] as Map<String, dynamic>),
    additionalProperties:
        PaginatedEventList._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedEventList._readExtras(
            PaginatedEventList._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedEventListToJson(PaginatedEventList instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'error': instance.error?.toJson(),
      'meta': instance.meta.toJson(),
    };
