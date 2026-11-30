// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Media _$MediaFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'kind',
      'content_type',
      'size_bytes',
      'caption',
      'sort_order',
      'url',
      'uploaded_by',
      'created_at',
      'archived_at',
    ],
    disallowNullValues: const [
      'id',
      'kind',
      'content_type',
      'size_bytes',
      'caption',
      'sort_order',
      'url',
      'created_at',
    ],
  );
  return Media(
    id: json['id'] as String,
    kind: Media._read_kind(json['kind']),
    contentType: json['content_type'] as String,
    sizeBytes: Media._read_sizeBytes(json['size_bytes']),
    caption: json['caption'] as String,
    sortOrder: Media._read_sortOrder(json['sort_order']),
    url: json['url'] as String,
    uploadedBy: json['uploaded_by'] == null
        ? null
        : MemberRef.fromJson(json['uploaded_by'] as Map<String, dynamic>),
    createdAt: Media._read_createdAt(json['created_at']),
    archivedAt: Media._read_archivedAt(json['archived_at']),
    additionalProperties: Media._extras(json, 'additionalProperties') == null
        ? const {}
        : Media._readExtras(Media._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$MediaToJson(Media instance) => <String, dynamic>{
  'id': instance.id,
  'kind': ?Media._write_kind(instance.kind),
  'content_type': instance.contentType,
  'size_bytes': ?Media._write_sizeBytes(instance.sizeBytes),
  'caption': instance.caption,
  'sort_order': ?Media._write_sortOrder(instance.sortOrder),
  'url': instance.url,
  'uploaded_by': instance.uploadedBy?.toJson(),
  'created_at': ?Media._write_createdAt(instance.createdAt),
  'archived_at': Media._write_archivedAt(instance.archivedAt),
};
