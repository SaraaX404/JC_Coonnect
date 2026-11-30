// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Event _$EventFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'id',
      'title',
      'category',
      'location',
      'organizer_department',
      'organizer_member',
      'starts_at',
      'ends_at',
      'status',
      'cover_url',
      'rsvp_enabled',
      'capacity',
      'is_donation_funded',
      'funding_goal_minor',
      'currency',
      'going_count',
      'going_preview',
      'my_rsvp',
      'spots_left',
      'raised_minor',
      'supporter_count',
      'funding_percent',
      'archived_at',
    ],
    disallowNullValues: const [
      'id',
      'title',
      'category',
      'location',
      'starts_at',
      'ends_at',
      'status',
      'rsvp_enabled',
      'is_donation_funded',
      'currency',
      'going_count',
      'going_preview',
      'raised_minor',
      'supporter_count',
    ],
  );
  return Event(
    id: json['id'] as String,
    title: json['title'] as String,
    category: CategoryRef.fromJson(json['category'] as Map<String, dynamic>),
    location: LocationRef.fromJson(json['location'] as Map<String, dynamic>),
    organizerDepartment: json['organizer_department'] == null
        ? null
        : Ref.fromJson(json['organizer_department'] as Map<String, dynamic>),
    organizerMember: json['organizer_member'] == null
        ? null
        : MemberRef.fromJson(json['organizer_member'] as Map<String, dynamic>),
    startsAt: Event._read_startsAt(json['starts_at']),
    endsAt: Event._read_endsAt(json['ends_at']),
    status: Event._read_status(json['status']),
    coverUrl: json['cover_url'] as String?,
    rsvpEnabled: json['rsvp_enabled'] as bool,
    capacity: Event._read_capacity(json['capacity']),
    isDonationFunded: json['is_donation_funded'] as bool,
    fundingGoalMinor: Event._read_fundingGoalMinor(json['funding_goal_minor']),
    currency: json['currency'] as String,
    goingCount: Event._read_goingCount(json['going_count']),
    goingPreview: (json['going_preview'] as List<dynamic>)
        .map((e) => Participant.fromJson(e as Map<String, dynamic>))
        .toList(),
    myRsvp: Event._read_myRsvp(json['my_rsvp']),
    spotsLeft: Event._read_spotsLeft(json['spots_left']),
    raisedMinor: Event._read_raisedMinor(json['raised_minor']),
    supporterCount: Event._read_supporterCount(json['supporter_count']),
    fundingPercent: Event._read_fundingPercent(json['funding_percent']),
    archivedAt: Event._read_archivedAt(json['archived_at']),
    additionalProperties: Event._extras(json, 'additionalProperties') == null
        ? const {}
        : Event._readExtras(Event._extras(json, 'additionalProperties')),
  );
}

Map<String, dynamic> _$EventToJson(Event instance) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'category': instance.category.toJson(),
  'location': instance.location.toJson(),
  'organizer_department': instance.organizerDepartment?.toJson(),
  'organizer_member': instance.organizerMember?.toJson(),
  'starts_at': ?Event._write_startsAt(instance.startsAt),
  'ends_at': ?Event._write_endsAt(instance.endsAt),
  'status': ?Event._write_status(instance.status),
  'cover_url': instance.coverUrl,
  'rsvp_enabled': instance.rsvpEnabled,
  'capacity': Event._write_capacity(instance.capacity),
  'is_donation_funded': instance.isDonationFunded,
  'funding_goal_minor': Event._write_fundingGoalMinor(
    instance.fundingGoalMinor,
  ),
  'currency': instance.currency,
  'going_count': ?Event._write_goingCount(instance.goingCount),
  'going_preview': instance.goingPreview.map((e) => e.toJson()).toList(),
  'my_rsvp': Event._write_myRsvp(instance.myRsvp),
  'spots_left': Event._write_spotsLeft(instance.spotsLeft),
  'raised_minor': ?Event._write_raisedMinor(instance.raisedMinor),
  'supporter_count': ?Event._write_supporterCount(instance.supporterCount),
  'funding_percent': Event._write_fundingPercent(instance.fundingPercent),
  'archived_at': Event._write_archivedAt(instance.archivedAt),
};
