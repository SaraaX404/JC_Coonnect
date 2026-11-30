// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reach.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Reach _$ReachFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['member_count'],
    disallowNullValues: const ['member_count'],
  );
  return Reach(
    memberCount: Reach._read_memberCount(json['member_count']),
    additionalProperties: Reach._extras(json, 'additionalProperties') == null
        ? const {}
        : Reach._readExtras(Reach._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$ReachToJson(Reach instance) => <String, dynamic>{
  'member_count': ?Reach._write_memberCount(instance.memberCount),
};
