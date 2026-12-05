// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'my_education_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MyEducationEnvelope _$MyEducationEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return MyEducationEnvelope(
    data: MyEducation.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        MyEducationEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : MyEducationEnvelope._readExtras(
            MyEducationEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$MyEducationEnvelopeToJson(
  MyEducationEnvelope instance,
) => <String, dynamic>{
  'data': instance.data.toJson(),
  'error': ?instance.error,
  'meta': ?instance.meta,
};
