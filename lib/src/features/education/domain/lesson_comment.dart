import 'package:jc_connect_app/src/features/education/domain/teacher_answer.dart';

/// A question or comment under a lesson (6.x).
class LessonComment {
  const LessonComment({
    required this.id,
    required this.author,
    required this.grade,
    required this.createdAt,
    required this.body,
    this.question = false,
    this.answer,
    this.likes = 0,
    this.liked = false,
    this.mine = false,
    this.replies = const [],
  });
  final String id;
  final String author;
  final String grade;
  final DateTime createdAt;
  final String body;
  final bool question;

  /// The teacher's answer, shown under a question.
  final TeacherAnswer? answer;
  final int likes;
  final bool liked;
  final bool mine;
  final List<LessonComment> replies;

  bool get answered => answer != null;

  LessonComment copyWith({
    int? likes,
    bool? liked,
    List<LessonComment>? replies,
  }) => LessonComment(
    id: id,
    author: author,
    grade: grade,
    createdAt: createdAt,
    body: body,
    question: question,
    answer: answer,
    likes: likes ?? this.likes,
    liked: liked ?? this.liked,
    mine: mine,
    replies: replies ?? this.replies,
  );
}
