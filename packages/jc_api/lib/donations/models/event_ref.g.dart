// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventRef _$EventRefFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['id', 'title'],
    disallowNullValues: const ['id', 'title'],
  );
  return EventRef(
    id: json['id'] as String,
    title: json['title'] as String,
    additionalProperties: EventRef._extras(json, 'additionalProperties') == null
        ? const {}
        : EventRef._readExtras(EventRef._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$EventRefToJson(EventRef instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
};
