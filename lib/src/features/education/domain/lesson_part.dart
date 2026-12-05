/// What a lesson part is; decides its player and when it completes.
enum LessonKind { video, audio, images, article, document }

/// One part of a lesson. [length] is minutes for video, audio and article,
/// and the number of images or pages otherwise.
class LessonPart {
  const LessonPart({
    required this.id,
    required this.title,
    required this.kind,
    required this.length,
    this.progress = 0,
    this.unavailable = false,
  });
  final String id;
  final String title;
  final LessonKind kind;
  final int length;

  /// 0 to 1; 1 is done.
  final double progress;

  /// The media can't be fetched (5.11).
  final bool unavailable;

  bool get done => progress >= 1;
  bool get started => progress > 0 && !done;

  /// Video and audio complete at 90% played, an article at 90% read; images
  /// and documents when the last one has been seen.
  double get completesAt => switch (kind) {
    LessonKind.video || LessonKind.audio || LessonKind.article => .9,
    LessonKind.images || LessonKind.document => 1,
  };

  LessonPart withProgress(double value) => LessonPart(
    id: id,
    title: title,
    kind: kind,
    length: length,
    progress: value >= completesAt ? 1 : value.clamp(0, 1),
    unavailable: unavailable,
  );
}
