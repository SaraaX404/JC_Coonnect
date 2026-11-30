// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup_counts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetupCounts _$SetupCountsFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'academic_years',
      'grades',
      'academic_tracks',
      'classes',
      'houses',
      'event_categories',
    ],
    disallowNullValues: const [
      'academic_years',
      'grades',
      'academic_tracks',
      'classes',
      'houses',
      'event_categories',
    ],
  );
  return SetupCounts(
    academicYears: SetupCounts._read_academicYears(json['academic_years']),
    grades: SetupCounts._read_grades(json['grades']),
    academicTracks: SetupCounts._read_academicTracks(json['academic_tracks']),
    classes: SetupCounts._read_classes(json['classes']),
    houses: SetupCounts._read_houses(json['houses']),
    eventCategories: SetupCounts._read_eventCategories(
      json['event_categories'],
    ),
    additionalProperties:
        SetupCounts._extras(json, 'additionalProperties') == null
        ? const {}
        : SetupCounts._readExtras(
            SetupCounts._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$SetupCountsToJson(
  SetupCounts instance,
) => <String, dynamic>{
  'academic_years': ?SetupCounts._write_academicYears(instance.academicYears),
  'grades': ?SetupCounts._write_grades(instance.grades),
  'academic_tracks': ?SetupCounts._write_academicTracks(
    instance.academicTracks,
  ),
  'classes': ?SetupCounts._write_classes(instance.classes),
  'houses': ?SetupCounts._write_houses(instance.houses),
  'event_categories': ?SetupCounts._write_eventCategories(
    instance.eventCategories,
  ),
};
