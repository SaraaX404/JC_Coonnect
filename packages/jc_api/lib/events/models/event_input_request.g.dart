// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_input_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EventInputRequest _$EventInputRequestFromJson(Map<String, dynamic> json) {
  $checkKeys(
    json,
    requiredKeys: const [
      'title',
      'category_id',
      'location_id',
      'starts_at',
      'ends_at',
    ],
    disallowNullValues: const [
      'title',
      'category_id',
      'location_id',
      'starts_at',
      'ends_at',
      'description',
      'cover_image_key',
      'rsvp_enabled',
      'waitlist_enabled',
      'is_donation_funded',
      'funding_description',
      'audience_scope',
      'audience',
    ],
  );
  return EventInputRequest(
    title: json['title'] as String,
    categoryId: json['category_id'] as String,
    locationId: json['location_id'] as String,
    organizerDepartmentId: json['organizer_department_id'] as String?,
    organizerMemberId: json['organizer_member_id'] as String?,
    startsAt: EventInputRequest._read_startsAt(json['starts_at']),
    endsAt: EventInputRequest._read_endsAt(json['ends_at']),
    description: json['description'] as String?,
    coverImageKey: json['cover_image_key'] as String?,
    rsvpEnabled: json['rsvp_enabled'] as bool?,
    waitlistEnabled: json['waitlist_enabled'] as bool?,
    capacity: EventInputRequest._read_capacity(json['capacity']),
    isDonationFunded: json['is_donation_funded'] as bool?,
    fundingGoalMinor: EventInputRequest._read_fundingGoalMinor(
      json['funding_goal_minor'],
    ),
    fundingDescription: json['funding_description'] as String?,
    audienceScope: EventInputRequest._read_audienceScope(
      json['audience_scope'],
    ),
    audience: json['audience'] == null
        ? null
        : AudienceInputRequest.fromJson(
            json['audience'] as Map<String, dynamic>,
          ),
    additionalProperties:
        EventInputRequest._extras(json, 'additionalProperties') == null
        ? const {}
        : EventInputRequest._readExtras(
            EventInputRequest._extras(json, 'additionalProperties'),
          ),
  );
}

Map<String, dynamic> _$EventInputRequestToJson(EventInputRequest instance) =>
    <String, dynamic>{
      'title': instance.title,
      'category_id': instance.categoryId,
      'location_id': instance.locationId,
      'organizer_department_id': ?instance.organizerDepartmentId,
      'organizer_member_id': ?instance.organizerMemberId,
      'starts_at': ?EventInputRequest._write_startsAt(instance.startsAt),
      'ends_at': ?EventInputRequest._write_endsAt(instance.endsAt),
      'description': ?instance.description,
      'cover_image_key': ?instance.coverImageKey,
      'rsvp_enabled': ?instance.rsvpEnabled,
      'waitlist_enabled': ?instance.waitlistEnabled,
      'capacity': ?EventInputRequest._write_capacity(instance.capacity),
      'is_donation_funded': ?instance.isDonationFunded,
      'funding_goal_minor': ?EventInputRequest._write_fundingGoalMinor(
        instance.fundingGoalMinor,
      ),
      'funding_description': ?instance.fundingDescription,
      'audience_scope': ?EventInputRequest._write_audienceScope(
        instance.audienceScope,
      ),
      'audience': ?instance.audience?.toJson(),
    };
