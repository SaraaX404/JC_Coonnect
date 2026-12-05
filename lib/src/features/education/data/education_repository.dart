import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jc_api/jc_api.dart' as api;
import 'package:jc_connect_app/src/core/network/api.dart';
import 'package:jc_connect_app/src/features/education/data/mock_education.dart';
import 'package:jc_connect_app/src/features/education/domain/exam.dart';
import 'package:jc_connect_app/src/features/education/domain/learning_usage.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson.dart';
import 'package:jc_connect_app/src/features/education/domain/lesson_comment.dart';
import 'package:jc_connect_app/src/features/education/domain/schoolmate.dart';
import 'package:jc_connect_app/src/features/education/domain/shared_lesson.dart';

/// Grade, terms and subjects come from the API (`/me/education`,
/// `/me/subjects`, `/me/children`). Lessons, progress, exams, comments and
/// sharing have no endpoints yet: they are demo content kept in memory for
/// the session. Throws [ApiException].
class EducationRepository {
  EducationRepository(this._api);
  final api.JcApi _api;

  // shortcut: demo state lives in memory until the lesson endpoints exist;
  // replace each method body with its API call then.
  final _lessons = [...mockLessons];
  final _comments = <String, List<LessonComment>>{
    'math-3': mockComments(DateTime.now()),
  };
  final _recent = [...mockRecentSearches];
  var _ids = 0;

  /// The caller's grade, the year's terms, every offered subject and their
  /// choice; a guardian passes a child's [studentId].
  Future<api.MyEducation> education({String? studentId}) async =>
      (await apiCall(
        () => _api.education.meEducationRetrieve(student: studentId),
      )).data;

  /// Replaces the student's subjects (at least one, offered in their grade).
  Future<api.MyEducation> saveSubjects(List<String> subjectIds) async =>
      (await apiCall(
        () => _api.education.meSubjectsUpdate(
          body: api.MySubjectsInputRequest(subjectIds: subjectIds),
        ),
      )).data;

  /// A guardian's linked students; empty for everyone else.
  Future<List<api.Child>> children() async =>
      (await apiCall(() => _api.education.meChildrenRetrieve())).data;

  Future<List<Lesson>> lessons() async => List.unmodifiable(_lessons);

  Future<Lesson> lesson(String id) async =>
      _lessons.firstWhere((l) => l.id == id, orElse: () => _notFound());

  /// Sets one part's progress (0 to 1); a part past its threshold is done.
  /// The lesson completes when every part is.
  Future<Lesson> setPartProgress(
    String lessonId,
    String partId,
    double progress,
  ) async {
    final lesson = await this.lesson(lessonId);
    final parts = [
      for (final p in lesson.parts)
        p.id == partId ? p.withProgress(progress) : p,
    ];
    final done = parts.every((p) => p.done);
    return _put(
      lesson.copyWith(
        parts: parts,
        completedAt: () => done ? lesson.completedAt ?? DateTime.now() : null,
      ),
    );
  }

  /// "Mark as not completed" / undo: the last part goes back to unwatched so
  /// the lesson can complete again.
  Future<Lesson> markNotCompleted(String lessonId) async {
    final lesson = await this.lesson(lessonId);
    final parts = [...lesson.parts];
    parts[parts.length - 1] = parts.last.withProgress(0);
    return _put(lesson.copyWith(parts: parts, completedAt: () => null));
  }

  Future<Lesson> setSaved(String lessonId, {required bool saved}) async =>
      _put((await lesson(lessonId)).copyWith(saved: saved));

  Future<List<Exam>> exams({String? studentId}) async => mockExams;

  Future<List<SharedLesson>> sharedWithMe() async => mockSharedWithMe;

  Future<LearningUsage> usage(String studentId) async =>
      mockUsage(DateTime.now());

  Future<List<String>> recentSearches() async => List.unmodifiable(_recent);

  Future<void> addRecentSearch(String query) async {
    _recent
      ..removeWhere((q) => q.toLowerCase() == query.toLowerCase())
      ..insert(0, query);
    if (_recent.length > 6) _recent.removeLast();
  }

  Future<void> removeRecentSearch(String query) async => _recent.remove(query);

  Future<List<LessonComment>> comments(String lessonId) async =>
      List.unmodifiable(_comments[lessonId] ?? const <LessonComment>[]);

  /// Posts a question or comment, or a reply when [parentId] is set. Throws
  /// `ApiException(400, 'comment_blocked')` for disrespectful language.
  Future<LessonComment> postComment(
    String lessonId,
    String body, {
    bool question = false,
    String? parentId,
  }) async {
    final lower = body.toLowerCase();
    if (mockBlockedWords.any(lower.contains)) {
      throw const ApiException(400, 'comment_blocked');
    }
    final comment = LessonComment(
      id: 'mine-${_ids++}',
      author: 'You',
      grade: '',
      createdAt: DateTime.now(),
      body: body,
      question: question && parentId == null,
      mine: true,
    );
    final list = _comments[lessonId] ??= [];
    if (parentId == null) {
      list.insert(0, comment);
    } else {
      _update(
        lessonId,
        parentId,
        (c) => c.copyWith(replies: [...c.replies, comment]),
      );
    }
    return comment;
  }

  Future<LessonComment> like(String lessonId, String commentId) async =>
      _update(
        lessonId,
        commentId,
        (c) => c.copyWith(
          liked: !c.liked,
          likes: c.likes + (c.liked ? -1 : 1),
        ),
      );

  Future<void> deleteComment(String lessonId, String commentId) async {
    final list = _comments[lessonId] ?? [];
    list.removeWhere((c) => c.id == commentId);
    for (var i = 0; i < list.length; i++) {
      final replies = list[i].replies.where((r) => r.id != commentId).toList();
      if (replies.length != list[i].replies.length) {
        list[i] = list[i].copyWith(replies: replies);
      }
    }
  }

  /// Reports a comment or a lesson to the school (no response body).
  Future<void> report({required String reason}) async {}

  Future<List<Schoolmate>> schoolmates(String query) async {
    final q = query.trim().toLowerCase();
    return mockSchoolmates
        .where((s) => s.name.toLowerCase().contains(q))
        .toList();
  }

  Future<void> share(
    String lessonId,
    List<String> schoolmateIds, {
    String note = '',
  }) async {}

  /// Asks to be told when a teacher adds lessons to a subject's term.
  Future<void> notifyMe(String subjectCode, int term) async {}

  Lesson _put(Lesson lesson) {
    _lessons[_lessons.indexWhere((l) => l.id == lesson.id)] = lesson;
    return lesson;
  }

  LessonComment _update(
    String lessonId,
    String commentId,
    LessonComment Function(LessonComment) change,
  ) {
    final list = _comments[lessonId] ?? [];
    for (var i = 0; i < list.length; i++) {
      if (list[i].id == commentId) return list[i] = change(list[i]);
      final replies = list[i].replies;
      final r = replies.indexWhere((c) => c.id == commentId);
      if (r >= 0) {
        final changed = change(replies[r]);
        list[i] = list[i].copyWith(replies: [...replies]..[r] = changed);
        return changed;
      }
    }
    return _notFound();
  }

  Never _notFound() => throw const ApiException(404, 'not_found');
}

final educationRepositoryProvider = Provider<EducationRepository>(
  (ref) => EducationRepository(ref.watch(jcApiProvider)),
);
