// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_event_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedEventListMeta _$PaginatedEventListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedEventListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedEventListMeta._read_counts(json['counts']),
    total: PaginatedEventListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedEventListMeta._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedEventListMeta._readExtras(
            PaginatedEventListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedEventListMetaToJson(
  PaginatedEventListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedEventListMeta._write_counts(instance.counts),
  'total': ?PaginatedEventListMeta._write_total(instance.total),
};
