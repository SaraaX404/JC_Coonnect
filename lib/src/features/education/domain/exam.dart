/// A scheduled exam sitting. [confirmed] is false while only the date is
/// known ("dates to be confirmed").
class Exam {
  const Exam({
    required this.subjectCode,
    required this.subject,
    required this.term,
    required this.startsAt,
    required this.endsAt,
    required this.place,
    this.confirmed = true,
  });
  final String subjectCode;
  final String subject;
  final int term;
  final DateTime startsAt;
  final DateTime endsAt;
  final String place;
  final bool confirmed;
}
