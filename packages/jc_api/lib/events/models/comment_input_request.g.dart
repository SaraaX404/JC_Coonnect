// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CommentInputRequest _$CommentInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['body'],
    disallowNullValues: const ['body'],
  );
  return CommentInputRequest(
    body: json['body'] as String,
    parentId: json['parent_id'] as String?,
    additionalProperties:
        CommentInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : CommentInputRequest._readExtras(
            CommentInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CommentInputRequestToJson(
  CommentInputRequest instance,
) => <String, dynamic>{'body': instance.body, 'parent_id': ?instance.parentId};
