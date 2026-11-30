// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_speaker_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSpeakerList _$PaginatedSpeakerListFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['data', 'error', 'meta'],
    disallowNullValues: const ['data', 'meta'],
  );
  return PaginatedSpeakerList(
    data: (json['data'] as List<dynamic>)
        .map((e) => Speaker.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'] == null
        ? null
        : PaginatedSpeakerListError.fromJson(
            json['error'] as Map<String, dynamic>,
          ),
    meta: PaginatedSpeakerListMeta.fromJson(
      json['meta'] as Map<String, dynamic>,
    ),
    additionalProperties:
        PaginatedSpeakerList._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedSpeakerList._readExtras(
            PaginatedSpeakerList._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedSpeakerListToJson(
  PaginatedSpeakerList instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'error': instance.error?.toJson(),
  'meta': instance.meta.toJson(),
};
