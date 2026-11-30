// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'comment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Comment _$CommentFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'parent_id',
      'author',
      'body',
      'created_at',
      'like_count',
      'reply_count',
      'my_like',
      'is_mine',
    ],
    disallowNullValues: const [
      'id',
      'author',
      'body',
      'created_at',
      'like_count',
      'reply_count',
      'my_like',
      'is_mine',
    ],
  );
  return Comment(
    id: json['id'] as String,
    parentId: json['parent_id'] as String?,
    author: CommentAuthor.fromJson(json['author'] as Map<String, dynamic>),
    body: json['body'] as String,
    createdAt: Comment._read_createdAt(json['created_at']),
    likeCount: Comment._read_likeCount(json['like_count']),
    replyCount: Comment._read_replyCount(json['reply_count']),
    myLike: json['my_like'] as bool,
    isMine: json['is_mine'] as bool,
    additionalProperties: Comment._extras(json, 'additionalProperties') == null
        ? const {}
        : Comment._readExtras(Comment._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$CommentToJson(Comment instance) => <String, dynamic>{
  'id': instance.id,
  'parent_id': instance.parentId,
  'author': instance.author.toJson(),
  'body': instance.body,
  'created_at': ?Comment._write_createdAt(instance.createdAt),
  'like_count': ?Comment._write_likeCount(instance.likeCount),
  'reply_count': ?Comment._write_replyCount(instance.replyCount),
  'my_like': instance.myLike,
  'is_mine': instance.isMine,
};
