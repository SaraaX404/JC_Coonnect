// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'paginated_speaker_list_meta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaginatedSpeakerListMeta _$PaginatedSpeakerListMetaFromJson(
  Map<String, dynamic> json,
) {
  $checkKeys(json, disallowNullValues: const ['counts', 'total']);
  return PaginatedSpeakerListMeta(
    next: json['next'] as String?,
    previous: json['previous'] as String?,
    counts: PaginatedSpeakerListMeta._read_counts(json['counts']),
    total: PaginatedSpeakerListMeta._read_total(json['total']),
    additionalProperties:
        PaginatedSpeakerListMeta._extras(json, 'additionalProperties') == null
        ? const {}
        : PaginatedSpeakerListMeta._readExtras(
            PaginatedSpeakerListMeta._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$PaginatedSpeakerListMetaToJson(
  PaginatedSpeakerListMeta instance,
) => <String, dynamic>{
  'next': ?instance.next,
  'previous': ?instance.previous,
  'counts': ?PaginatedSpeakerListMeta._write_counts(instance.counts),
  'total': ?PaginatedSpeakerListMeta._write_total(instance.total),
};
