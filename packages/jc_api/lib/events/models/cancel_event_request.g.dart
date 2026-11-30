// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancel_event_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CancelEventRequest _$CancelEventRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['reason'],
    disallowNullValues: const ['reason', 'message'],
  );
  return CancelEventRequest(
    reason: json['reason'] as String,
    message: json['message'] as String?,
    additionalProperties:
        CancelEventRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : CancelEventRequest._readExtras(
            CancelEventRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$CancelEventRequestToJson(CancelEventRequest instance) =>
    <String, dynamic>{'reason': instance.reason, 'message': ?instance.message};
