/// A teacher's answer to a question.
class TeacherAnswer {
  const TeacherAnswer({
    required this.teacher,
    required this.createdAt,
    required this.body,
  });
  final String teacher;
  final DateTime createdAt;
  final String body;
}
