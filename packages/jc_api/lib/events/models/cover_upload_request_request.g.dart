// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cover_upload_request_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoverUploadRequestRequest _$CoverUploadRequestRequestFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['file_name', 'content_type', 'size_bytes'],
    disallowNullValues: const ['file_name', 'content_type', 'size_bytes'],
  );
  return CoverUploadRequestRequest(
    fileName: json['file_name'] as String,
    contentType: json['content_type'] as String,
    sizeBytes: CoverUploadRequestRequest._read_sizeBytes(json['size_bytes']),
    additionalProperties:
        CoverUploadRequestRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : CoverUploadRequestRequest._readExtras(
            CoverUploadRequestRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CoverUploadRequestRequestToJson(
  CoverUploadRequestRequest instance,
) => <String, dynamic>{
  'file_name': instance.fileName,
  'content_type': instance.contentType,
  'size_bytes': ?CoverUploadRequestRequest._write_sizeBytes(instance.sizeBytes),
};
