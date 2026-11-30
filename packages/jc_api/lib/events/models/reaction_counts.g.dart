// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reaction_counts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReactionCounts _$ReactionCountsFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const ['like', 'heart', 'celebrate', 'clap'],
    disallowNullValues: const ['like', 'heart', 'celebrate', 'clap'],
  );
  return ReactionCounts(
    like: ReactionCounts._read_like(json['like']),
    heart: ReactionCounts._read_heart(json['heart']),
    celebrate: ReactionCounts._read_celebrate(json['celebrate']),
    clap: ReactionCounts._read_clap(json['clap']),
    additionalProperties:
        ReactionCounts._extras(json, 'additionalProperties') == null
        ? const {}
        : ReactionCounts._readExtras(
            ReactionCounts._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$ReactionCountsToJson(ReactionCounts instance) =>
    <String, dynamic>{
      'like': ?ReactionCounts._write_like(instance.like),
      'heart': ?ReactionCounts._write_heart(instance.heart),
      'celebrate': ?ReactionCounts._write_celebrate(instance.celebrate),
      'clap': ?ReactionCounts._write_clap(instance.clap),
    };
