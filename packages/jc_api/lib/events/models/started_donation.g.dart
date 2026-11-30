// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'started_donation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartedDonation _$StartedDonationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['donation', 'client_secret', 'publishable_key'],
    disallowNullValues: const ['donation', 'client_secret', 'publishable_key'],
  );
  return StartedDonation(
    donation: Donation.fromJson(json['donation'] as Map<String, dynamic>),
    clientSecret: json['client_secret'] as String,
    publishableKey: json['publishable_key'] as String,
    additionalProperties:
        StartedDonation._extras(json, 'additionalProperties') == null
        ? const {}
        : StartedDonation._readExtras(
            StartedDonation._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$StartedDonationToJson(StartedDonation instance) =>
    <String, dynamic>{
      'donation': instance.donation.toJson(),
      'client_secret': instance.clientSecret,
      'publishable_key': instance.publishableKey,
    };
