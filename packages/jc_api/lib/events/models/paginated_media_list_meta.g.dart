// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_media_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedMediaListMeta _$PaginatedMediaListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedMediaListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedMediaListMeta._read_counts(json['counts']),
    total: PaginatedMediaListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedMediaListMeta._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedMediaListMeta._readExtras(
            PaginatedMediaListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedMediaListMetaToJson(
  PaginatedMediaListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedMediaListMeta._write_counts(instance.counts),
  'total': ?PaginatedMediaListMeta._write_total(instance.total),
};
