// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'donation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Donation _$DonationFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'status',
      'amount_minor',
      'currency_code',
      'message',
      'is_anonymous',
      'event',
      'card_brand',
      'card_last4',
      'receipt_number',
      'receipt_sent_at',
      'donated_at',
      'created_at',
    ],
    disallowNullValues: const [
      'id',
      'status',
      'amount_minor',
      'currency_code',
      'message',
      'is_anonymous',
      'event',
      'card_brand',
      'card_last4',
      'receipt_number',
      'created_at',
    ],
  );
  return Donation(
    id: json['id'] as String,
    status: Donation._read_status(json['status']),
    amountMinor: Donation._read_amountMinor(json['amount_minor']),
    currencyCode: json['currency_code'] as String,
    message: json['message'] as String,
    isAnonymous: json['is_anonymous'] as bool,
    event: EventRef.fromJson(json['event'] as Map<String, dynamic>),
    cardBrand: json['card_brand'] as String,
    cardLast4: json['card_last4'] as String,
    receiptNumber: json['receipt_number'] as String,
    receiptSentAt: Donation._read_receiptSentAt(json['receipt_sent_at']),
    donatedAt: Donation._read_donatedAt(json['donated_at']),
    createdAt: Donation._read_createdAt(json['created_at']),
    additionalProperties: Donation._extras(json, 'additionalProperties') == null
        ? const {}
        : Donation._readExtras(Donation._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$DonationToJson(Donation instance) => <String, dynamic>{
  'id': instance.id,
  'status': ?Donation._write_status(instance.status),
  'amount_minor': ?Donation._write_amountMinor(instance.amountMinor),
  'currency_code': instance.currencyCode,
  'message': instance.message,
  'is_anonymous': instance.isAnonymous,
  'event': instance.event.toJson(),
  'card_brand': instance.cardBrand,
  'card_last4': instance.cardLast4,
  'receipt_number': instance.receiptNumber,
  'receipt_sent_at': Donation._write_receiptSentAt(instance.receiptSentAt),
  'donated_at': Donation._write_donatedAt(instance.donatedAt),
  'created_at': ?Donation._write_createdAt(instance.createdAt),
};
