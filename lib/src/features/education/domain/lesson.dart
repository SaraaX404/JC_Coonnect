import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';

/// A lesson of one subject in one term: a set of parts.
class Lesson {
  const Lesson({
    required this.id,
    required this.subjectCode,
    required this.subject,
    required this.term,
    required this.title,
    required this.teacher,
    required this.updatedAt,
    required this.about,
    required this.parts,
    this.saved = false,
    this.commentsOff = false,
    this.completedAt,
  });
  final String id;
  final String subjectCode;
  final String subject;
  final int term;
  final String title;
  final String teacher;
  final DateTime updatedAt;
  final String about;
  final List<LessonPart> parts;
  final bool saved;
  final bool commentsOff;
  final DateTime? completedAt;

  /// The lesson is listed by its first part's kind ("Video · 11 min").
  LessonKind get kind => parts.first.kind;
  int get length => parts.first.length;
  int get doneParts => parts.where((p) => p.done).length;
  bool get done => doneParts == parts.length;
  bool get started => !done && parts.any((p) => p.progress > 0);

  /// Average part progress, 0 to 1.
  double get progress =>
      parts.fold<double>(0, (sum, p) => sum + p.progress) / parts.length;

  /// The part "Continue" opens: the first one not done.
  int get nextPart {
    final index = parts.indexWhere((p) => !p.done);
    return index < 0 ? 0 : index;
  }

  Lesson copyWith({
    List<LessonPart>? parts,
    bool? saved,
    DateTime? Function()? completedAt,
  }) => Lesson(
    id: id,
    subjectCode: subjectCode,
    subject: subject,
    term: term,
    title: title,
    teacher: teacher,
    updatedAt: updatedAt,
    about: about,
    parts: parts ?? this.parts,
    saved: saved ?? this.saved,
    commentsOff: commentsOff,
    completedAt: completedAt == null ? this.completedAt : completedAt(),
  );
}
