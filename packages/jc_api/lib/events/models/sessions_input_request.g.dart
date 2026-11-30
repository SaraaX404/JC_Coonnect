// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SessionsInputRequest _$SessionsInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['sessions'],
    disallowNullValues: const ['sessions'],
  );
  return SessionsInputRequest(
    sessions: (json['sessions'] as List<dynamic>)
        .map((e) => SessionInputRequest.fromJson(e as Map<String, dynamic>))
        .toList(),
    additionalProperties:
        SessionsInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : SessionsInputRequest._readExtras(
            SessionsInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SessionsInputRequestToJson(
  SessionsInputRequest instance,
) => <String, dynamic>{
  'sessions': instance.sessions.map((e) => e.toJson()).toList(),
};
