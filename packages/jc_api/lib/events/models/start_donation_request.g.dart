// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'start_donation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StartDonationRequest _$StartDonationRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['amount_minor', 'idempotency_key'],
    disallowNullValues: const [
      'amount_minor',
      'message',
      'is_anonymous',
      'idempotency_key',
    ],
  );
  return StartDonationRequest(
    amountMinor: StartDonationRequest._read_amountMinor(json['amount_minor']),
    message: json['message'] as String?,
    isAnonymous:
        StartDonationRequest._presentValue(json, 'is_anonymous') == null
        ? false
        : StartDonationRequest._read_isAnonymous(
            StartDonationRequest._presentValue(json, 'is_anonymous') as Object,
          ),
    idempotencyKey: json['idempotency_key'] as String,
    additionalProperties:
        StartDonationRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : StartDonationRequest._readExtras(
            StartDonationRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$StartDonationRequestToJson(
  StartDonationRequest instance,
) => <String, dynamic>{
  'amount_minor': ?StartDonationRequest._write_amountMinor(
    instance.amountMinor,
  ),
  'message': ?instance.message,
  'is_anonymous': ?StartDonationRequest._write_isAnonymous(
    instance.isAnonymous,
  ),
  'idempotency_key': instance.idempotencyKey,
};
