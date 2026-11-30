// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'patched_media_update_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PatchedMediaUpdateRequest _$PatchedMediaUpdateRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['caption', 'sort_order']);
  return PatchedMediaUpdateRequest(
    caption: json['caption'] as String?,
    sortOrder: PatchedMediaUpdateRequest._read_sortOrder(json['sort_order']),
    additionalProperties:
        PatchedMediaUpdateRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : PatchedMediaUpdateRequest._readExtras(
            PatchedMediaUpdateRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PatchedMediaUpdateRequestToJson(
  PatchedMediaUpdateRequest instance,
) => <String, dynamic>{
  'caption': ?instance.caption,
  'sort_order': ?PatchedMediaUpdateRequest._write_sortOrder(instance.sortOrder),
};
