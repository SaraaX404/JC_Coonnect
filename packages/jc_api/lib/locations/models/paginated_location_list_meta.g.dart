// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_location_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedLocationListMeta _$PaginatedLocationListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedLocationListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedLocationListMeta._read_counts(json['counts']),
    total: PaginatedLocationListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedLocationListMeta._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedLocationListMeta._readExtras(
            PaginatedLocationListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedLocationListMetaToJson(
  PaginatedLocationListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedLocationListMeta._write_counts(instance.counts),
  'total': ?PaginatedLocationListMeta._write_total(instance.total),
};
