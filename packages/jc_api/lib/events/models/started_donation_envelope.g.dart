// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'started_donation_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartedDonationEnvelope _$StartedDonationEnvelopeFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return StartedDonationEnvelope(
    data: StartedDonation.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        StartedDonationEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : StartedDonationEnvelope._readExtras(
            StartedDonationEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$StartedDonationEnvelopeToJson(
  StartedDonationEnvelope instance,
) => <String, dynamic>{
  'data': instance.data.toJson(),
  'error': ?instance.error,
  'meta': ?instance.meta,
};
