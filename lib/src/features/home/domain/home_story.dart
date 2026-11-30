/// An upcoming event or news item on Home: picture, tag, title and details.
class HomeStory {
  const HomeStory({
    required this.image,
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.meta,
    this.gold = false,
    this.badge,
    this.eventId,
  });

  /// Asset path until the API serves image URLs.
  final String image;
  final String tag;
  final String title;
  final String subtitle;

  /// Place, date and time.
  final String meta;

  /// Gold tag (arts) instead of blue.
  final bool gold;

  /// Label on the picture's corner ("STEM").
  final String? badge;

  /// Opens the event when set.
  final String? eventId;
}
