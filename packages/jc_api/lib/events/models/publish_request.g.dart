// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publish_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublishRequest _$PublishRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(json, disallowNullValues: const ['notify']);
  return PublishRequest(
    notify: PublishRequest._presentValue(json, 'notify') == null
        ? true
        : PublishRequest._read_notify(
            PublishRequest._presentValue(json, 'notify') as Object,
          ),
    publishAt: PublishRequest._read_publishAt(json['publish_at']),
    additionalProperties:
        PublishRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : PublishRequest._readExtras(
            PublishRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PublishRequestToJson(PublishRequest instance) =>
    <String, dynamic>{
      'notify': ?PublishRequest._write_notify(instance.notify),
      'publish_at': ?PublishRequest._write_publishAt(instance.publishAt),
    };
