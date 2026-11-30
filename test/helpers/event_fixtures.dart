import 'package:jc_api/jc_api.dart' as api;

/// Server-shaped JSON for an event (detail fields included); [overrides]
/// replace top-level keys. Parsed through the generated models, so a
/// fixture that drifts from openapi.yaml fails loudly.
Map<String, Object?> eventJson([Map<String, Object?> overrides = const {}]) => {
  'id': 'evt-1',
  'title': 'FTC Robotics Autonomous Demo',
  'category': {'id': 'cat-1', 'name': 'STEM', 'category_group': 'academic'},
  'location': {
    'id': 'loc-1',
    'name': 'Ashenheim Annex STEM Lab',
    'address': 'Main campus',
  },
  'organizer_department': {'id': 'dep-1', 'name': 'Technology'},
  'organizer_member': null,
  'starts_at': '2030-11-18T15:00:00Z',
  'ends_at': '2030-11-18T18:00:00Z',
  'status': 'published',
  'cover_url': null,
  'rsvp_enabled': true,
  'capacity': null,
  'is_donation_funded': true,
  'funding_goal_minor': 20000000,
  'currency': 'JMD',
  'going_count': 86,
  'going_preview': <Object?>[],
  'my_rsvp': null,
  'spots_left': null,
  'raised_minor': 12000000,
  'supporter_count': 62,
  'funding_percent': 60,
  'archived_at': null,
  'description': 'Join the Jamaica College Robotics team.',
  'audience_scope': 'everyone',
  'audience': {
    'grades': <Object?>[],
    'classes': <Object?>[],
    'houses': <Object?>[],
    'groups': <Object?>[],
  },
  'sessions': <Object?>[],
  'reactions': {'like': 48, 'heart': 32, 'celebrate': 19, 'clap': 65},
  'my_reaction': null,
  'comment_count': 0,
  'media_count': 0,
  'media_preview': <Object?>[],
  'supporters_preview': <Object?>[],
  'publish_at': null,
  'notify_on_publish': true,
  'cover_image_key': '',
  'waitlist_enabled': false,
  'funding_description': 'Robotics kits, arena setup & competition entry fees.',
  'published_at': '2030-11-01T12:00:00Z',
  'cancelled_at': null,
  'cancellation_reason': '',
  'cancellation_message': '',
  'created_at': '2030-11-01T12:00:00Z',
  'updated_at': '2030-11-01T12:00:00Z',
  ...overrides,
};

api.EventDetail eventDetail([Map<String, Object?> overrides = const {}]) =>
    api.EventDetail.fromJson(eventJson(overrides));

api.Event eventCard([Map<String, Object?> overrides = const {}]) =>
    api.Event.fromJson(eventJson(overrides));

api.Donation donation(String status) => api.Donation.fromJson({
  'id': 'don-1',
  'status': status,
  'amount_minor': 500000,
  'currency_code': 'JMD',
  'message': '',
  'is_anonymous': false,
  'event': {'id': 'evt-1', 'title': 'FTC Robotics Autonomous Demo'},
  'card_brand': 'Visa',
  'card_last4': '4242',
  'receipt_number': 'JC-251117-0482',
  'receipt_sent_at': null,
  'donated_at': status == 'completed' ? '2030-11-17T21:12:00Z' : null,
  'created_at': '2030-11-17T21:11:00Z',
});

api.StartedDonation startedDonation() => api.StartedDonation.fromJson({
  'donation': donation('pending').toJson(),
  'client_secret': 'pi_test_secret',
  'publishable_key': 'pk_test_fake',
});
