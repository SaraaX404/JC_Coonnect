// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_participant_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedParticipantListMeta _$PaginatedParticipantListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedParticipantListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedParticipantListMeta._read_counts(json['counts']),
    total: PaginatedParticipantListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedParticipantListMeta._extras(json, 'additionalProperties') ==
            null
        ? const {}
        : PaginatedParticipantListMeta._readExtras(
            PaginatedParticipantListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedParticipantListMetaToJson(
  PaginatedParticipantListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedParticipantListMeta._write_counts(instance.counts),
  'total': ?PaginatedParticipantListMeta._write_total(instance.total),
};
