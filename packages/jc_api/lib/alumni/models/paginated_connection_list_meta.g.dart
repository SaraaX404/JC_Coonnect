// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_connection_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedConnectionListMeta _$PaginatedConnectionListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedConnectionListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedConnectionListMeta._read_counts(json['counts']),
    total: PaginatedConnectionListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedConnectionListMeta._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedConnectionListMeta._readExtras(
            PaginatedConnectionListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedConnectionListMetaToJson(
  PaginatedConnectionListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedConnectionListMeta._write_counts(instance.counts),
  'total': ?PaginatedConnectionListMeta._write_total(instance.total),
};
