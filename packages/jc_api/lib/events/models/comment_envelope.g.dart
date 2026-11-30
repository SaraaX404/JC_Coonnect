// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommentEnvelope _$CommentEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return CommentEnvelope(
    data: Comment.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        CommentEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : CommentEnvelope._readExtras(
            CommentEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CommentEnvelopeToJson(CommentEnvelope instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'error': ?instance.error,
      'meta': ?instance.meta,
    };
