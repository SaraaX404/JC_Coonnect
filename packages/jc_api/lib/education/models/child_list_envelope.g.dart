// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_list_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChildListEnvelope _$ChildListEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return ChildListEnvelope(
    data: (json['data'] as List<dynamic>)
        .map((e) => Child.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        ChildListEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : ChildListEnvelope._readExtras(
            ChildListEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ChildListEnvelopeToJson(ChildListEnvelope instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'error': ?instance.error,
      'meta': ?instance.meta,
    };
