// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReactionInputRequest _$ReactionInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['kind'],
    disallowNullValues: const ['kind'],
  );
  return ReactionInputRequest(
    kind: ReactionInputRequest._read_kind(json['kind']),
    additionalProperties:
        ReactionInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : ReactionInputRequest._readExtras(
            ReactionInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ReactionInputRequestToJson(
  ReactionInputRequest instance,
) => <String, dynamic>{
  'kind': ?ReactionInputRequest._write_kind(instance.kind),
};
