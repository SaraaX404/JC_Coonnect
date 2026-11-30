// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_participant_list.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedParticipantList _$PaginatedParticipantListFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(
    json,
    requiredKeys: const ['data', 'error', 'meta'],
    disallowNullValues: const ['data', 'meta'],
  );
  return PaginatedParticipantList(
    data: (json['data'] as List<dynamic>)
        .map((e) => Participant.fromJson(e as Map<String, dynamic>))
        .toList(),
    error: json['error'] == null
        ? null
        : PaginatedParticipantListError.fromJson(
            json['error'] as Map<String, dynamic>,
          ),
    meta: PaginatedParticipantListMeta.fromJson(
      json['meta'] as Map<String, dynamic>,
    ),
    additionalProperties:
        PaginatedParticipantList._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedParticipantList._readExtras(
            PaginatedParticipantList._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedParticipantListToJson(
  PaginatedParticipantList instance,
) => <String, dynamic>{
  'data': instance.data.map((e) => e.toJson()).toList(),
  'error': instance.error?.toJson(),
  'meta': instance.meta.toJson(),
};
