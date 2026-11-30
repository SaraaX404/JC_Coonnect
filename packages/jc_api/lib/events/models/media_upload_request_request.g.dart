// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_upload_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MediaUploadRequestRequest _$MediaUploadRequestRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['file_name', 'content_type', 'size_bytes'],
    disallowNullValues: const ['file_name', 'content_type', 'size_bytes'],
  );
  return MediaUploadRequestRequest(
    fileName: json['file_name'] as String,
    contentType: json['content_type'] as String,
    sizeBytes: MediaUploadRequestRequest._read_sizeBytes(json['size_bytes']),
    additionalProperties:
        MediaUploadRequestRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : MediaUploadRequestRequest._readExtras(
            MediaUploadRequestRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MediaUploadRequestRequestToJson(
  MediaUploadRequestRequest instance,
) => <String, dynamic>{
  'file_name': instance.fileName,
  'content_type': instance.contentType,
  'size_bytes': ?MediaUploadRequestRequest._write_sizeBytes(instance.sizeBytes),
};
