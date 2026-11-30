// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_comment_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedCommentList _$PaginatedCommentListFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data', 'error', 'meta'],
    disallowNullValues: const ['data', 'meta'],
  );
  return PaginatedCommentList(
    data: (json['data'] as List<dynamic>)
        .map((e) => Comment.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'] == null
        ? null
        : PaginatedCommentListError.fromJson(
            json['error'] as Map<String, dynamic>,
          ),
    meta: PaginatedCommentListMeta.fromJson(
      json['meta'] as Map<String, dynamic>,
    ),
    additionalProperties:
        PaginatedCommentList._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedCommentList._readExtras(
            PaginatedCommentList._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedCommentListToJson(
  PaginatedCommentList instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'error': instance.error?.toJson(),
  'meta': instance.meta.toJson(),
};
