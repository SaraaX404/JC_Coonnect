// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supporter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Supporter _$SupporterFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'donor',
      'is_anonymous',
      'message',
      'amount_minor',
      'donated_at',
    ],
    disallowNullValues: const ['id', 'is_anonymous', 'message'],
  );
  return Supporter(
    id: json['id'] as String,
    donor: json['donor'] == null
        ? null
        : MemberRef.fromJson(json['donor'] as Map<String, dynamic>),
    isAnonymous: json['is_anonymous'] as bool,
    message: json['message'] as String,
    amountMinor: Supporter._read_amountMinor(json['amount_minor']),
    donatedAt: Supporter._read_donatedAt(json['donated_at']),
    additionalProperties:
        Supporter._extras(json, 'additionalProperties') == null
        ? const {}
        : Supporter._readExtras(
            Supporter._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SupporterToJson(Supporter instance) => <String, dynamic>{
  'id': instance.id,
  'donor': instance.donor?.toJson(),
  'is_anonymous': instance.isAnonymous,
  'message': instance.message,
  'amount_minor': Supporter._write_amountMinor(instance.amountMinor),
  'donated_at': Supporter._write_donatedAt(instance.donatedAt),
};
