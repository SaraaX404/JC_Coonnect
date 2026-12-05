import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_part.dart';

enum LessonStatus { notStarted, inProgress, completed }

/// The search filter sheet's choices (4.4). An empty set means "any".
class LessonFilters {
  const LessonFilters({
    this.subjects = const {},
    this.core,
    this.terms = const {},
    this.kinds = const {},
    this.statuses = const {},
  });

  /// Subject codes.
  final Set<String> subjects;

  /// true: core only, false: electives only, null: both.
  final bool? core;
  final Set<int> terms;
  final Set<LessonKind> kinds;
  final Set<LessonStatus> statuses;

  int get count =>
      subjects.length +
      (core == null ? 0 : 1) +
      terms.length +
      kinds.length +
      statuses.length;

  bool get isEmpty => count == 0;

  /// [coreCodes]: the codes of core subjects, for the subject type filter.
  bool matches(Lesson lesson, Set<String> coreCodes) {
    final status = lesson.done
        ? LessonStatus.completed
        : lesson.started
        ? LessonStatus.inProgress
        : LessonStatus.notStarted;
    return (subjects.isEmpty || subjects.contains(lesson.subjectCode)) &&
        (core == null || coreCodes.contains(lesson.subjectCode) == core) &&
        (terms.isEmpty || terms.contains(lesson.term)) &&
        (kinds.isEmpty || kinds.contains(lesson.kind)) &&
        (statuses.isEmpty || statuses.contains(status));
  }
}
