// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_confirm_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaConfirmRequest _$MediaConfirmRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['file_key'],
    disallowNullValues: const ['file_key', 'caption'],
  );
  return MediaConfirmRequest(
    fileKey: json['file_key'] as String,
    caption: json['caption'] as String?,
    additionalProperties:
        MediaConfirmRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : MediaConfirmRequest._readExtras(
            MediaConfirmRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MediaConfirmRequestToJson(
  MediaConfirmRequest instance,
) => <String, dynamic>{
  'file_key': instance.fileKey,
  'caption': ?instance.caption,
};
