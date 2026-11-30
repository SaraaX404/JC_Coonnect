// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation_envelope.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DonationEnvelope _$DonationEnvelopeFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data'],
    disallowNullValues: const ['data'],
  );
  return DonationEnvelope(
    data: Donation.fromJson(json['data'] as Map<String, dynamic>),
    error: json['error'],
    meta: json['meta'],
    additionalProperties:
        DonationEnvelope._extras(json, 'additionalProperties') == null
        ? const {}
        : DonationEnvelope._readExtras(
            DonationEnvelope._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$DonationEnvelopeToJson(DonationEnvelope instance) =>
    <String, dynamic>{
      'data': instance.data.toJson(),
      'error': ?instance.error,
      'meta': ?instance.meta,
    };
