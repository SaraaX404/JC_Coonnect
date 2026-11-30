// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_comment_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedCommentListMeta _$PaginatedCommentListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedCommentListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedCommentListMeta._read_counts(json['counts']),
    total: PaginatedCommentListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedCommentListMeta._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedCommentListMeta._readExtras(
            PaginatedCommentListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedCommentListMetaToJson(
  PaginatedCommentListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedCommentListMeta._write_counts(instance.counts),
  'total': ?PaginatedCommentListMeta._write_total(instance.total),
};
