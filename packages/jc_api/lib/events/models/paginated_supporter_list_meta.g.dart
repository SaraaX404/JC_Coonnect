// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_supporter_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSupporterListMeta _$PaginatedSupporterListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedSupporterListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedSupporterListMeta._read_counts(json['counts']),
    total: PaginatedSupporterListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedSupporterListMeta._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedSupporterListMeta._readExtras(
            PaginatedSupporterListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedSupporterListMetaToJson(
  PaginatedSupporterListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedSupporterListMeta._write_counts(instance.counts),
  'total': ?PaginatedSupporterListMeta._write_total(instance.total),
};
