// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_supporter_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSupporterList _$PaginatedSupporterListFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['data', 'error', 'meta'],
    disallowNullValues: const ['data', 'meta'],
  );
  return PaginatedSupporterList(
    data: (json['data'] as List<dynamic>)
        .map((e) => Supporter.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'] == null
        ? null
        : PaginatedSupporterListError.fromJson(
            json['error'] as Map<String, dynamic>,
          ),
    meta: PaginatedSupporterListMeta.fromJson(
      json['meta'] as Map<String, dynamic>,
    ),
    additionalProperties:
        PaginatedSupporterList._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedSupporterList._readExtras(
            PaginatedSupporterList._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedSupporterListToJson(
  PaginatedSupporterList instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'error': instance.error?.toJson(),
  'meta': instance.meta.toJson(),
};
